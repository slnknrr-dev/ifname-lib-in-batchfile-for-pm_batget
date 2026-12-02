# ifname

Stable Linux-style interface names for Windows adapters: eth0, wlan0, tap0, bnep0, p2p0.

| field | value |
|---|---|
| kind | lib |
| version | 0.1.0 |
| category | lib |
| lib | `ifname` |
| depends | [bdb][] |
| license | MIT |

Gives every Windows adapter a Linux-style name that does not change: `eth0` for Ethernet, `wlan0` for Wi-Fi, `tap0`, `bnep0` for Bluetooth, `p2p0` for Wi-Fi Direct. The names are kept per machine in `.ini\banix.db`, so `ifconfig`, `ip` and `iwconfig` agree on them. As a command, `ifname [-a]` lists them.

A package of [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin), a Unix-like userland for Windows written in batch.

## Install

```bat
batget install ifname
```

## Status

Works. The code follows the second banix calling convention; output and exit codes match the first version.

## License

MIT, see [LICENSE.md](LICENSE.md). По-русски: [README_RU.md](README_RU.md).

[bdb]: https://github.com/slnknrr-dev/bdb-lib-in-batchfile-for-pm_batget
