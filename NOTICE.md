# Provenance / NOTICE

This repository is an unofficial OpenWrt 25.12 apk feed. Package recipes and files under
`feed/` are sourced from the open-source `kiddin9/op-packages` feed (GPL-2.0), pinned from
commit `2b437bbeda488d087764f1166080f12a40f5c859`, and are built from source in GitHub Actions
against the official OpenWrt 25.12.7 SDK. Each package keeps its own upstream license.

| Package | Upstream project | License (as declared upstream) |
| --- | --- | --- |
| luci-app-openclash | https://github.com/vernesong/OpenClash | MIT |
| luci-app-tailscale-community | https://github.com/Tokisaki-Galaxy/luci-app-tailscale-community | see package files |
| luci-app-frpc | https://github.com/kiddin9/op-packages (feed recipe); upstream LuCI app | see package files |
| luci-app-socat | https://github.com/kiddin9/op-packages (feed recipe); upstream LuCI app | see package files |
| luci-app-syncthing | https://github.com/kiddin9/op-packages (feed recipe); upstream LuCI app | see package files |
| luci-app-smartdns | https://github.com/pymumu/smartdns | GPL-3.0-or-later |

| luci-app-wolplus | kidin9/op-packages (feeds recipe); upstream LuCI app | see package files |
| luci-app-v2raya-nextgen | kidin9/op-packages (feeds recipe); upstream v2rayA project (Apache-2.0) | Apache-2.0 |
| luci-app-homeproxy | kidin9/op-packages (feeds recipe); ImmortalWrt homeproxy | GPL-2.0-only (per file headers) |
| luci-app-mosdns | kidin9/op-packages (feeds recipe); upstream mosdns | GPL-3.0-only |
| mosdns | https://github.com/IrineSistiana/mosdns | GPL-3.0-only |
| geo2txt | https://github.com/sbwml/geo2txt | see package files |

For each package directory under `feed/`, preserve the upstream LICENSE/README and copyright
headers. If any rights holder objects, the offending package will be removed.

GPL-2.0 text: see `LICENSE` (copied from kiddin9/op-packages).
