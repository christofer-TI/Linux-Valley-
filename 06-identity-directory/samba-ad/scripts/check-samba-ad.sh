#!/bin/bash
#
# Linux Valley
# Script de validacao do Samba Active Directory
#
# Executar no controlador de dominio (dc1).
#

OK=0
ERRO=0

echo "=== Linux Valley | Samba AD Check ==="
echo

echo "[1] Verificando servico Samba AD DC..."

if systemctl is-active --quiet samba-ad-dc; then
    echo "[OK] Samba AD DC esta ativo."
    ((OK++))
else
    echo "[ERRO] Samba AD DC nao esta ativo."
    ((ERRO++))
fi

echo
echo "[2] Verificando resolucao DNS do controlador..."

if host dc1.linux-valley.test > /dev/null 2>&1; then
    echo "[OK] Resolucao DNS do controlador funcionando."
    ((OK++))
else
    echo "[ERRO] Falha na resolucao DNS do controlador."
    ((ERRO++))
fi

echo
echo "[3] Verificando registro SRV do LDAP..."

if host -t SRV _ldap._tcp.linux-valley.test > /dev/null 2>&1; then
    echo "[OK] Registro SRV do LDAP encontrado."
    ((OK++))
else
    echo "[ERRO] Registro SRV do LDAP nao encontrado."
    ((ERRO++))
fi

echo
echo "[4] Verificando registro SRV do Kerberos..."

if host -t SRV _kerberos._tcp.linux-valley.test > /dev/null 2>&1; then
    echo "[OK] Registro SRV do Kerberos encontrado."
    ((OK++))
else
    echo "[ERRO] Registro SRV do Kerberos nao encontrado."
    ((ERRO++))
fi

echo
echo "=== Resultado da verificacao ==="
echo "Verificacoes aprovadas: $OK"
echo "Verificacoes com falha: $ERRO"

if [ "$ERRO" -eq 0 ]; then
    exit 0
else
    exit 1
fi
