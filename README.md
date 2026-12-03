# FreeBSD ports overlay

This repository contains local port recipes, not a complete FreeBSD ports tree. Use it with a FreeBSD ports tree for the ports framework and dependencies.

| Port | What it provides |
| --- | --- |
| [`devel/electron45`](devel/electron45) | Native FreeBSD Electron runtime for Pear Desktop and Equibop |
| [`games/nightcap`](games/nightcap) | Nightcap launcher for Roblox; requires Linuxulator |
| [`lang/bun`](lang/bun) | Linux Bun runtime; requires Linuxulator |
| [`multimedia/pear-desktop`](multimedia/pear-desktop) | YouTube Music desktop client |
| [`net-im/arrpc-bun`](net-im/arrpc-bun) | Discord Rich Presence RPC server using `lang/bun` |
| [`net-im/equibop`](net-im/equibop) | Discord client with Equicord integration |
| [`net-im/viber`](net-im/viber) | Linux Viber desktop client; requires Linuxulator |
| [`security/ente-auth`](security/ente-auth) | Linux Ente Auth desktop client; requires Linuxulator |
| [`x11-drivers/xf86-input-libinput`](x11-drivers/xf86-input-libinput) | XLibre libinput driver |
| [`x11-servers/xorg-server`](x11-servers/xorg-server) | XLibre server at the `xorg-server` origin |

To check whether a recipe parses with your local ports framework, run `make -C <category>/<port> -V PKGNAME` from this repository. This does not build or install the port.

## Check upstream versions

Build [nvc](https://github.com/Gur0v/nvc) with `gmake -C ../nvc`, then run:

```sh
NVC=../nvc/nvc ./check-versions.sh
NVC=../nvc/nvc ./check-versions.sh lang/bun games/nightcap
```

If `nvc` is on `PATH`, omit `NVC`. The script prints tab-separated port origin,
local `DISTVERSION`, and upstream version for mismatches only. A mismatch is
not an error; a failed check exits nonzero. Nothing updates the recipes or
checksums. Check that the required release asset exists before updating a port.
Viber is not checked because its download URL does not expose a version.
