# fd: a config file that stays out of the way until you ask

fd has no config file. [Forty people asked for one](https://github.com/sharkdp/fd/issues/362). The maintainers closed the request because a file fd always read would also change fd inside scripts that inherit the environment.

**Asked for in** [fd #362](https://github.com/sharkdp/fd/issues/362).

## Evidence

This mod does not do that. In [fd](https://github.com/sharkdp/fd) **v10.5.2**, fd is unchanged until you set `FD_CONFIG_PATH` to a file. That file is one argument per line. `#` starts a comment, blank lines are skipped, and a line with a second argument is an error. The command line wins. `--no-config` skips the file. A script that should not see the file passes `--no-config`.

```text
# ~/.config/fd/config
--hidden
--follow
```

```text
FD_CONFIG_PATH=~/.config/fd/config fd
```

With `--hidden` in that file, fd lists `visible.txt` and `.secret.txt`. With `--no-config`, or with `FD_CONFIG_PATH` unset, `.secret.txt` stays hidden. A missing file exits 1 and names the variable. The transcript is in [config-file/DEMO.txt](config-file/DEMO.txt).

## Try this mod

**Where it works** (adding this mod as someone else's code):

| System | This mod | How we know |
|---|---|---|
| macOS (Apple silicon) | Supported | No browser checks. `modjolt save` reported VERIFIED in 17s on the maintainer's Mac (2026-12-14): `hidden-from-config` and `no-config-flag` fail on stock fd and pass with the mod; `stock-unchanged` passes. The same binary was then run directly: a file containing `--hidden` lists a dotfile; `--no-config` and an unset variable do not; `--no-hidden` on the command line overrides the file; a missing file exits 1 and names `FD_CONFIG_PATH`. |
| Linux | Not yet verified | These checks have not been run on Linux. |

Build: fd is Rust. `modjolt install` fetches crates first. The release build is offline only after that fetch. No browser.

**1. Install ModJolt in Claude Code** (once): `/plugin install modjolt --marketplace modjolt/modjolt`. One plugin brings the skill and the `modjolt` command, pinned to the current release.

**2.** Paste this into Claude Code on your Mac (on Linux this mod is not yet verified):

```text
Give me sharkdp/fd with this exact mod: https://github.com/modjolt/fd-config-file/tree/0d329d16b89a003c6cc9065f20d5a593281bf5ea/config-file and nothing else. Use ModJolt from its Claude Code plugin; if ModJolt is not installed, stop and ask me to run /plugin install modjolt --marketplace modjolt/modjolt first. Use a fresh copy of fd v10.5.2. Show me what the mod changes and stop for my own approval before any third-party code runs.
```

This link is pinned to commit `0d329d16b89a003c6cc9065f20d5a593281bf5ea`. This page can change; the pinned files cannot. Nothing of the mod runs until you approve it in your own terminal.

## What it does and doesn't do

Reads only the file named by `FD_CONFIG_PATH`. Does not look in the home directory, does not load a default path, and does not follow a second file. Not a copy of the closed upstream pull request. Answers [sharkdp/fd#362](https://github.com/sharkdp/fd/issues/362) for people who want the opt-in.

Checked on fd v10.5.2 (`b2a287b3993768e0ec52f0852916917f23fb2a38`) with ModJolt 0.4.0-rc.3. The checks run the fd binary. fd's own test suite was not run. Linux was not run.

**[What it changes, its checks and evidence →](config-file/README.md)** · **Did it work for you? [Tell us](https://github.com/modjolt/modjolt/issues/new?template=it-worked.yml&title=Worked%3A%20modjolt/fd-config-file%20on%20%3Csystem%3E)** (two minutes, optional) · Problems with this mod: open an issue here (no tokens, private URLs or credentials). ModJolt itself: [its repository](https://github.com/modjolt/modjolt).

Independent mod, not endorsed by the fd project. The code change follows fd's MIT license and Apache License 2.0 ([UPSTREAM-LICENSE-MIT](config-file/UPSTREAM-LICENSE-MIT), [UPSTREAM-LICENSE-APACHE](config-file/UPSTREAM-LICENSE-APACHE)). This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)).

Made with [ModJolt](https://github.com/modjolt/modjolt), vibe modding: *Make the feature. Keep the change. Share the feature, not the fork.*
