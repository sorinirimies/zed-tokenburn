use std/assert
use ../ci/darling_tests.nu [test_executables summarize skip_args binary_skipped run_one]
use runner.nu run-tests

def artifact [exe: any, test: bool] {
    { reason: "compiler-artifact", profile: { test: $test }, executable: $exe } | to json -r
}

def "test darling tests: keeps only test artifacts with an executable" [] {
    let lines = [
        (artifact "/t/a" true)
        (artifact "/t/b" false)
        (artifact null true)
    ]
    assert equal (test_executables $lines) ["/t/a"]
}

def "test darling tests: ignores non-json and other reasons" [] {
    let other = { reason: "build-finished", success: true } | to json -r
    let lines = ["not json at all" $other (artifact "/t/a" true) ""]
    assert equal (test_executables $lines) ["/t/a"]
}

def "test darling tests: dedupes and sorts" [] {
    let lines = [
        (artifact "/t/c" true)
        (artifact "/t/a" true)
        (artifact "/t/c" true)
        (artifact "/t/b" true)
    ]
    assert equal (test_executables $lines) ["/t/a" "/t/b" "/t/c"]
}

def "test darling tests: empty input gives no executables" [] {
    assert equal (test_executables []) []
}

def "test darling tests: summarize counts passed and failed" [] {
    let results = [{ code: 0 } { code: 1 } { code: 0 } { code: 101 }]
    let s = summarize $results
    assert equal $s.passed 2
    assert equal $s.failed 2
}

def "test darling tests: summarize of nothing is zeros" [] {
    let s = summarize []
    assert equal $s.passed 0
    assert equal $s.failed 0
}

def "test darling tests: skip_args turns the skip file into libtest flags" [] {
    let f = (mktemp -t darling-skip-XXXX.toml)
    "[[skip]]\ntest = \"a\"\nwhy = \"x\"\n[[skip]]\ntest = \"b\"\nwhy = \"y\"\n" | save -f $f
    assert equal (skip_args $f) ["--skip" "a" "--skip" "b"]
    rm $f
}

def "test darling tests: skip_args of a missing file is empty" [] {
    assert equal (skip_args /nonexistent/skip.toml) []
}

def "test darling tests: the shipped skip file names every test with a reason" [] {
    let skips = open ($env.FILE_PWD | path join ../ci/darling_skip.toml)
    assert (($skips.skip? | default []) | all {|s| ($s.test | str trim | str length) > 0 and ($s.why | str trim | str length) > 0 })
    assert (($skips.skip_binary? | default []) | all {|s| ($s.name | str trim | str length) > 0 and ($s.why | str trim | str length) > 0 })
}

def "test darling tests: binary_skipped matches actual Cargo executable paths" [] {
    let f = (mktemp -t darling-skip-XXXX.toml)
    "[[skip_binary]]\nname = \"stdio\"\nwhy = \"x\"\n" | save -f $f
    let base = "/w/target/x86_64-apple-darwin/debug/deps"
    assert (binary_skipped $"($base)/stdio-b2ee8a125fc648f9" $f)
    assert (binary_skipped $"($base)/stdio" $f)
    assert (not (binary_skipped $"($base)/tokenburn_zed-aaaaaaaaaaaaaaaa" $f))
    assert (not (binary_skipped $"($base)/stdio-aaaaaaaaaaaaaaaa" /nonexistent/skip.toml))
    rm $f
}

def "test darling tests: empty skip file omits all skips" [] {
    let file = mktemp -t darling-skip-XXXX.toml
    "# no skips\n" | save -f $file
    assert equal (skip_args $file) []
    assert not (binary_skipped "/w/target/debug/deps/stdio-aaaaaaaaaaaaaaaa" $file)
    rm $file
}

def "test darling tests: run fails rather than passing with no executables" [] {
    let script = $env.FILE_PWD | path join ../ci/darling_tests.nu
    let res = (nu $script run | complete)
    assert ($res.exit_code != 0)
    assert ($res.stderr | str contains "no test executables supplied")
}

def "test darling tests: run rejects zero attempts" [] {
    let script = $env.FILE_PWD | path join ../ci/darling_tests.nu
    let res = (nu $script run dummy --attempts 0 | complete)
    assert ($res.exit_code != 0)
    assert ($res.stderr | str contains "must all be positive")
}

def "test darling tests: build uses workspace and rejects no test artifacts" [] {
    if $nu.os-info.name == "windows" { return }
    let dir = mktemp -d
    let fake = $dir | path join cargo
    let args_file = $dir | path join args
    let script = $env.FILE_PWD | path join ../ci/darling_tests.nu
    let artifact_json = artifact "/tmp/a-test-binary" true
    '#!/bin/sh
printf "%s\n" "$@" > "$CAPTURE_ARGS"
if [ "$EMPTY" != 1 ]; then echo "$FAKE_ARTIFACT"; fi
' | save -f $fake
    chmod +x $fake
    let fake_env = { PATH: ([$dir] | append $env.PATH), CAPTURE_ARGS: $args_file, FAKE_ARTIFACT: $artifact_json }
    let ok = with-env ($fake_env | merge { EMPTY: "0" }) { nu $script build | complete }
    let args = open --raw $args_file | lines
    let empty = with-env ($fake_env | merge { EMPTY: "1" }) { nu $script build | complete }
    rm -rf $dir
    assert equal $ok.exit_code 0
    assert equal ($ok.stdout | str trim) "/tmp/a-test-binary"
    assert ("--workspace" in $args)
    assert ("--exclude" in $args)
    assert ("tokenburn-zed" in $args)
    assert ("--all-features" in $args)
    assert ("--tests" in $args)
    assert ("x86_64-apple-darwin" in $args)
    assert ($empty.exit_code != 0)
    assert ($empty.stderr | str contains "no test executables")
}

def "test darling tests: run reports successes and fails on failed binaries" [] {
    if $nu.os-info.name == "windows" { return }
    let dir = mktemp -d
    let fake = $dir | path join darling
    "#!/bin/sh\ncase \"$1\" in */bad) echo boom >&2; exit 3 ;; *) echo fake-test-passed; exit 0 ;; esac\n" | save -f $fake
    chmod +x $fake
    let script = $env.FILE_PWD | path join ../ci/darling_tests.nu
    let ok = with-env { PATH: ([$dir] | append $env.PATH) } {
        nu $script run ok --attempts 1 | complete
    }
    let bad = with-env { PATH: ([$dir] | append $env.PATH) } {
        nu $script run bad --attempts 1 | complete
    }
    let trial = with-env { PATH: ([$dir] | append $env.PATH) } {
        nu $script run bad --attempts 1 --allow-fail | complete
    }
    rm -rf $dir
    assert equal $ok.exit_code 0
    assert ($ok.stdout | str contains "fake-test-passed")
    assert ($bad.exit_code != 0)
    assert ($bad.stderr | str contains "boom")
    assert equal $trial.exit_code 0
}

# A fake `darling`: a launcher that spawns a child outliving it and holding the output pipe.
def fake_launcher [] {
    let f = (mktemp -t fake-darling-XXXX)
    "#!/bin/sh\ncase \"$1\" in hang) sleep 300 & echo $!; sleep 300 ;; ok) echo fine; exit 0 ;; bad) echo boom >&2; exit 3 ;; esac\n" | save -f $f
    chmod +x $f
    $f
}

def "test darling tests: run_one returns the exit code and output" [] {
    if $nu.os-info.name == "windows" { return }
    let l = fake_launcher
    let ok = run_one ok [] 1 5 --launcher $l
    assert equal $ok.exit_code 0
    assert ($ok.stdout | str contains "fine")
    let bad = run_one bad [] 1 5 --launcher $l
    assert equal $bad.exit_code 3
    assert ($bad.stderr | str contains "boom")
    rm $l
}

def "test darling tests: run_one kills a hung launcher and its children, no 24 minute hang" [] {
    if $nu.os-info.name == "windows" { return }
    let l = fake_launcher
    let t = date now
    let r = run_one hang [] 1 2 --launcher $l
    assert equal $r.exit_code 124
    assert (((date now) - $t) < 20sec)
    let child = $r.stdout | str trim
    assert ($child =~ '^[0-9]+$')
    let state = (do { ^ps -o stat= -p $child } | complete)
    # A terminated child may remain a zombie briefly until init reaps it on Linux.
    assert ($state.exit_code != 0 or ($state.stdout | str trim | str starts-with "Z"))
    rm $l
}

def main [] { run-tests }
