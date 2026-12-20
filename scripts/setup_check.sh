#!/usr/bin/env bash
# Verifica se todas as ferramentas necessárias estão instaladas no Kali Linux.

TOOLS=("nmap" "medusa" "ftp" "smbclient")
echo "[*] Verificando dependências do laboratório..."
for tool in "${TOOLS[@]}"; do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "  [OK] $tool encontrado em $(command -v "$tool")"
    else
        echo "  [FALTANDO] $tool não encontrado. Instale com: sudo apt update && sudo apt install -y $tool"
    fi
done
