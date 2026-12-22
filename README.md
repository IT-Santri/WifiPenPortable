# 📡 Portable Headless Wireless Audit Rig (Raspberry Pi 4B)

![Kali Linux](https://img.shields.io/badge/OS-Kali%20Linux%20ARM64-557C94?style=for-the-badge&logo=kalilinux&logoColor=white)
![Raspberry Pi](https://img.shields.io/badge/Hardware-Raspberry%20Pi%204B-A22846?style=for-the-badge&logo=raspberrypi&logoColor=white)
![Bash](https://img.shields.io/badge/Automation-Bash%20CLI-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)

A self-contained, battery-powered, headless wireless security auditing rig engineered to operate stealthily inside a backpack and be controlled entirely via a smartphone SSH terminal.

> **Disclaimer:** *This project is built strictly for authorized penetration testing, educational research, and personal network security auditing.*

---

## 📸 Hardware & Mobile CLI Interface

| Backpack-Ready Portable Rig | Custom Mobile-Friendly Bash Menu |
| :---: | :---: |
| ![Portable Rig](images/rig-hardware.jpg) | ![CLI Menu](images/cli-menu.png) |
| *RPi 4B + Dual USB Wi-Fi + External Power Bank* | *Operated headless via Smartphone SSH client* |

---

## 🧰 Hardware Bill of Materials (BOM)

* **Main Compute:** Raspberry Pi 4 Model B (4GB RAM) running Kali Linux
* **Primary Wireless Interface (`wlan1`):** TP-Link USB Wi-Fi Adapter v1 (Supports Monitor Mode & Packet Injection)
* **Secondary Wireless Interface (`wlan2`):** Dual-Band 2.4GHz / 5GHz USB Wi-Fi Adapter (High-gain scanning & packet capture)
* **Management Interface (`wlan0`):** Onboard Raspberry Pi Wi-Fi configured as an isolated management hotspot/client for smartphone SSH access
* **Power Supply:** High-capacity portable USB-C Power Bank for off-grid field mobility

---

## ⚙️ System Architecture & Workflow

```text
[ Smartphone (Termux / SSH Client + GPS) ]
                   │
                   ▼ (SSH over Local Wi-Fi / USB Tethering)
┌─────────────────────────────────────────────────────────┐
│  Raspberry Pi 4B (Kali Linux - Headless CLI Mode)       │
│                                                         │
│  ├── 💻 Custom Bash Control Menu ("IT-Santri CLI")      │
│  ├── 📶 wlan1 (TP-Link v1) ──► Packet Capture / Audit   │
│  └── 📡 wlan2 (Dual-Band)  ──► 2.4GHz/5GHz Reconnaissance│
└─────────────────────────────────────────────────────────┘
```

---

## 🚀 Key Features & Custom Automation

To eliminate the need for a laptop, keyboard, or external monitor in the field, I developed a custom **Interactive Bash CLI Menu** tailored for narrow smartphone screens:

1. **One-Tap Interface Mode Switching:** Quickly toggle external adapters between `Monitor Mode` and `Managed Mode` without typing repetitive `airmon-ng` or `ip link` commands.
2. **Stealth CLI Power-Saving Mode:** Dynamically switches `systemd` targets (`systemctl isolate multi-user.target`) to unload the desktop GUI on demand—keeping idle RAM consumption **under 300MB**, CPU temperatures cool (**~40°C–44°C**), and extending power bank battery life.
3. **Wardriving & Capture Automation:** Streamlined launch scripts for Kismet wireless reconnaissance (with phone GPS integration) and automated handshake/PMKID capture conversion.

---

## 🛠️ Skills Demonstrated
* **Embedded Linux Optimization:** Headless Kali Linux tuning, `systemd` target management, and thermal/power efficiency on ARM64 hardware.
* **Bash Scripting & UX:** Designing error-resistant terminal menus optimized for mobile SSH workflows.
* **Wireless Networking:** 802.11a/b/g/n/ac interface management, monitor mode configuration, and RF reconnaissance.
