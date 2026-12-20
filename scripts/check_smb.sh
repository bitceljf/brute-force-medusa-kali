#!/usr/bin/env bash
# Validação rápida de compartilhamentos SMB após descoberta de credenciais.

if [ $# -lt 1 ]; then
    echo "Uso: $0 <IP_DO_METASPLOITABLE> [USUARIO]"
    exit 1
fi

TARGET_IP="$1"
USER="${2:-msfadmin}"

echo "[*] Listando compartilhamentos SMB em $TARGET_IP como usuário '$USER'..."
smbclient -L "//$TARGET_IP" -U "$USER"
