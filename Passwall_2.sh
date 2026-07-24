#!/bin/sh
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
GRAY='\033[0;37m'
NC='\033[0m' # No Color
TOTAL_STEPS=9
echo "Running as root..."
sleep 2
clear

uci set system.@system[0].zonename='Europe/Moscow'

#uci set network.wan.peerdns="0"

#uci set network.wan6.peerdns="0"

#uci set network.wan.dns='1.1.1.1'

#uci set network.wan6.dns='2001:4860:4860::8888'

uci set system.@system[0].timezone='<+03>-3'

#uci commit system

#uci commit network

#uci commit

/sbin/reload_config

SNNAP=`grep -o SNAPSHOT /etc/openwrt_release | sed -n '1p'`

if [ "$SNNAP" == "SNAPSHOT" ]; then

echo -e "${YELLOW} SNAPSHOT Version Detected ! ${NC}"

#Удалить скрипт

exit 1

else

echo -e "${GREEN} Updating Packages ... ${NC}"

fi

. /etc/openwrt_release

OPENWRT_MAJOR="${DISTRIB_RELEASE%%.*}"

if [ "$OPENWRT_MAJOR" -ge 25 ]; then
    PKG_MANAGER="apk"
else
    PKG_MANAGER="opkg"
fi

if [ -f /etc/os-release ]; then
    . /etc/os-release
fi

if [ "$PKG_MANAGER" = "apk" ]; then

    if [ -n "$OPENWRT_ARCH" ]; then
        ARCH="$OPENWRT_ARCH"
    else
        echo -e "${RED}Cannot determine package architecture!${NC}"
        exit 1
    fi

else

    if [ "$PKG_MANAGER" = "opkg" ]; then
        ARCH=$(opkg print-architecture | awk 'END {print $2}')
    else
        echo -e "${RED}Unknown package manager!${NC}"
        exit 1
    fi

fi
clear

echo -e "${CYAN}=========================================${NC}"
echo -e "${CYAN}        Passwall2 Installer${NC}"
echo -e "${CYAN}=========================================${NC}"
echo

echo -e "${GREEN}OpenWrt Version :${NC} $DISTRIB_RELEASE"
echo -e "${GREEN}Architecture    :${NC} $ARCH"
echo -e "${GREEN}Package Manager :${NC} $PKG_MANAGER"
echo



step() {
    echo -e "${CYAN}[$1/$TOTAL_STEPS]${NC} ${GREEN}$2...${NC}"
}

ok() {
	if [ -n "$1" ]; then
    echo -e "${GREEN}      ✓ $1${NC}"
	else
	echo -e "${GREEN}  ✓ Done${NC}"
fi

}

fail() {
    echo -e "${RED}      ✗ Failed${NC}"
    exit 1
}


BASE_URL="https://github.com/Marmadd/Passwall-2/releases/download/26.7.16-1"

if [ "$PKG_MANAGER" = "apk" ]; then
    EXT="apk"
else
    EXT="ipk"
fi

PASSWALL2_FILE="luci-app-passwall2-26.7.16-r1.${EXT}"
GEOVIEW_FILE="geoview-0.2.6-r1_${ARCH}.${EXT}"
TCPING_FILE="tcping-0.3-r1_${ARCH}.${EXT}"
RU_LANG_FILE="luci-i18n-passwall2-ru-26.7.16.${EXT}"


step 1 "Updating package lists"

if [ "$PKG_MANAGER" = "apk" ]; then
    apk update || fail
else
    opkg update || fail
fi

ok

pkg_install() {
    if [ "$PKG_MANAGER" = "apk" ]; then
        apk add --allow-untrusted "$@"
    else
        opkg install "$@"
    fi
}

pkg_remove() {
    if [ "$PKG_MANAGER" = "apk" ]; then
        apk del "$@"
    else
        opkg remove "$@"
    fi
}

log() {
    echo -e "${GREEN}[*]${NC} $1"
}

step 2 "Removing dnsmasq"

pkg_remove dnsmasq || fail

ok

step 3 "Installing dependencies"

pkg_install \
    dnsmasq-full \
    kmod-nft-socket \
    kmod-nft-tproxy \
    kmod-ipt-tproxy \
    kmod-nf-tproxy || fail

ok


sleep 2

step 4 "Downloading geoview"

wget -O "/tmp/$GEOVIEW_FILE" "$BASE_URL/$GEOVIEW_FILE" || fail

ok "GEOVIEW_FILE"

sleep 2

step 5 "Downloading tcping"

wget -O "/tmp/$TCPING_FILE" "$BASE_URL/$TCPING_FILE" || fail

ok "TCPING_FILE"

sleep 2

step 6 "Downloading Passwall2"

wget -O "/tmp/$PASSWALL2_FILE" "$BASE_URL/$PASSWALL2_FILE" || fail

ok "PASSWALL2_FILE"

step 7 "Installing Xray-Core"
pkg_install xray-core || fail

ok

step 8 "Installing packages"

pkg_install "/tmp/$GEOVIEW_FILE" || fail
pkg_install "/tmp/$TCPING_FILE" || fail
pkg_install "/tmp/$PASSWALL2_FILE" || fail

ok

step 9 "Cleaning temporary files"

rm -f \
    "/tmp/$GEOVIEW_FILE" \
    "/tmp/$TCPING_FILE" \
    "/tmp/$PASSWALL2_FILE"

ok

echo
echo -e "${GREEN}Install Russian language pack?${NC}"
echo
echo "1)${GREEN} Yes ${NC}"
echo "2)${RED} No ${NC}"
echo

printf "Selection [1-2]: "
read LANG

if [ "$LANG" = "1" ]; then

    echo -e "${GREEN}[*] Installing Russian language...${NC}"

    wget -O "/tmp/$RU_LANG_FILE" "$BASE_URL/$RU_LANG_FILE" || fail

    pkg_install "/tmp/$RU_LANG_FILE" || fail

    rm -f "/tmp/$RU_LANG_FILE"

    ok "$RU_LANG_FILE"
fi

echo
echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}      Installation Completed ✔${NC}"
echo -e "${GREEN}=========================================${NC}"
echo
echo -e "${CYAN}OpenWrt Version :${NC} $DISTRIB_RELEASE"
echo -e "${CYAN}Architecture    :${NC} $ARCH"
echo -e "${CYAN}Package Manager :${NC} $PKG_MANAGER"
echo
echo -e "${MAGENTA}Thank you for using Passwall2 Installer!${NC}"
echo -e "${MAGENTA}GitHub: https://github.com/Marmadd${NC}"
echo
echo -e "${MAGENTA} Made with Love By : Marmadd ${NC}"

