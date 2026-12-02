# ifname

Постоянные имена интерфейсов в стиле Linux для адаптеров Windows: eth0, wlan0, tap0, bnep0, p2p0.

| field | value |
|---|---|
| kind | lib |
| version | 0.1.0 |
| category | lib |
| lib | `ifname` |
| depends | [bdb][] |
| license | MIT |

Даёт каждому адаптеру Windows постоянное имя в стиле Linux: `eth0` для Ethernet, `wlan0` для Wi-Fi, `tap0`, `bnep0` для Bluetooth, `p2p0` для Wi-Fi Direct. Имена хранятся для каждой машины в `.ini\banix.db`, поэтому `ifconfig`, `ip` и `iwconfig` видят одни и те же. Как команда, `ifname [-a]` выводит их.

Пакет [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin) — Unix-подобного окружения для Windows на batch.

## Установка

```bat
batget install ifname
```

## Состояние

Работает. Код следует второму соглашению о вызове banix; вывод и коды выхода совпадают с первой версией.

## Лицензия

MIT, см. [LICENSE.md](LICENSE.md). English: [README.md](README.md).

[bdb]: https://github.com/slnknrr-dev/bdb-lib-in-batchfile-for-pm_batget
