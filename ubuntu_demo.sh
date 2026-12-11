#!/usr/bin/env bash
# ubuntu_demo.sh — Informações do sistema estilo Ubuntu
# Lê /etc/os-release (se existir), memória, disco e uptime, com fallback.
# Como rodar: bash ubuntu_demo.sh

set -u

echo "🟠 Informações do sistema (estilo Ubuntu)"
echo "=========================================="

echo
echo "🐧 Sistema operacional:"
if [ -r /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  echo "   Nome:    ${PRETTY_NAME:-${NAME:-desconhecido}}"
  echo "   Versão:  ${VERSION_ID:-desconhecida}"
  echo "   ID:      ${ID:-desconhecido}"
else
  echo "   /etc/os-release não encontrado (fallback: uname)"
  echo "   Sistema: $(uname -s) $(uname -r)"
fi
echo "   Kernel:  $(uname -r)"
echo "   Máquina: $(uname -m)"

echo
echo "🧠 Memória RAM:"
if command -v free >/dev/null 2>&1; then
  free -h | awk 'NR==2 {print "   total:", $2, "| usada:", $3, "| livre:", $4}'
elif [ -r /proc/meminfo ]; then
  awk '/MemTotal|MemAvailable/ {printf "   %s %s %s\n", $1, $2, $3}' /proc/meminfo
else
  echo "   Informação de memória indisponível neste sistema."
fi

echo
echo "💾 Disco (raiz /):"
if command -v df >/dev/null 2>&1; then
  df -h / | tail -n 1 | awk '{print "   total:", $2, "| usado:", $3, "| livre:", $4, "| uso:", $5}'
else
  echo "   Comando df indisponível neste sistema."
fi

echo
echo "⏱️  Tempo ligado (uptime):"
if command -v uptime >/dev/null 2>&1; then
  uptime -p 2>/dev/null || uptime
elif [ -r /proc/uptime ]; then
  segundos=$(cut -d. -f1 /proc/uptime)
  echo "   $((segundos / 3600))h $(((segundos % 3600) / 60))min"
else
  echo "   Informação de uptime indisponível neste sistema."
fi

echo
echo "✅ Coleta concluída (somente leitura, nada foi alterado)."
