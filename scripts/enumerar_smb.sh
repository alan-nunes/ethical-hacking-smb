#!/bin/bash
# enumerar_smb.sh
# Enumeracao basica de servicos SMB no alvo (uso apenas em laboratorio controlado)
#
# Uso: ./enumerar_smb.sh <IP_DO_ALVO>

ALVO="$1"

if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  exit 1
fi

echo "[*] Verificando portas SMB (139/445) em $ALVO ..."
nmap -p139,445 -sV "$ALVO"

echo ""
echo "[*] Listando compartilhamentos SMB sem autenticacao (acesso anonimo) ..."
smbclient -L "//$ALVO" -N

echo ""
echo "[*] Enumeracao concluida."
