#!/bin/bash
set -eux
pwd
ls -la / | head -20
ls -la /builder 2>/dev/null | head -20
bash setup.sh
cd /builder 2>/dev/null || cd .
pwd
ls -la | head -20
sed -e 's,https://git.openwrt.org/feed/,https://github.com/openwrt/,' \
    -e 's,https://git.openwrt.org/openwrt/,https://github.com/openwrt/,' \
    -e 's,https://git.openwrt.org/project/,https://github.com/openwrt/,' \
    feeds.conf.default > feeds.conf
echo 'src-link jihe /feed/' >> feeds.conf
./scripts/feeds update -a
./scripts/feeds install -p jihe -f luci-app-openclash
make defconfig
echo ===CONFIG_AFTER_DEFCONFIG
grep -E '^CONFIG_PACKAGE_(luci-app-openclash|ruby|ruby-yaml|dnsmasq-full|tailscale|frpc|syncthing|smartdns)(=| is not)' .config || true
