# DevOps Lab - Week 1

Provisioning and hardening a Ubuntu server using Vagrant, Bash scripting, and Linux tools.

## Projects

### Project 1: Linux Server Provisioning & Hardening
Automated setup of a Ubuntu 20.04 server with:
- New user (`devopsuser`) with sudo privileges
- SSH key-based authentication
- UFW firewall configured
- Audit logging with `auditd`

**Scripts:**
- `scripts/ssh_setup.sh` - Creates user, sets up SSH access
- `scripts/ufw_setup.sh` - Installs and configures UFW firewall
- `scripts/audit_setup.sh` - Installs auditd and sets audit rules

### Project 2: Automated Log Backup
Daily log backup with compression and rotation using bash and cron.

**Scripts:**
- `scripts/log-backup.sh` - Compresses and rotates logs
- `scripts/crontab.txt` - Cron schedule (runs daily at 2AM)

## Tech Stack
- Ubuntu 20.04 (Vagrant + VirtualBox)
- Bash scripting
- OpenSSH
- UFW firewall
- auditd
- cron

## Quick Start

### Prerequisites
- Vagrant
- VirtualBox

### Run
```bash
git clone https://github.com/samkasaju/devops-lab-week1.git
cd devops-lab-week1
vagrant up
```

### SSH into VM
```bash
vagrant ssh
```

### Test backup script manually
```bash
sudo /vagrant/scripts/log-backup.sh
```

## Documentation
Full documentation available in the [Wiki](https://github.com/samkasaju/devops-lab-week1/wiki)

- [User Management Policy](https://github.com/samkasaju/devops-lab-week1/wiki/User-Management-Policy)
- [Linux Hardening Checklist](https://github.com/samkasaju/devops-lab-week1/wiki/Linux-Hardening-Checklist)
- [Log Backup Automation](https://github.com/samkasaju/devops-lab-week1/wiki/Log-Backup-Automation)

## Author
Samriddhi Kasaju
