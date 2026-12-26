# openwrt-apk-feed

Unofficial **OpenWrt 25.12 apk** package feed for x86_64: third-party LuCI plugins ported from
the opkg era, built and signed automatically by GitHub Actions.

非官方 OpenWrt 25.12 的 apk 第三方插件源（x86_64）。目标是尽量补上 apk 时代缺少的第三方插件，
源里的包由 GitHub Actions 使用 OpenWrt 官方 SDK 从源码编译、签名并发布，不搬运 Kwrt 的现成 ipk 二进制。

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
   apk add luci-app-smartdns
   ```

公钥同时放在仓库的 `keys/jihe-feed.pem`，签名私钥只存在于 GitHub Actions 的加密 secret 中，不进仓库。

## 已发布（首批验证，Pages 地址 `/25.12/x86_64/packages.adb`）

- luci-app-tailscale-community
- luci-app-frpc（注意：官方源已有同名包且版本更高，apk 会优先选官方版；下一批会从本源自建清单剔除重复）
- luci-app-socat
- luci-app-syncthing
- luci-app-smartdns
- luci-app-wolplus
- luci-app-v2raya-nextgen
- luci-app-homeproxy
- luci-app-mosdns（本源自建核心：mosdns 5.3.4-r23、geo2txt 1.0.1-r2）
- 以及上述包自动带出的中文/多语言 i18n 包

已做验证（临时 key + repositories-file，不改路由器配置，25.12.7 路由器）：
- 首批 5 个包 + 第二批 4 个插件/2 个核心：`apk update`（合并索引 11695 包）、`apk search` 全部可见
- `apk add --simulate` 依赖可解析：wolplus（1 包）、mosdns（geo2txt + luci-app-mosdns，核心已装/可拉）、homeproxy（sing-box 1.13.21 + ucode-mod-digest + luci-app-homeproxy）、v2raya-nextgen（v2raya 已装）

## 待处理 / 下一批

- luci-app-openclash：依赖 ruby → 需要先编 rustc 1.96（host，含 LLVM），首次 CI 冷构建超过 100 分钟，暂缓；
  已确认 SDK 会因 feeds install 自动拉依赖并编译整套依赖闭包（尝试禁用 .config 依赖无效），需做缓存或单独长任务。
- luci-app-adguardhome：从 op-packages 拷入的目录带 15 个 quilt patches 与自包含源码冲突，构建失败，已从首批移除；
  下一批改找上游干净源码。
- 后续按 Kwrt 25.12 目录分档扩充（代理/DNS/下载/NAS/网络工具等），并剔除官方源已有的重复包。

## 构建与发布

- 工作流：`.github/workflows/build.yml`，使用 `openwrt/gh-action-sdk@v11` + `openwrt/sdk:x86_64-25.12.7`
- 产出：`bin/packages/x86_64/jihe/*.apk` 与签名的 `packages.adb`，发布到 GitHub Pages（`25.12/x86_64/`）
- 手动触发：`Actions → Build apk feed → Run workflow`，可填写要编的包名列表
- 注意：当前工作流每次运行只发布本次列表里的包（整批替换 Pages 内容）；扩充批次时请把要保留的包全部写进列表
- 环境要求：Actions secret `APK_PRIVATE_KEY`（P-256 EC 私钥 PEM，对应 `keys/jihe-feed.pem`）

## 来源与许可

- 包配方与源码来自 `kiddin9/op-packages`（GPL-2.0），对应 commit 与各包上游见 `NOTICE.md`。
- 每个包保留其原始许可证；`LICENSE` 为本仓库根目录补充的 GPL-2.0 文本。
- 本仓库与 OpenWrt、Kwrt、kiddin9 官方均无关；如权利人有异议会立即下架相关文件。
