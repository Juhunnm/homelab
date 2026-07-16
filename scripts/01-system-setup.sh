#!/bin/bash
# 시스템 초기 세팅: 업데이트 + Docker 설치 (get.docker.com 방식)
set -euo pipefail

sudo apt update && sudo apt upgrade -y

# Docker 설치 (공식 편의 스크립트)
curl -fsSL https://get.docker.com | sh

# sudo 없이 docker 쓰기 (재로그인 필요)
sudo usermod -aG docker "$USER"

echo "완료. 로그아웃 후 다시 접속해야 docker 그룹 적용됨."
docker --version
docker compose version
