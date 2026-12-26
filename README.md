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

## 已发布（2026-12-26，Pages 地址 `/25.12/x86_64/packages.adb`，索引约 27KB）

当前 `packages.adb` 含 **51 个主包（39 个 luci-app 插件 + 12 个核心/组件）+ 120 个多语言 i18n 包 = 171 个 apk 文件**：

代理 / 网络：
- luci-app-passwall2（26.12.1-r217；默认只带 xray-core / sing-box 基础核心，可选 Haproxy/SS/SSR/V2ray-Plugin/Simple-Obfs 默认关闭）
- luci-app-v2raya-nextgen
- luci-app-homeproxy（sing-box 核心由官方源提供）
- luci-app-nikki + nikki 2026.12.12-r19 + mihomo 1.19.35-r39
- geoview、tcping、chinadns-ng（passwall2 依赖）
- luci-app-zerotier
- luci-app-openvpn-server
- luci-app-wolplus
- luci-app-socat
- luci-app-tailscale-community、luci-app-frpc（官方源已有同名包；apk 会优先选官方版，后续清理）
- luci-app-cloudflared-next + cloudflared-next 2026.12.2
- luci-app-rclone、luci-app-frps、luci-app-openvpn-client、luci-app-openvpn-plus、luci-app-samba4、luci-app-ipsec-server
- 第 9 批新增：luci-app-aliddns、luci-app-cf-dns-speedtest、luci-app-dnspod、luci-app-ipinfo、luci-app-onliner、luci-app-temp-status、luci-app-timedreboot、luci-app-sysctl、luci-app-rtbwmon、luci-app-substore、luci-app-supervisord、luci-app-haproxy-manager、luci-app-microsocks、luci-app-tcpdump、luci-app-xray、luci-app-nekobox、luci-app-dnscrypt-proxy2、luci-app-dnsproxy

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
- `apk update` 接受签名索引，合并索引 11769 个包（最新批）
- 各新增包 `apk search` 可见；`apk add --simulate` 对部分包验证通过（例如 cloudflared-next、openlist2、zerotier、homeproxy、syncthing、frpc、smartdns、mosdns、transmission-web-control）；部分包因路由器已预装/官方更高版本或自定义内核 kmod 版本差异，模拟表现与全新官方 25.12.7 系统不同（见下）。

## 已知问题 / 待处理

- **luci-app-openclash**：依赖 ruby → 需要先编 rustc 1.96（host，含 LLVM），首次 CI 冷构建超过 100 分钟，尚未纳入；
  需要缓存构建产物或专用长任务镜像。
- **内核 kmod 版本差异**：本仓库 Compile 环境是官方 SDK 的 6.12.122 内核，kmod 依赖走官方 kmods 源；使用者路由器的内核若为自编译配置（内核包版本哈希不同），依赖 kmod 的插件可能提示 kernel 版本冲突。标准官方 25.12.7 不受影响。
- 重复包：luci-app-frpc、luci-app-transmission、luci-app-tailscale-community 官方源已有更新版本，建议下一批从本源自建列表剔除以节省构建时间。
- 构建耗时：当前每次运行会全量重建依赖（无缓存）；含 samba4/ipsec-server/strongswan 等大型依赖时一次 2 小时 49 分（run 51956098180），仅普通包约 75~115 分钟；后续需做增量/缓存发布。
- 官方源重复：已从自建清单移除 luci-app-frpc / luci-app-transmission / luci-app-tailscale-community / luci-app-frps / luci-app-samba4 / luci-app-adguardhome（官方源已有同名更新版）；目前 51 主包里 39 个 luci-app 插件。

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
