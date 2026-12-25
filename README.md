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

3. 安装插件：

   ```sh
   apk add luci-app-openclash
   ```

公钥同时放在仓库的 `keys/jihe-feed.pem`，签名私钥只存在于 GitHub Actions 的加密 secret 中，不进仓库。

## 当前批次（验证中）

- luci-app-openclash（下一批：依赖 ruby 链要编 rust，CI 冷构建耗时长，单独处理）
- luci-app-tailscale-community
- luci-app-frpc
- luci-app-socat
- luci-app-syncthing
- luci-app-smartdns

> 首批用于验证构建、签名和发布链路；后续会按 Kwrt 25.12 目录逐个分档扩充（代理/DNS/下载/NAS/网络工具等）。

## 构建与发布

- 工作流：`.github/workflows/build.yml`，使用 `openwrt/gh-action-sdk` + `openwrt/sdk:x86_64-25.12.7`
- 产出：`bin/packages/x86_64/jihe/*.apk` 与签名的 `packages.adb`，发布到 GitHub Pages（`25.12/x86_64/`）
- 手动触发：`Actions → Build apk feed → Run workflow`，可填写要编的包名列表
- 环境要求：Actions secret `APK_PRIVATE_KEY`（P-256 EC 私钥 PEM，对应 `keys/jihe-feed.pem`）

## 来源与许可

- 包配方与源码来自 `kiddin9/op-packages`（GPL-2.0），对应 commit 与各包上游见 `NOTICE.md`。
- 每个包保留其原始许可证；`LICENSE` 为本仓库根目录补充的 GPL-2.0 文本。
- 本仓库与 OpenWrt、Kwrt、kiddin9 官方均无关；如权利人有异议会立即下架相关文件。
