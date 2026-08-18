#  Automated Web Service & Monitoring Infrastructure

![Linux](https://img.shields.bg/badge/OS-Linux%20Ubuntu-orange)
![Bash](https://img.shields.bg/badge/Language-Bash%20Shell-blue)
![Nginx](https://img.shields.bg/badge/Web%20Server-Nginx-green)
![Systemd](https://img.shields.bg/badge/Automation-Systemd%20Service-red)

An automated infrastructure monitoring system built on Linux Ubuntu. It includes an Nginx web server running on port 8080, a Bash monitoring script with strict error handling, and Systemd integration for service management.

---

## 🏗 System Architecture

```text
[ Nginx Web Server ]  <--->  [ monitor.sh Script ]  <--->  [ Systemd Service ]
   (Port 8080)                 (Bash + Curl + Awk)        (webmonitor.service)
                                        │
                                        ▼
                                 [ monitor.log ]
🚀 Installation & Usage Guide
1. Clone the repository
git clone https://github.com/YOUR_USERNAME/devops-phase1-webmonitor.git
cd devops-phase1-webmonitor
2. Make the monitoring script executable
chmod +x monitor.sh
3. Run manual check
./monitor.sh
4. Check Systemd Service Status
sudo systemctl start webmonitor
systemctl status webmonitor
