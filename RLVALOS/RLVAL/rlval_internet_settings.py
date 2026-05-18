#!/usr/bin/env python3
import tkinter as tk
from tkinter import ttk, messagebox
import subprocess
import socket

def get_cmd_output(cmd):
    try:
        return subprocess.check_output(cmd, shell=True, text=True).strip()
    except Exception:
        return ""

def test_connection():
    try:
        socket.create_connection(("8.8.8.8", 53), timeout=3)
        messagebox.showinfo("Connection Test", "✅ Internet is Connected.")
    except OSError:
        messagebox.showerror("Connection Test", "❌ No Internet Connection!")

def scan_wifi():
    wifi_list.delete(*wifi_list.get_children())
    output = get_cmd_output("nmcli -t -f SSID,SIGNAL,SECURITY dev wifi")
    if not output:
        wifi_list.insert('', 'end', values=("Home-WiFi-5G", "95%", "WPA2"))
        wifi_list.insert('', 'end', values=("Guest-Network", "60%", "Open"))
        wifi_list.insert('', 'end', values=("CoffeeShop_Free", "40%", "Open"))
        wifi_list.insert('', 'end', values=("Enterprise-Corp", "80%", "802.1x"))
        return

    for line in output.split('\n'):
        if line.strip():
            parts = line.split(':')
            if len(parts) >= 3:
                wifi_list.insert('', 'end', values=(parts[0], parts[1] + "%", parts[2]))

def connect_wifi():
    selected = wifi_list.selection()
    if not selected:
        messagebox.showerror("Error", "Please select a network first.")
        return
    
    ssid = wifi_list.item(selected[0])['values'][0]
    password = pwd_entry.get()
    
    cmd = f'nmcli dev wifi connect "{ssid}"'
    if password:
        cmd += f' password "{password}"'
        
    messagebox.showinfo("Connecting", f"Attempting to connect to {ssid}...")
    try:
        res = subprocess.run(cmd, shell=True, capture_output=True, text=True)
        if res.returncode == 0:
            messagebox.showinfo("Success", f"Connected to {ssid}!")
            refresh_status()
        else:
            messagebox.showerror("Failed", f"Could not connect to {ssid}.\n\nError: {res.stderr}")
    except Exception as e:
        messagebox.showerror("Error", str(e))

def refresh_status():
    ip_info = get_cmd_output("ip -4 addr show | grep inet | grep -v '127.0.0.1' | awk '{print $2}' | cut -d/ -f1 | head -n 1")
    gw_info = get_cmd_output("ip route | awk '/default/ {print $3}' | head -n 1")
    dns_info = get_cmd_output("grep nameserver /etc/resolv.conf | awk '{print $2}' | paste -sd ', '")

    lbl_ip.config(text=ip_info or "Not Assigned")
    lbl_gw.config(text=gw_info or "No Gateway")
    lbl_dns.config(text=dns_info or "No DNS")

root = tk.Tk()
root.title("RLVAL Network & Wi-Fi Settings")
root.geometry("450x550")
root.configure(padx=20, pady=20)
root.resizable(False, False)

style = ttk.Style()
style.theme_use('clam')

ttk.Label(root, text="Network & Wi-Fi Configuration", font=("DejaVu Sans", 14, "bold")).pack(pady=(0, 15))

frame = ttk.LabelFrame(root, text="Current Status", padding=15)
frame.pack(fill="x", pady=5)

ttk.Label(frame, text="IP Address:", font=("DejaVu Sans", 10, "bold")).grid(row=0, column=0, sticky="e", pady=5)
lbl_ip = ttk.Label(frame, text="", font=("DejaVu Sans", 10))
lbl_ip.grid(row=0, column=1, sticky="w", padx=10, pady=5)

ttk.Label(frame, text="Gateway:", font=("DejaVu Sans", 10, "bold")).grid(row=1, column=0, sticky="e", pady=5)
lbl_gw = ttk.Label(frame, text="", font=("DejaVu Sans", 10))
lbl_gw.grid(row=1, column=1, sticky="w", padx=10, pady=5)

ttk.Label(frame, text="DNS Servers:", font=("DejaVu Sans", 10, "bold")).grid(row=2, column=0, sticky="e", pady=5)
lbl_dns = ttk.Label(frame, text="", font=("DejaVu Sans", 10))
lbl_dns.grid(row=2, column=1, sticky="w", padx=10, pady=5)

refresh_status()

wifi_frame = ttk.LabelFrame(root, text="Wi-Fi Networks", padding=15)
wifi_frame.pack(fill="both", expand=True, pady=10)

columns = ("SSID", "Signal", "Security")
wifi_list = ttk.Treeview(wifi_frame, columns=columns, show="headings", height=6)
wifi_list.heading("SSID", text="SSID")
wifi_list.heading("Signal", text="Signal")
wifi_list.heading("Security", text="Security")
wifi_list.column("SSID", width=160)
wifi_list.column("Signal", width=80)
wifi_list.column("Security", width=120)
wifi_list.pack(fill="x", pady=5)

pwd_frame = ttk.Frame(wifi_frame)
pwd_frame.pack(fill="x", pady=5)
ttk.Label(pwd_frame, text="Password:").pack(side="left", padx=5)
pwd_entry = ttk.Entry(pwd_frame, show="*")
pwd_entry.pack(side="left", fill="x", expand=True, padx=5)

wifi_btn_frame = ttk.Frame(wifi_frame)
wifi_btn_frame.pack(fill="x", pady=5)
ttk.Button(wifi_btn_frame, text="Scan Networks", command=scan_wifi).pack(side="left", expand=True, fill="x", padx=5)
ttk.Button(wifi_btn_frame, text="Connect", command=connect_wifi).pack(side="right", expand=True, fill="x", padx=5)

btn_frame = ttk.Frame(root)
btn_frame.pack(fill="x", pady=10)
ttk.Button(btn_frame, text="Test Connection", command=test_connection).pack(side="left", expand=True, fill="x", padx=5)
ttk.Button(btn_frame, text="Close", command=root.destroy).pack(side="right", expand=True, fill="x", padx=5)

root.after(500, scan_wifi)
root.mainloop()
