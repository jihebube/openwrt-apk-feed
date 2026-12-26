# Provenance / NOTICE

This repository is an unofficial OpenWrt 25.12 apk feed. Package recipes and files under
`feed/` are sourced from the open-source `kiddin9/op-packages` feed (GPL-2.0), pinned from
commit `2b437bbeda488d087764f1166080f12a40f5c859`, and are built in GitHub Actions against
the official OpenWrt 25.12.7 SDK. Each package keeps its own upstream license.

Main packages and upstream projects (see each `feed/<pkg>/` directory for original LICENSE/headers):

| Package | Upstream / source | License (as declared upstream) |
| --- | --- | --- |
| luci-app-openclash | https://github.com/vernesong/OpenClash | MIT |
| luci-app-passwall2 | https://github.com/xiaorouji/openwrt-passwall2 (op-packages recipe) | GPL-3.0 |
| luci-app-v2raya-nextgen | v2rayA project (Apache-2.0) | Apache-2.0 |
| luci-app-homeproxy | ImmortalWrt homeproxy | GPL-2.0-only |
| luci-app-nikki / nikki | https://github.com/nikkinikki-org/OpenWrt-nikki | GPL-3.0 |
| mihomo | https://github.com/MetaCubeX/mihomo | GPL-3.0 |
| luci-app-ddns-go / ddns-go | https://github.com/jeessy2/ddns-go | MIT |
| luci-app-openlist2 / openlist2 | https://github.com/OpenListTeam/OpenList | AGPL-3.0-only |
| luci-app-mosdns / mosdns | https://github.com/IrineSistiana/mosdns | GPL-3.0-only |
| geo2txt | https://github.com/sbwml/geo2txt | see package files |
| geoview | https://github.com/snowie2000/geoview | Apache-2.0 |
| tcping | https://github.com/Lienol/tcping | GPL-2.0-only |
| chinadns-ng | https://github.com/zfl9/chinadns-ng (prebuilt upstream release binary) | AGPL-3.0-only |
| cloudflared-next / luci-app-cloudflared-next | cloudflare/cloudflared prebuilt binary + LuCI app | Apache-2.0 |
| vlmcsd / luci-app-vlmcsd | https://github.com/Wind4/vlmcsd | see package files |
| luci-app-zerotier | op-packages feed recipe; upstream LuCI app | see package files |
| luci-app-openvpn-server | op-packages feed recipe; upstream LuCI app | see package files |
| luci-app-partexp | op-packages feed recipe; upstream LuCI app | see package files |
| luci-app-diskman | lisaac/luci-app-diskman | AGPL-3.0 |
| luci-app-transmission / transmission-web-control | transmissionbt + QuickBox/transmission-web-control | MIT |
| luci-app-smartdns | https://github.com/pymumu/smartdns | GPL-3.0-or-later |
| luci-app-socat / luci-app-syncthing / luci-app-frpc / luci-app-tailscale-community / luci-app-wolplus | op-packages feed recipes; upstream LuCI apps | see package files |

For each package directory under `feed/`, preserve the upstream LICENSE/README and copyright
headers. If any rights holder objects, the offending package will be removed.

GPL-2.0 text: see `LICENSE` (copied from kiddin9/op-packages).
