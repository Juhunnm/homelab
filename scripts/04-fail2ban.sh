#!/bin/bash
# Fail2ban 설치 + 설정 적용 (SSH 2222 방어: 3회 실패 시 1시간 차단)
set -euo pipefail

sudo apt update
sudo apt install -y fail2ban

# 설정 파일 적용 (port 2222, maxretry 3, bantime 1h)
sudo cp "$(dirname "$0")/../configs/jail.local" /etc/fail2ban/jail.local

sudo systemctl enable fail2ban
sudo systemctl restart fail2ban

# 확인
sudo fail2ban-client status sshd
