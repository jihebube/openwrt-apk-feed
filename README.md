# openwrt-apk-feed

Unofficial **OpenWrt 25.12 apk** package feed for x86_64: third-party LuCI plugins ported from
the opkg era, built and signed automatically by GitHub Actions.

非官方 OpenWrt 25.12 的 apk 第三方插件源（x86_64）。通过 GitHub Actions + 官方 OpenWrt SDK 25.12.7
从源码编译、签名并发布，供给 OpenWrt 25.12（apk）系统安装第三方 LuCI 插件。

## 使用（OpenWrt 25.12.7 / x86_64）

1. 安装本源的公钥（只需一次）：

   ```sh
   mkdir -p /etc/apk/keys
   wget -O /etc/apk/keys/jihe-feed.pem https://jihebube.github.io/openwrt-apk-feed/keys/jihe-feed.pem
   ```

2. 添加 feed（只需一次）：

   ```sh
   echo 'https://jihebube.github.io/openwrt-apk-feed/25.12/x86_64/packages.adb' >> /etc/apk/repositories.d/customfeeds.list
   apk update
   ```

3. 安装插件（示例）：

   ```sh
   apk add luci-app-passwall2
   ```

公钥同时放在仓库的 `keys/jihe-feed.pem`，签名私钥只存在于 GitHub Actions 的加密 secret 中，不进仓库。

## 已发布（2026-12-29，Pages 地址 `/25.12/x86_64/packages.adb`，索引约 154KB）

当前 `packages.adb` 含 **417 个主包（298 个 luci-app 插件 + 119 个库/核心/变体组件）+ 595 个多语言 i18n 包 = 1012 个 apk 文件**：

代理 / 网络：
- luci-app-openclash（0.48.002-r12，通过 `prebuilt/` + `publish-prebuilt.yml` 合并发布；由本地 OpenWrt 完整构建树按同源配方编译，依赖 ruby/ruby-yaml 等来自官方源）
- luci-app-passwall2（26.12.1-r217；默认只带 xray-core / sing-box 基础核心，可选 Haproxy/SS/SSR/V2ray-Plugin/Simple-Obfs 默认关闭）
- luci-app-v2raya-nextgen
- luci-app-homeproxy（sing-box 核心由官方源提供）
- luci-app-nikki + nikki 2026.12.12-r19 + mihomo 1.19.35-r39
- geoview、tcping、chinadns-ng（passwall2 依赖）
- luci-app-zerotier
- luci-app-openvpn-server
- luci-app-wolplus
- luci-app-socat
- luci-app-cloudflared-next + cloudflared-next 2026.12.2
- luci-app-rclone、luci-app-openvpn-client、luci-app-openvpn-plus、luci-app-ipsec-server
- 第 9 批：aliddns、cf-dns-speedtest、dnspod、ipinfo、onliner、temp-status、timedreboot、sysctl、rtbwmon、substore、supervisord、haproxy-manager、microsocks、tcpdump、xray、nekobox、dnscrypt-proxy2、dnsproxy
- 第 10 批：cifs-mount、dnsleaktest、dnsmasq-ipset、dynv6、filetransfer、guest-wifi、iperf、iperf3-server、macvlan、netdata、netstat、nfs、pppoe-server、rtorrent、sms-tool、snmpd-ssl、vsftpd、webdav、ympd、cloudreve、ipsec-vpnd
- 第 11 批：airplay2、cpe、easyupdate、easyconfig-transfer、fileassistant、gps、homebridge、kodexplorer、log、mail、openvpn-server-client、pptp-server、pptpd、pushbot、quickactions、quickfile、ramfree、repeater、shanligong、shutdown、smbuser、synology、taskplan、taskschedule、timecontrol、timewol、torbp、ttl、vantage、vnt2、xlnetacc、xray-status、wizzard、wifidog、wrqr、tinyfilemanager（以上均 luci-app- 前缀，完整清单以 Pages SHA256SUMS 为准）
- 第 12 批（增量发布）：alpha-config、ap-switch、autoreboot、autorepeater、autoshell、cd8021x、cf-optimizer、chatgpt-web、conntrack、control-timewol、cpu-perf、cpu-status、crontab-wizard、disks-info、dogcom、dufs、ghfu、iconhub、interfaces-statistics、kucat-config、mac、pingpacket、poweroff、public-ip-monitor、syncdial
- 第 13 批（增量发布）：appflow、authshield、autoipsetadder、beardropper、bridge、broadbandacc、campusnet、cellularstatus、control-webrestriction、control-weburl、devgate、device-gateway、domain-proxy、fchomo、gpioled、guest-wifi-js、lite-watchdog、modem-manager-next、nodogsplash、oui、overview-manager、packet-capture、parentcontrol、redsocks、tencentddns
- 第 14 批（增量发布）：apfree-wifidog、cpu-status-mini、cqustdotnet、dlna-player、droidmodem、droidnet、footstrap-files、gpsysupgrade、harbor-file-pro、maofan、miniproxy、music-remote-center、nvr、ota、packagesync、picoclaw-ng、poweroffdevice、qos-emong、qosify、rmm-dashboard、sfp-info、smartvpn、sms-tool-js、webviewdev（`luci-app-powersupply` 因缺少 `powersupply` 核心包被 SDK 跳过，未发布）
- 第 15 批（增量发布）：hermes、hijpass、onekeyap、qosmate、squid-adv、suselogin、switch-lan-play、switchtools、tailscale、tencentcloud-cos、tn-lldpd、tn-netports、usb-printer、vantage-updater、xwan
- 第 16 批（增量发布）：powersupply 核心 + luci-app-powersupply、chongyoung、chongyoung2.0、ssr-mudb-server、docker、podman、openthread（8/8 全部发布）
- 第 17 批（增量发布，2026-12-29 清理后）：`luci-lib-taskd`、`luci-lib-xterm`、`taskd`、`luci-lib-iform`、`luci-lib-linkeaseauth` 5 个库/核心 + 19 个插件（ap-modem、multiaccountdial、shortcutmenu、wan-mac、linkeasefull-embed、forcedata、agent2api、codeserver、gogs、heimdall、homeassistant、jackett、jellyfin、memos、navidrome、owntone、vaultwarden、wxedge、xunlei）
  - `luci-app-mymind` 已剔除：上游 my-mind.js 内嵌两个 Google API Key 触发 GitHub secret scanning；告警已按 wont_fix 关闭，工作流同步旧源时会自动删除 `*mymind*.apk` 防止回流
- 第 18 批（增量发布，2026-12-29）：arcadia、casx、chinesesubfinder、crossdesk、demon、dockergo、emby、istorego、lanraragi、mfun、nastools、nextcloud、penpot、photoprism、runmynas、tasks、ubuntu、ubuntu2、unifi、xclient（20/20 发布；`luci-app-sweetreader` 因 SDK feeds install 找不到包被移出本批）
- 第 19 批（增量发布，2026-12-29）：核心 `fancontrol、modeminfo、modemband、autoupdate、cellled、linkback、momo、portalbitrate` + 插件 `luci-app-fancontrol、modeminfo、modemband、autoupdate、cellled、linkback、momo、portalbitrate、mmconfig`（17 项发布；`atinout` 因 CI 下载 GitHub 归档失败已移除，`cpufreq` 未生成包）
- 第 20 批（增量发布，2026-12-29）：`cups、ifb-shaper、internet-detector、iolinesd、mentohust、pingcontrol、profiletime、report、smart-reboot、wrtbwmon` 10 个核心 + 对应 10 个 luci-app 插件（20/20 发布，cups 额外带多个变体包）
- 第 21 批（增量发布，2026-12-29）：`floatip、qiyougamebooster、routelinkd、safeshield、shunt、ssw、telegrambot、thermal-guard、watchdog、xl2tpd-ext、unishare、luci-theme-shadcnui` 核心/主题 + 对应 13 个插件（25/25 发布；`quarkopen` 因 GitHub 归档下载失败被移除）
- 第 22 批（增量发布，2026-12-29）：`cpulimit、gowebdav、natter、filebrowser、lucky、gost、bitsrunlogin-go、cdnspeedtest` 核心 + 对应 8 个插件（16/16 发布；8 个核心的 `PKG_HASH:=skip` 已替换为真实 sha256，cpulimit 去掉错误的 `MAKE_PATH:=src`）
- 第 23 批（增量发布，2026-12-29）：`mnh、ddnsto、xunyou、verysync` 核心 + 对应 4 个插件（8/8 发布，skip 哈希均换成真实 sha256/变量）
- 第 24 批（增量发布，2026-12-29）：自包含核心 `sqm-autorate、docker-lan-bridge、mise-runtime` + 插件 `luci-app-sqm-autorate、luci-app-shadowrt、luci-app-mise`（6/6 发布）
- 第 26 批（增量发布，2026-12-29）：`homebox、uugamebooster、ghttpd、virtualdog` 核心 + 对应 4 个插件（8/8 发布，skip 哈希换成真实 sha256）
- 第 27 批（增量发布，2026-12-29）：`ua2f、3proxy、natmapt` 核心（dir 重命名 `openwrt-natmapt → natmapt`）+ 对应 3 个插件（3proxy 额外产出多个 lib/mod 变体包）
- 第 28 批（增量发布，2026-12-29）：`pikpak-webdav、sunpanel、easytier-next、tailscale-next、clouddrive2` 核心 + 对应 5 个插件（10/10 发布；`shadowsocks-rust-ssserver-next` 因变体包 feeds install 认不到被移除）
- 预编译发布（2026-12-29）：`luci-app-openclash-0.48.002-r12.apk`（8MB）。本地构建树已编好，直接放入 `prebuilt/` 由 `publish-prebuilt.yml` 合并进 Pages 并重签索引，无需在 Actions 里重跑 100+ 分钟 ruby/rust 依赖
- 第 29 批（增量发布，2026-12-29）：`luci-app-device-manager、luci-app-fwlive、luci-app-liteportal`（此前 missing_ref 为文档/测试里的误报）
- 第 30 批（增量发布，2026-12-29）：`meow、51ddns-agent、airconnect、ps3netsrv` 核心 + 对应 4 个插件（8 主包 + 4 i18n，共 12 apk；skip 哈希已换成真实 sha256）

DNS / 下载 / 服务 / NAS：
- luci-app-smartdns + luci-app-mosdns + mosdns 5.3.4-r23 + geo2txt 1.0.1-r2
- luci-app-ddns-go + ddns-go 6.18.4-r31
- luci-app-openlist2 + openlist2 4.2.10-r25
- luci-app-syncthing
- luci-app-transmission + transmission-web-control 20261010-r4（luci-app-transmission 官方源也有更新版本，apk 会优先选官方版）
- luci-app-vlmcsd + vlmcsd 1113-r4
- luci-app-partexp
- luci-app-diskman

验证方式（临时 key + repositories-file，不改路由器正式配置，25.12.7 路由器）：
- 自建源已正式挂到路由器：公钥 `/etc/apk/keys/jihe-feed.pem` + customfeeds 已加；Pages 最新为 417 主包 / 1012 apk（路由器下次 `apk update` 生效）
- 各新增包 `apk search` 可见；`apk add --simulate` 对部分包验证通过（例如 cloudflared-next、openlist2、zerotier、homeproxy、syncthing、frpc、smartdns、mosdns、transmission-web-control）；部分包因路由器已预装/官方更高版本或自定义内核 kmod 版本差异，模拟表现与全新官方 25.12.7 系统不同（见下）。

## 已知问题 / 待处理

- **luci-app-openclash**：已通过 `prebuilt/` + `publish-prebuilt.yml` 纳入（本地完整构建树编译的 0.48.002-r12，依赖 ruby/ruby-yaml 等由官方源提供）；Actions 里仍不适合从零编（ruby→rustc >100 分钟）
- **内核 kmod 版本差异**：本仓库 Compile 环境是官方 SDK 的 6.12.122 内核，kmod 依赖走官方 kmods 源；使用者路由器的内核若为自编译配置（内核包版本哈希不同），依赖 kmod 的插件可能提示 kernel 版本冲突。标准官方 25.12.7 不受影响。
- 重复包/官方源重合：已从自建清单移除 luci-app-frpc / luci-app-transmission / luci-app-tailscale-community / luci-app-frps / luci-app-samba4 / luci-app-adguardhome / luci-app-mymind（上游 my-mind.js 内嵌 Google API Key 触发 GitHub secret scanning）；目前 417 主包里 298 个 luci-app 插件（约 577 总量的 51.6%，有源 463 中约 64.4%）。
- 当前继续按“核心依赖+插件”组合补：`luci-app-sweetreader`、`shadowsocks-rust-ssserver-next` 因包名/目录 feeds install 认不到跳过（已移除）；`atinout`、`quarkopen` 因 GitHub 归档在 CI 下载失败已移除；`cpufreq` 未生成包；`filebrowser-q` 因需 Go 1.27（SDK 只有 1.26.12）跳过；`fogvdn` 下载失败跳过；`PKG_HASH:=skip` 需替换成真实 sha256（可用临时 Actions hash workflow 在 runner 上算）。
- 构建方式：已改为**增量工作流**（从 Pages 同步现有 590+ apk → 只编新包 → 合并 → root 容器 apk mkndx 重签索引）；批 12-14 各约 1.5-2 小时，批 15 约 1 小时，批 16 约 2 小时。旧的全量冷构建单次会到 5h+，已弃用。

## 构建与发布

- 工作流：`.github/workflows/build.yml`，使用 `openwrt/gh-action-sdk@v11` + `openwrt/sdk:x86_64-25.12.7`
- 手动触发：`Actions → Build apk feed → Run workflow`（仅 workflow_dispatch，push 不自动触发）
- 产出：`bin/packages/x86_64/jihe/*.apk` + 签名的 `packages.adb`，发布到 GitHub Pages（`25.12/x86_64/`）
- 当前工作流每次只发布本次列表里的包（整批覆盖 Pages）；扩充批次时必须把要保留的包全部写进列表
- 关键 CI 设置：`PRIVATE_KEY`=Actions secret `APK_PRIVATE_KEY`；`NO_REFRESH_CHECK=1`、`NO_SHFMT_CHECK=1`（避免 feed 挂载非 git 仓库导致 patches 检查失败）

## 来源与许可

- 包配方与源码来自 `kiddin9/op-packages`（GPL-2.0），对应 commit `2b437bbe…`，各包上游见 `NOTICE.md`。
- 每个包保留其原始许可证；`LICENSE` 为本仓库根目录补充的 GPL-2.0 文本。
- 本仓库与 OpenWrt、Kwrt、kiddin9 官方均无关；如权利人有异议会立即下架相关文件。
