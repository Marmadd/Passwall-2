# 🚀 Passwall2 Auto Installer

Automatic installation script for **Passwall2** on **OpenWrt 24.x / 25.x**.

## ✨ Features

- ✅ Supports OpenWrt 24.x (opkg)
- ✅ Supports OpenWrt 25.x (apk)
- ✅ Automatic architecture detection
- ✅ Automatic package manager detection
- ✅ Downloads required packages automatically
- ✅ Optional Russian language pack
- ✅ One-command installation

---

## 📦 Supported Architectures

- aarch64_cortex-a53
- aarch64_cortex-a72
- x86_64

> More architectures will be added in future releases.

---

## 📥 Installation

Run:

```sh
wget -O - 
```

## 📁 Included Packages

- luci-app-passwall2
- geoview
- tcping
- xray-core

---

## ⚙ Supported OpenWrt Versions

| Version | Package Manager |
|----------|-----------------|
| OpenWrt 24.x | opkg |
| OpenWrt 25.x | apk |

---

## 🖥 Installation Process

- Detect OpenWrt version
- Detect package manager
- Detect CPU architecture
- Update package list
- Install dependencies
- Download required packages
- Install Passwall2
- Install language pack (optional)
- Cleanup temporary files

---

## 📸 Preview

```
=========================================
        Passwall2 Installer
=========================================

OpenWrt Version : 25.12.5
Architecture    : aarch64_cortex-a53
Package Manager : apk

[1/9] Updating package lists...
      ✓ Done

[2/9] Removing dnsmasq...
      ✓ Done

...
```

---

## ❤️ Credits

Passwall2 developers

https://github.com/xiaorouji/openwrt-passwall

Installer by **Marmadd**

---

## ⭐ Star the project

If you like this installer, consider giving the repository a ⭐.
