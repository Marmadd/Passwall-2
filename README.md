<p align="center">
  <img src="https://openwrt.org/_media/logo.png" width="180">
</p>

<h1 align="center">Passwall2 Auto Installer</h1>

<p align="center">
Automatic Passwall2 Installer for OpenWrt 24.x / 25.x
</p>

<p align="center">

![OpenWrt](https://img.shields.io/badge/OpenWrt-24.x%20%7C%2025.x-blue?style=for-the-badge)
![Shell](https://img.shields.io/badge/Shell-BusyBox-green?style=for-the-badge)
![License](https://img.shields.io/github/license/Marmadd/Passwall-2?style=for-the-badge)
![Stars](https://img.shields.io/github/stars/Marmadd/Passwall-2?style=for-the-badge)

</p>

---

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

## 💻 Supported Architectures

| Architecture | Status |
|--------------|:------:|
| aarch64_cortex-a53 | ✅ |
| x86_64 | ✅ |
| aarch64_cortex-a72 | ✅ |
| arm_cortex-a9 | 🚧 |
| mipsel_24kc | 🚧 |
| mips_24kc | 🚧 |

> More architectures will be added in future releases.

---

## 📥 Installation

Run:

```sh
wget -O Passwall_2.sh "https://raw.githubusercontent.com/Marmadd/Passwall-2/main/Passwall_2.sh" && chmod +x Passwall_2.sh && ./Passwall_2.sh
```

## 📁 Included Packages

- luci-app-passwall2
- geoview
- tcping
- xray-core

---

## ⚙ Supported OpenWrt Versions

| OpenWrt | Status | Package Manager |
|---------|:------:|:---------------:|
| 24.x.x | ✅ | opkg |
| 25.x.x | ✅ | apk |
| SNAPSHOT | ❌ | Not Supported |
---

## ⚠ Limitations

The installer **does not support OpenWrt SNAPSHOT builds**.

Please use an official **stable release** of OpenWrt (24.x or 25.x).

SNAPSHOT builds may contain incompatible package repositories, which can cause installation failures.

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
## 📸 Installer Preview

```text
=========================================
        Passwall2 Installer
=========================================

OpenWrt Version : 25.05.5
Architecture    : aarch64_cortex-a53
Package Manager : apk

[1/9] Updating package lists...
      ✓ Done

[2/9] Removing dnsmasq...
      ✓ Done

[3/9] Installing dependencies...
      ✓ Done

[4/9] Downloading geoview...
      ✓ geoview-0.2.6-r1_aarch64_cortex-a53.apk

[5/9] Downloading tcping...
      ✓ tcping-0.3-r1_aarch64_cortex-a53.apk

[6/9] Downloading Passwall2...
      ✓ luci-app-passwall2-26.7.16-r1.apk

[7/9] Installing Xray-Core...
      ✓ Done

[8/9] Installing packages...
      ✓ Done

[9/9] Cleaning temporary files...
      ✓ Done
```

---

## ❤️ Credits

Passwall2 developers

https://github.com/Openwrt-Passwall

Installer by **Marmadd**

---

## ⭐ Star the project

If you like this installer, consider giving the repository a ⭐.
