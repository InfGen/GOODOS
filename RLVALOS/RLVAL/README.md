# RLVAL Desktop Operating System

**RLVAL** is a lightweight, user-friendly Linux distribution built on [Alpine Linux](https://alpinelinux.org/). It is designed from the ground up for real users who want a simple, clean, and blazingly fast desktop experience without bloatware.

## Features & Philosophy

* **Fast and Lightweight:** Built entirely on top of Alpine Linux. Total footprint is incredibly small and boots in seconds.
* **Friendly Desktop:** Comes with a fully configured Windows-style desktop experience powered by IceWM. It includes a start menu, standard taskbar, and desktop application shortcuts.
* **Included Tools:**
  - `firefox` (Web Browser)
  - `mousepad` (A lightweight Notepad application)
  - `pcmanfm` (A visual File Explorer)
  - Customizable Terminal
  - System Settings (`lxappearance`, `lxrandr`)
  - A custom Python-based **Wi-Fi and Network Settings** utility.
* **Easy Networking:** Comes with NetworkManager and `wpa_supplicant` pre-installed so you can easily connect to wireless networks right from the GUI.
* **Sudo By Default:** The default user `rlval` has `NOPASSWD` sudo privileges to easily install new software.

## How to Run RLVAL (Docker Virtual Desktop)

You can run RLVAL directly inside a Docker container. It hosts its own virtual screen (Xvfb) and provides access via a built-in VNC server.

```bash
cd RLVAL
docker build -t rlval:latest .

# Run the OS and expose the VNC port
docker run -p 5900:5900 -it rlval:latest
```

### Accessing the Desktop
Once the container is running, open any VNC Viewer (like RealVNC, Remmina, or macOS Screen Sharing) and connect to:
`localhost:5900` (No password required).

## How to Build RLVAL (Bootable ISO)

If you want to install RLVAL natively on a bare-metal laptop or desktop, or run it inside a standard Virtual Machine (VirtualBox, VMware, Proxmox):

1. Launch a standard Alpine Linux container/machine.
2. Run the `build_iso.sh` script provided in this repository.
```bash
sh build_iso.sh
```
3. The script will download the Alpine build tools, inject the custom **RLVAL** packages and UI files, and compile a bootable `.iso` file.
4. Flash the `.iso` to a USB stick and boot!
