#!/bin/bash
# SSH 하드닝 설정 적용 (포트 2222, 키 인증만, root 차단)
set -euo pipefail

SRC="$(dirname "$0")/../configs/99-homelab-hardening.conf"
DEST="/etc/ssh/sshd_config.d/99-homelab-hardening.conf"

# 설정 파일 복사
sudo cp "$SRC" "$DEST"

# 문법 검증 — 통과 못 하면 여기서 멈춤 (잠김 방지)
sudo sshd -t

# 검증 통과 시에만 재시작
sudo systemctl restart ssh

echo "완료. ⚠️ 이 창을 닫지 말고, 새 터미널에서 'ssh -p 2222 pi@server' 접속되는지 먼저 확인!"
echo "새 접속이 되면 성공. 안 되면 이 창에서 롤백: sudo rm $DEST && sudo systemctl restart ssh"


