# fd: read arguments from a file (opt-in)

> **Official ModJolt catalog mod.** Pending catalog listing.

In [fd](https://github.com/sharkdp/fd) **v10.5.2**, if `FD_CONFIG_PATH` names a file, fd reads extra arguments from it, one argument per line. `#` starts a comment, blank lines are skipped, and a line with a second argument is an error. Arguments from the file are inserted after the program name, so the command line wins. `--no-config` skips the file. If `FD_CONFIG_PATH` is unset or empty, fd is unchanged.

This is opt-in on purpose. A script that inherits `FD_CONFIG_PATH` will use the file; pass `--no-config` when it should not. fd's maintainers closed the upstream request for a default config file for that reason. This mod does not change fd unless the variable is set.

## Where it works

ModJolt 0.4.0-rc.3, adding this mod as someone else's code:

| System | This mod | How we know |
|---|---|---|
| macOS (Apple silicon) | Supported | No browser checks. `modjolt save` reported VERIFIED in 17s on the maintainer's Mac (2026-12-14): `hidden-from-config` and `no-config-flag` fail on stock fd and pass with the mod; `stock-unchanged` passes. The same binary was then run directly: a file containing `--hidden` lists a dotfile; `--no-config` and an unset variable do not; `--no-hidden` on the command line overrides the file; a missing file exits 1 and names `FD_CONFIG_PATH`. |
| Linux | Not yet verified | These checks have not been run on Linux. |

Build: fd is Rust. `modjolt install` fetches crates first. The release build is offline only after that fetch. No browser.

Paste this into Claude Code on your Mac (on Linux this mod is not yet verified):

```text
Give me sharkdp/fd with this exact mod: https://github.com/modjolt/fd-config-file/tree/0d329d16b89a003c6cc9065f20d5a593281bf5ea/config-file and nothing else. If ModJolt is not installed, get it only from its official release https://github.com/modjolt/modjolt/releases/tag/v0.4.0-rc.3 and, before installing, verify the release and asset attestations with gh and check that the archive's SHA-256 is 0157dd5af28eb511f6777d3ef3fb35b0e6e86d9928a8ddb3c059999b18410053. Use a fresh copy of fd v10.5.2. Show me what the mod changes and stop for my own approval before any third-party code runs. Stop if any verification fails.
```

This link is pinned to commit `0d329d16b89a003c6cc9065f20d5a593281bf5ea`. This page can change; the pinned files cannot. Nothing of the mod runs until you approve it in your own terminal.


## What it does and doesn't do

Reads only the file named by `FD_CONFIG_PATH`. Does not look in the home directory, does not load a default path, and does not follow a second file. Not a copy of the closed upstream pull request. Answers [sharkdp/fd#362](https://github.com/sharkdp/fd/issues/362) for people who want the opt-in.

Checked on fd v10.5.2 (`b2a287b3993768e0ec52f0852916917f23fb2a38`) with ModJolt 0.4.0-rc.3. fd's own test suite was not run (`modjolt test` can run it). The checks do not use Node. The ModJolt command that recorded the result happened to run on Node 25.1.0 because that is the `node` on the machine's PATH. Node 25 is not a ModJolt runtime.

**[What it changes, its checks and evidence →](config-file/README.md)**

Independent mod, not endorsed by the fd project. The code change follows fd's MIT license and Apache License 2.0 ([UPSTREAM-LICENSE-MIT](config-file/UPSTREAM-LICENSE-MIT), [UPSTREAM-LICENSE-APACHE](config-file/UPSTREAM-LICENSE-APACHE)). This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)).

Made with [ModJolt](https://github.com/modjolt/modjolt): *Don't rebuild it. Make it yours.*
