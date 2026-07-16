#!/bin/bash
# 파이 방화벽 설정 재현
# 열린 포트: 2222(SSH), 80(HTTP), 443(HTTPS)
set -euo pipefail

# 기본 정책: 들어오는 건 막고, 나가는 건 허용
sudo ufw default deny incoming
sudo ufw default allow outgoing

# 필요한 포트만 개방
sudo ufw allow 2222/tcp comment 'SSH'
sudo ufw allow 80/tcp   comment 'HTTP'
sudo ufw allow 443/tcp  comment 'HTTPS'

# 활성화 (--force로 확인 프롬프트 스킵)
sudo ufw --force enable

# 결과 확인
sudo ufw status numbered
