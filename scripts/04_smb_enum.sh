#!/bin/bash
# =============================================================
# 04_smb_enum.sh
# Enumeração de usuários/compartilhamentos SMB no Metasploitable2
# via sessão nula (null session), antes do password spraying.
# =============================================================

TARGET="${1:-192.168.56.101}"

echo "[*] Listando compartilhamentos SMB (sessão nula) em $TARGET..."
smbclient -L "//$TARGET/" -N

echo
echo "[*] Enumerando usuários, grupos e políticas de senha com enum4linux..."
enum4linux -a "$TARGET" | tee "enum4linux_${TARGET}.txt"

echo
echo "[+] Revise enum4linux_${TARGET}.txt e extraia os nomes de usuário válidos"
echo "    para alimentar a wordlist de usuários (../wordlists/usuarios.txt)."
echo "    Dica: grep -oP '(?<=user:\\[).*?(?=\\])' enum4linux_${TARGET}.txt"
