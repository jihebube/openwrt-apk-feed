#!/bin/bash
set -eux
bash setup.sh
cd /builder 2>/dev/null || cd .
sed -e 's,https://git.openwrt.org/feed/,https://github.com/openwrt/,' \
    -e 's,https://git.openwrt.org/openwrt/,https://github.com/openwrt/,' \
    -e 's,https://git.openwrt.org/project/,https://github.com/openwrt/,' \
    feeds.conf.default > feeds.conf
echo 'src-link jihe /feed/' >> feeds.conf
./scripts/feeds update -a
./scripts/feeds install -p jihe -f luci-app-openclash
make defconfig
echo ===BEFORE
grep -E '^CONFIG_PACKAGE_(luci-app-openclash|ruby|ruby-yaml|dnsmasq-full|bash|curl|ip-full|kmod-tun|unzip|luci-compat|kmod-inet-diag)=m' .config | head -30
grep -E '^CONFIG_PACKAGE_[A-Za-z0-9_.+-]+=m$' .config | while read -r l; do
  sym=${l%%=*}
  sed -i "s|^${sym}=m$|# ${sym} is not set|" .config
done
if grep -q '^# CONFIG_PACKAGE_luci-app-openclash is not set' .config; then
  sed -i 's|^# CONFIG_PACKAGE_luci-app-openclash is not set$|CONFIG_PACKAGE_luci-app-openclash=m|' .config
else
  echo 'CONFIG_PACKAGE_luci-app-openclash=m' >> .config
fi
echo ===AFTER
grep -E '^CONFIG_PACKAGE_(luci-app-openclash|ruby|ruby-yaml|dnsmasq-full)=m' .config || true
echo ===BUILD_START
time make package/luci-app-openclash/compile -j"$(nproc)" V=s
echo ===BUILT
find bin/packages/x86_64 -name 'luci-app-openclash*.apk' -ls
