#!/bin/bash
set -e

echo "==> Configurando vcan0..."

modprobe vcan 2>/dev/null || echo "  (módulo vcan já carregado ou indisponível, continuando...)"

if ! ip link show vcan0 &>/dev/null; then
    ip link add dev vcan0 type vcan
    echo "  vcan0 criada"
else
    echo "  vcan0 já existia"
fi

ip link set up vcan0
echo "==> vcan0 pronta:"
ip -d link show vcan0
echo ""

exec "$@"
