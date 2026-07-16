# Homelab 복구 절차
1. git clone <이 저장소>
2. bash scripts/01-system-setup.sh   # docker 등 설치
3. bash scripts/02-firewall.sh       # 방화벽
4. bash scripts/03-ssh-harden.sh     # SSH
5. 각 폴더의 .env.example → .env 복사 후 실제 값 채우기
6. cd infra && docker compose up -d
7. cd monitoring && docker compose up -d
