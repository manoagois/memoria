#!/usr/bin/env bash
# Cria o cofre (sem sobrescrever nada) e instala o protocolo nas instruções globais dos agentes.
# uso: instalar.sh <pasta-do-cofre> [arquivo-de-instrucoes ...]
# Sem arquivos, usa ~/.claude/CLAUDE.md e, se existirem, ~/.codex/AGENTS.md e ~/.gemini/GEMINI.md.
set -euo pipefail
[ $# -ge 1 ] || { echo "uso: $0 <pasta-do-cofre> [arquivo-de-instrucoes ...]" >&2; exit 2; }
SKILL="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$1"; COFRE="$(cd "$1" && pwd)"; shift

# 1. estrutura: copia só o que falta
(cd "$SKILL/modelo" && find . -type f) | while IFS= read -r f; do
  destino="$COFRE/${f#./}"
  if [ ! -e "$destino" ]; then mkdir -p "$(dirname "$destino")"; cp "$SKILL/modelo/$f" "$destino"; echo "criado: ${f#./}"; fi
done

# 2. caminho do cofre para o script de sync
mkdir -p "$HOME/.config/memoria"; printf '%s\n' "$COFRE" > "$HOME/.config/memoria/cofre"

# 3. protocolo entre os marcadores, preservando o resto do arquivo
if [ $# -eq 0 ]; then
  set -- "$HOME/.claude/CLAUDE.md"
  [ -d "$HOME/.codex" ] && set -- "$@" "$HOME/.codex/AGENTS.md"
  [ -d "$HOME/.gemini" ] && set -- "$@" "$HOME/.gemini/GEMINI.md"
fi
BLOCO="$(sed "s|{{COFRE}}|$COFRE|g" "$SKILL/protocolo.md")"
for alvo in "$@"; do
  mkdir -p "$(dirname "$alvo")"; touch "$alvo"
  python3 - "$alvo" "$BLOCO" <<'PY'
import re, sys
alvo, bloco = sys.argv[1], sys.argv[2]
s = open(alvo, encoding="utf-8").read()
padrao = re.compile(r"<!-- MEMORIA:INICIO -->.*?<!-- MEMORIA:FIM -->", re.S)
s = padrao.sub(lambda _: bloco, s) if padrao.search(s) else (s.rstrip() + "\n\n" + bloco + "\n").lstrip()
open(alvo, "w", encoding="utf-8").write(s)
PY
  echo "protocolo: $alvo"
done
echo "cofre: $COFRE"
