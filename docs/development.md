# Development

Run `just check-all` for the local quality gate and `nu scripts/tests/run_all.nu`
for the Nushell suite.

## macOS testing in CI

On pushes and pull requests, GitHub's blocking `test-darling` job cross-compiles
test binaries for the `zed-tokenburn` and `zed-tokenburn-mcp` extensions for
`x86_64-apple-darwin` with cargo-zigbuild, then runs them single-threaded under
Darling on Ubuntu 24.04. The native `tokenburn-zed` server is excluded: its
`tokenburn-core` dependency builds `mac-notification-sys`, which requires Cocoa
SDK headers unavailable to Zig on this runner. The native macOS job covers it.
Linux and Windows
still run natively on every change. The real `macos-latest` job runs weekly and
on `workflow_dispatch`; it remains authoritative for Apple Silicon and native
kernel and filesystem behavior. Darling is not a replacement for release signing
or packaging on a real Mac.

Darling uses an emulated macOS environment on a case-sensitive Linux filesystem;
a pass does not prove macOS compatibility. Any Darling-only test exclusions and
reasons live in `scripts/ci/darling_skip.toml`. CI uploads executable lists,
results and diagnostics as `darling-trial-results`, even on failure. Darling
requires Ubuntu 24.04, overlayfs and unprivileged user namespaces. Configure
required checks so `test-darling` is required but the scheduled/manual macOS job
is not required on every push or pull request.
