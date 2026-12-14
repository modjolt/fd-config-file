# sharkdp/fd: Read extra fd arguments from the file named by FD_CONFIG_PATH, one argument…

_In the author's words:_ Read extra fd arguments from the file named by FD_CONFIG_PATH, one argument per line. Leave fd unchanged when that variable is unset. --no-config ignores the file.

## Get this feature

_No link to this mod has been added yet, so there is no request to paste. Its author adds one when they publish it (`modjolt export config-file --url <its GitHub address, pinned to a commit>`)._

## What changes

- `src/cli.rs`
- `src/main.rs`

## Compatibility and verification

| Field | Value |
|---|---|
| Upstream source | https://github.com/sharkdp/fd.git |
| Base / mod version | v10.5.2 (`b2a287b39937`) / mod `4a8e0b963892` |
| Last tested | VERIFIED on v10.5.2 · darwin-arm64 · 2026-12-14. The checks run the fd binary from shell scripts. The ModJolt CLI that recorded the result was Node 25.1.0, which is the `node` on that machine's PATH. fd does not use Node, and Node 25 is not a ModJolt runtime. |
| Behavioral checks | `hidden-from-config`, `no-config-flag` (fail without the mod, pass with it); guards: `stock-unchanged` (must not change) |
| Application regression coverage | not run by the author (your agent can run sharkdp/fd's own tests: `modjolt test`) |
| Runtime | `modjolt use --link` gives you a command that runs the last verified copy |
| Permissions and trust | Someone else's code. Nothing of it runs before your own approval. Its checks, dependency install and build then run in the operating system's sandbox (macOS: sandbox-exec; Linux: bubblewrap): your home folder, other projects and drives closed, writes only inside the app copy, no network (the dependency download alone reaches package registries, and runs no scripts; the dependencies' install scripts, the app's own lifecycle scripts such as `prepare`, and builds then run sandboxed without network and without the git repository). The app then runs with your own rights |
| Dependencies | none |

Author-reported evidence; your agent runs every check again on your copy before the mod is used. A passing check proves the behaviour it tests, not that the code is safe or bug-free. This is not a security certification.

## Make it yours

```text
Extend this mod with my idea: <your idea>. Keep config-file as a pinned parent, verify my new behavior independently and prepare my extension for sharing without publishing it yet.
```

## Update or remove

Ask your agent to update sharkdp/fd or remove this mod. An update carries the mod to the new release and checks it again; if it cannot be made green, your copy stays as it was. `modjolt undo` goes back one step. This covers the app's code only; data the app stored while the mod ran stays.

## Credits and license

- Upstream: [sharkdp/fd](https://github.com/sharkdp/fd) is distributed under the MIT License and the Apache License 2.0. Copies are in this folder: [UPSTREAM-LICENSE-MIT](UPSTREAM-LICENSE-MIT), [UPSTREAM-LICENSE-APACHE](UPSTREAM-LICENSE-APACHE). The code change is a modification of fd and is shared under those licences.
- This mod: Amit Spitzer
- Independent mod, not endorsed by the sharkdp/fd project. Made with ModJolt (this line may be removed; licence notices stay).
