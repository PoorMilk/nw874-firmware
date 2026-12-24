#!/bin/bash
# Description: OpenWrt DIY script part 2 (After Update feeds)

# 1. 修改默认后台 IP（如果你习惯 192.168.1.1 可以不改）
sed -i 's/192.168.1.1/192.168.1.1/g' package/base-files/files/bin/config_generate

# 2. 修改默认主机名称
sed -i 's/ImmortalWrt/NW874-360T7/g' package/base-files/files/bin/config_generate

# 3. 主题：只保留 design
#    luci-light 集合的 Makefile 硬依赖 +luci-theme-bootstrap（select 优先级高于
#    `# CONFIG_PACKAGE_luci-theme-bootstrap is not set`），不替换掉的话 defconfig
#    会把 bootstrap / bootstrap-dark / bootstrap-light 三个包又拉回来。
if [ -d feeds/luci/collections ]; then
	find feeds/luci/collections -type f -name Makefile -exec sed -i 's/luci-theme-bootstrap/luci-theme-design/g' {} +
	echo "luci-light theme dependency -> luci-theme-design"
else
	echo "::warning::feeds/luci/collections 不存在，跳过主题依赖替换"
fi
