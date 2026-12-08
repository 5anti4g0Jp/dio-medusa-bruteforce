#!/bin/bash
# =============================================================
# 01_recon_nmap.sh
# Reconhecimento inicial do Metasploitable2 na rede host-only.
# Execute no Kali Linux, dentro da VM de ataque.
# =============================================================

# Ajuste a sub-rede conforme o seu adaptador host-only (ex: 192.168.56.0/24)
SUBNET="192.168.56.0/24"

echo "[*] Descobrindo hosts ativos em $SUBNET..."
sudo nmap -sn "$SUBNET"

echo
echo "[*] Informe o IP do Metasploitable2 encontrado acima."
read -p "IP do alvo: " TARGET

echo "[*] Varredura de portas e serviços em $TARGET..."
sudo nmap -sC -sV -p- "$TARGET" -oN "scan_${TARGET}.txt"

echo "[+] Resultado salvo em scan_${TARGET}.txt"
echo "[+] Verifique principalmente as portas 21 (FTP), 139/445 (SMB) e 80 (DVWA, se hospedado separadamente)."
