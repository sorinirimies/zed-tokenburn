# Changelog

All notable changes to this project are documented here. It is generated from
[Conventional Commits](https://www.conventionalcommits.org) by
[git-cliff](https://git-cliff.org) — do not edit it by hand.

## [0.1.5](https://github.com/sorinirimies/zed-tokenburn/compare/v0.1.4...v0.1.5) — 2026-12-18

### ✨ Features

- **status:** Name the language server TokenBurn so Zed's idle label matches the title ([`a93c46e`](https://github.com/sorinirimies/zed-tokenburn/commit/a93c46e98ced341ed843e2a568d6d137d095972a))

### 🐛 Bug fixes

- Preserve lazy hit ratio on nightly clippy ([`6be3d9b`](https://github.com/sorinirimies/zed-tokenburn/commit/6be3d9b61ad5e1168497169247dbdf9e92e0ef00))

### ⚡ Performance

- Buffer MCP replies to stdout ([`aecb9ec`](https://github.com/sorinirimies/zed-tokenburn/commit/aecb9ec8683a356894060c88458926c94d32947a))

### 🧪 Tests

- **scripts:** Expect the gitea-microlab remote too ([`ab8cbfb`](https://github.com/sorinirimies/zed-tokenburn/commit/ab8cbfb3fd9a266c71e33a20c03bb28eb3583015))

### 📦 Dependencies

- Nightly cargo update 2026-12-18 ([`c6be547`](https://github.com/sorinirimies/zed-tokenburn/commit/c6be547ba6ed0d438d120c2cb93eca721646eb94))
- Nightly cargo update 2026-12-16 ([`d30395f`](https://github.com/sorinirimies/zed-tokenburn/commit/d30395fe85bbcc5e70e6ce3bcc0bc230afa037f5))
- Nightly cargo update 2026-12-15 ([`ebdba6c`](https://github.com/sorinirimies/zed-tokenburn/commit/ebdba6ca1ad8fb52bbd483a8bf0783dc7dd0f31f))
- Nightly cargo update 2026-12-15 ([`a2f7678`](https://github.com/sorinirimies/zed-tokenburn/commit/a2f7678a1cac7061ce753b0954493fd55c16d001))
- Nightly cargo update 2026-12-12 ([`033dfaa`](https://github.com/sorinirimies/zed-tokenburn/commit/033dfaad18641120337a49eeeed1dce0d9dae41b))
- Nightly cargo update 2026-12-11 ([`8b8c4f2`](https://github.com/sorinirimies/zed-tokenburn/commit/8b8c4f23b34a59128f5f43c419f829c4d870f1d0))
- Nightly cargo update 2026-12-09 ([`08830f3`](https://github.com/sorinirimies/zed-tokenburn/commit/08830f3c4f57abf5cf20191a9657d85b73ac2534))
- Nightly cargo update 2026-12-05 ([`e1eba35`](https://github.com/sorinirimies/zed-tokenburn/commit/e1eba35bbcc22bce8f451432b01fbba67edba65b))
- Nightly cargo update 2026-12-02 ([`a00bc19`](https://github.com/sorinirimies/zed-tokenburn/commit/a00bc19933233eb5ea06886f93edc5ffb579c92e))
- Nightly cargo update 2026-12-01 ([`ab6c284`](https://github.com/sorinirimies/zed-tokenburn/commit/ab6c2846024833f7bb4c7fc54b2a2aa1ed18eec2))
- Nightly cargo update 2026-11-27 ([`5981116`](https://github.com/sorinirimies/zed-tokenburn/commit/59811160846975f158b8c1b2e5b61183dc323003))
- Nightly cargo update 2026-11-26 ([`a91527b`](https://github.com/sorinirimies/zed-tokenburn/commit/a91527b173519edb96e4b3061fefb04e7be1cdb3))
- Nightly cargo update 2026-11-24 ([`743bf66`](https://github.com/sorinirimies/zed-tokenburn/commit/743bf66f891745690e81599021943450192008e6))
- Nightly cargo update 2026-11-24 ([`e5c9095`](https://github.com/sorinirimies/zed-tokenburn/commit/e5c9095f6ca88e4877c8bc5bc40783b4e5ac4d99))
- Update cookie/url/rustix for RUSTSEC-2026-0594, -0592, -0486 ([`30bf582`](https://github.com/sorinirimies/zed-tokenburn/commit/30bf5820a93c7e04334e47087ac7ddd4599caa9c))

### 📦 Build

- Add gitea-microlab remote to justfile and remotes script ([`cab591d`](https://github.com/sorinirimies/zed-tokenburn/commit/cab591d7bce683700b8ad8cb6a5fb8dabfddc726))

### 🔄 CI and release

- Cancel superseded runs (concurrency group) ([`5ff7417`](https://github.com/sorinirimies/zed-tokenburn/commit/5ff74174093873bbaff1639997f8a10c83706b63))
- Fix workflow parity tests for the Codeberg mirror; deps: serde_json 1.0.157 ([`a541e58`](https://github.com/sorinirimies/zed-tokenburn/commit/a541e58fec693e465e647c8d4691864205d91326))
- Skip the Git LFS pre-push check when mirroring to Codeberg ([`92afc90`](https://github.com/sorinirimies/zed-tokenburn/commit/92afc90cbd9a85643d44fe6dc695618dfa8c2555))
- Mirror the default branch and tags to Codeberg ([`17eda07`](https://github.com/sorinirimies/zed-tokenburn/commit/17eda07ac1759729fdb8fa6e174372214579f2db))
- Move the nightly failure notice into scripts/ci/notify_failure.nu ([`8bc5754`](https://github.com/sorinirimies/zed-tokenburn/commit/8bc575492b16f8baf51def3b7b8feee3a91f8fb8))
- Open an issue when the nightly fails; fix header comment ([`7180cee`](https://github.com/sorinirimies/zed-tokenburn/commit/7180cee80d16ec86e73659a83c9455fc7c907e11))

### 🔧 Chores

- **license:** Dual license under MIT OR Apache-2.0 ([`c664472`](https://github.com/sorinirimies/zed-tokenburn/commit/c664472d0d01c57304357bc5334cd6455240e030))

## [0.1.4](https://github.com/sorinirimies/zed-tokenburn/compare/v0.1.3...v0.1.4) — 2026-11-20

### 🐛 Bug fixes

- **cost:** Show Zed's cost, estimated from the model price (tokenburn-core 0.4.2) ([`8d1f678`](https://github.com/sorinirimies/zed-tokenburn/commit/8d1f678f4cc358bb0e8ca0bc6111174e9457be1f))

## [0.1.3](https://github.com/sorinirimies/zed-tokenburn/compare/v0.1.2...v0.1.3) — 2026-11-19

### 🐛 Bug fixes

- **status:** Keep the status line always shown; spin only while reading the logs ([`6ae538a`](https://github.com/sorinirimies/zed-tokenburn/commit/6ae538ae28c5af5f30dba21c842c02b16c2ac938))

### 📚 Documentation

- Fix the doc link to the spinner ([`15a0151`](https://github.com/sorinirimies/zed-tokenburn/commit/15a01518bb16b0e58e5f40630985a1bfc71d945a))
- Describe the always-on status line in the registry PR text ([`02a4ef7`](https://github.com/sorinirimies/zed-tokenburn/commit/02a4ef753ebdb51a60f5b2ef53cf46a0658cd312))
- Re-record the status bar GIF with the flash and the period picks ([`38620fd`](https://github.com/sorinirimies/zed-tokenburn/commit/38620fd57665db2a9d3206ffa36415fa252c3c21))

### 📦 Dependencies

- Nightly cargo update 2026-11-18 ([`7b28d00`](https://github.com/sorinirimies/zed-tokenburn/commit/7b28d0053af9681eb0eecf5e3825308b7d07b154))
- Nightly cargo update 2026-11-17 ([`44d5221`](https://github.com/sorinirimies/zed-tokenburn/commit/44d522118863197c1a9215ded7ef3e6eaf00d970))
- Nightly cargo update 2026-11-16 ([`0326a0a`](https://github.com/sorinirimies/zed-tokenburn/commit/0326a0a46eda6d47e20aadb10e275d3033def3f3))
- Bump tokenburn-core to 0.4.0 (savings detail) ([`26c9dbf`](https://github.com/sorinirimies/zed-tokenburn/commit/26c9dbf7546d8e16f25c93e7b77d0d7f0b5eb429))
- Nightly cargo update 2026-11-14 ([`609f053`](https://github.com/sorinirimies/zed-tokenburn/commit/609f0539534e6cdb45847a6f20617ae1acb5a1ab))
- Nightly cargo update 2026-11-13 ([`5645ea7`](https://github.com/sorinirimies/zed-tokenburn/commit/5645ea716f530a509ae0b590f707902c118fd212))
- Bump tokenburn-core to 0.3.15 (libsqlite3-sys 0.40, RUSTSEC-2026-0459) ([`fc52f23`](https://github.com/sorinirimies/zed-tokenburn/commit/fc52f23655d95821436e2adb1c22df914ebe379c))
- Nightly cargo update 2026-11-10 ([`dedacd4`](https://github.com/sorinirimies/zed-tokenburn/commit/dedacd4eaf9e10f88020bcad9ccdfd7e83e5a303))
- Nightly cargo update 2026-11-09 ([`63aceed`](https://github.com/sorinirimies/zed-tokenburn/commit/63aceed97b617c16aad86f4e22508332e0947cc0))

## [0.1.2](https://github.com/sorinirimies/zed-tokenburn/compare/v0.1.1...v0.1.2) — 2026-11-07

### ✨ Features

- The status line flashes instead of a permanent spinner; code actions pick today, week, month, year or all ([`b4a6950`](https://github.com/sorinirimies/zed-tokenburn/commit/b4a695012bb3642482119bac32e619d06f0f06d6))
- Just setup installs tokenburn-zed (crates.io, GitHub release as fallback) and links both extensions into Zed ([`1116f0a`](https://github.com/sorinirimies/zed-tokenburn/commit/1116f0ac496c5a11155f4aa75dc2d5c475655c12))

### 📚 Documentation

- Store the demo recordings as plain files; the Zed extension registry rejects Git LFS ([`8ed84cd`](https://github.com/sorinirimies/zed-tokenburn/commit/8ed84cd707fce162c300a50c41557d5ca531988c))

### 📦 Dependencies

- Nightly cargo update 2026-11-07 ([`553f338`](https://github.com/sorinirimies/zed-tokenburn/commit/553f3381c2099d5e566fde88174b79efd3f657f1))
- Nightly cargo update 2026-11-06 ([`f78c895`](https://github.com/sorinirimies/zed-tokenburn/commit/f78c895651efa4f514d2816d5f5d372427e8fa16))
- Nightly cargo update 2026-11-05 ([`88131cb`](https://github.com/sorinirimies/zed-tokenburn/commit/88131cbfab8941d6cfc3e1ac06c5c75c09a84841))
- Nightly cargo update 2026-11-04 ([`32c68a6`](https://github.com/sorinirimies/zed-tokenburn/commit/32c68a66e71feda22ac66751d30764b301153704))
- Nightly cargo update 2026-11-03 ([`5fe2a34`](https://github.com/sorinirimies/zed-tokenburn/commit/5fe2a345fa7cc722714c1e790ebb09f20307778a))

### 🔄 CI and release

- Download archives to a file so curl retries a dropped transfer, instead of piping into tar ([`e64eea8`](https://github.com/sorinirimies/zed-tokenburn/commit/e64eea897810f83b1a4e7d36a1f91388d298f660))
- Scan the git history for secrets with gitleaks ([`805c1e3`](https://github.com/sorinirimies/zed-tokenburn/commit/805c1e326f926e7b15112cef978461638fb7a265))
- Gate on unused dependencies (cargo machete) ([`93f2148`](https://github.com/sorinirimies/zed-tokenburn/commit/93f2148cc9fdfbb1244c166c99baf109f97c4c11))

## [0.1.1](https://github.com/sorinirimies/zed-tokenburn/compare/v0.1.0...v0.1.1) — 2026-11-02

### ✨ Features

- Move to tokenburn-core 0.3.13 and leave pi plugins' savings to pi ([`461a5d7`](https://github.com/sorinirimies/zed-tokenburn/commit/461a5d70b84e4f302905fe3936c11ebaaeab90b3))

### 🐛 Bug fixes

- **scripts:** Show git's error when a remote operation fails ([`2bddaa3`](https://github.com/sorinirimies/zed-tokenburn/commit/2bddaa32fa1a348bfdb22bc4ddf83a81bbfb1277))

### 📚 Documentation

- Drop the per-repo agent rules skill; the shared skills cover it ([`7bfe1d0`](https://github.com/sorinirimies/zed-tokenburn/commit/7bfe1d0a5cd0e1d6164e8a8ecfe9065ad0dee848))
- This repo's agent rules as a project skill in .agents/skills ([`5153bc7`](https://github.com/sorinirimies/zed-tokenburn/commit/5153bc793fa5ac91d49b369cb0a0aab35d57f963))
- Add demo recordings to the README ([`7191d74`](https://github.com/sorinirimies/zed-tokenburn/commit/7191d747975423d3071a43238839712248faf2b6))

### 📦 Dependencies

- Nightly cargo update 2026-11-02 ([`857d15a`](https://github.com/sorinirimies/zed-tokenburn/commit/857d15a1d320377afdd78e6875c34eea19eef469))
- Bump dirs from 6.0.0 to 7.0.0 (#4) ([`212759e`](https://github.com/sorinirimies/zed-tokenburn/commit/212759e4a96e0c696467dbb7efbcfe5eb4485788))

### 🔄 CI and release

- Let Dependabot scan only the root manifest ([`29c1654`](https://github.com/sorinirimies/zed-tokenburn/commit/29c16547d20c2044be406a018cbacb86983ab729))
- Split CI into one job per quality-gate step on both hosts and name every step ([`8946d16`](https://github.com/sorinirimies/zed-tokenburn/commit/8946d16afa514fba9644b28a8ea4b827fdf26c62))
- Merge green Dependabot PRs after CI and let Dependabot bump cargo dependencies ([`84d0647`](https://github.com/sorinirimies/zed-tokenburn/commit/84d06479da8290837ffe3a20b962a9ef56ea7828))
- Bump softprops/action-gh-release from 2 to 3 (#2) ([`b3bc42a`](https://github.com/sorinirimies/zed-tokenburn/commit/b3bc42a88487ec1882d1371b2ad26d1c9782407f))
- Bump dependabot/fetch-metadata from 2 to 3 (#1) ([`2621721`](https://github.com/sorinirimies/zed-tokenburn/commit/2621721f126ea3343b21c448ffae0a40875bd0dc))

### 🔧 Chores

- Ignore .codegraph index ([`3570e70`](https://github.com/sorinirimies/zed-tokenburn/commit/3570e70374df49d9b5b0a5d6eb8b21f3b9ef4237))

## [0.1.0](https://github.com/sorinirimies/zed-tokenburn/releases/tag/v0.1.0) — 2026-11-01

### ✨ Features

- Open tokenburn's desktop and web dashboards from Zed ([`fb3f3e5`](https://github.com/sorinirimies/zed-tokenburn/commit/fb3f3e5a4b9e6548b2d6bd31d76e3e8b8d7b27d8))
- Detect LSP or MCP from the first message when started without a mode ([`a298cb3`](https://github.com/sorinirimies/zed-tokenburn/commit/a298cb3d49823aedf1e234c201c3d72661a92514))
- Tokenburn-zed language server and MCP server on tokenburn-core ([`2b13f58`](https://github.com/sorinirimies/zed-tokenburn/commit/2b13f5844b6303350d929e98a9911bec86fe6ab1))

### 🧩 Zed integration

- Move the MCP server into its own tokenburn-mcp-server extension ([`2e4aff5`](https://github.com/sorinirimies/zed-tokenburn/commit/2e4aff5a8afffdd482bda4ff8328b5e7093715e0))
- Reuse the language server's binary for the context server ([`cefdb34`](https://github.com/sorinirimies/zed-tokenburn/commit/cefdb3487fdc0181dd43e857e2f3caded26d7382))
- Offer the code actions on the first line by default ([`24a0dd6`](https://github.com/sorinirimies/zed-tokenburn/commit/24a0dd6e6ae50b6a6e0a19a942e9a3cb257a5c1c))
- Zed extension that downloads and starts tokenburn-zed ([`aea4dd9`](https://github.com/sorinirimies/zed-tokenburn/commit/aea4dd93c37b2de690aa51a824ad242483efce59))

### ♻️ Refactor

- **ext:** Pure, unit-tested helpers for finding and downloading the binary ([`309ccf1`](https://github.com/sorinirimies/zed-tokenburn/commit/309ccf1b1dcf355bbbbba5eb79432b36b0e506fa))

### 📚 Documentation

- Two extensions and the registry publishing guide ([`b615b06`](https://github.com/sorinirimies/zed-tokenburn/commit/b615b06f219561e00c7056e57f531e8f10cfee60))
- Dashboards, code-action placement and context-server setup ([`0e21fa6`](https://github.com/sorinirimies/zed-tokenburn/commit/0e21fa6736f3955ace778edc0aacafe5ebc5d53f))
- README ([`8f63b01`](https://github.com/sorinirimies/zed-tokenburn/commit/8f63b01aadd3e59c190175b8435729caa9eec317))

### 🧪 Tests

- Expect the platform separator in absolute_joins_the_extension_dir ([`f90d1c6`](https://github.com/sorinirimies/zed-tokenburn/commit/f90d1c6ae0724b4d4940ee90e03702b3ca0acd43))
- Cargo-fuzz targets for settings, MCP messages, file URIs and charts ([`244a4e2`](https://github.com/sorinirimies/zed-tokenburn/commit/244a4e2e59a1cdff4b79fd3473a427daccccd1d2))

### 📦 Build

- Nushell-only tooling from the create-rust-project template ([`855a77b`](https://github.com/sorinirimies/zed-tokenburn/commit/855a77b971d8b6a3a8813bd7cf909288908098e5))
- **just:** Remote, release, dependency and nightly-on-demand recipes ([`1494db2`](https://github.com/sorinirimies/zed-tokenburn/commit/1494db28164fcaf10f8dfbfe3a9ab17ee6239017))

### 🔄 CI and release

- **fuzz:** Fall back to an older nightly when the latest cannot build ([`6828870`](https://github.com/sorinirimies/zed-tokenburn/commit/682887045d1f83872f7bc591f51107e7795c8ffe))
- Pin the MSRV toolchain via @master so Dependabot leaves it alone ([`617d372`](https://github.com/sorinirimies/zed-tokenburn/commit/617d37266448eae21af28dd541e66aa8346563ed))
- Nightly dependency update on Gitea, keep both hosts in sync ([`1039e87`](https://github.com/sorinirimies/zed-tokenburn/commit/1039e872410d8dbffb80c1e1aa506523a426871a))
- Check both extensions, build them the way Zed does ([`cb0ec61`](https://github.com/sorinirimies/zed-tokenburn/commit/cb0ec614890b4216762b1ff80fbd2930201d3bd3))
- Nushell release scripts, quality gate, GitHub and Gitea workflows ([`71836f6`](https://github.com/sorinirimies/zed-tokenburn/commit/71836f67a2179798791c6a78b7619e485d922709))


