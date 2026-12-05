#!/usr/bin/env bash
# Sincroniza o cofre com o repositório git remoto: commit, pull --rebase, push.
# Em conflito, aborta o rebase e registra no log; nunca força nada.
set -u
COFRE="${MEMORIA_COFRE:-$(cat "$HOME/.config/memoria/cofre" 2>/dev/null)}"
LOG="${MEMORIA_LOG:-$HOME/.config/memoria/sync.log}"
LOCK="${TMPDIR:-/tmp}/memoria-sync.lock"
log() { printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" >> "$LOG"; }

mkdir -p "$(dirname "$LOG")"
mkdir "$LOCK" 2>/dev/null || exit 0
trap 'rmdir "$LOCK"' EXIT
[ -n "$COFRE" ] && cd "$COFRE" 2>/dev/null || { log "cofre não encontrado"; exit 1; }
git rev-parse --git-dir >/dev/null 2>&1 || { log "o cofre não é um repositório git"; exit 1; }

if [ -d .git/rebase-merge ] || [ -d .git/rebase-apply ]; then log "rebase pendente: resolva manualmente"; exit 1; fi

git add -A
git diff --cached --quiet || git commit -q -m "sync: $(hostname -s) $(date '+%Y-%m-%d %H:%M')"
git remote | grep -q . || { log "sem remoto: só commit local"; exit 0; }

if ! git pull -q --rebase 2>>"$LOG"; then
  git rebase --abort 2>/dev/null; log "conflito no pull: rebase abortado, nada enviado"; exit 1
fi
if [ -n "$(git log -q '@{u}..HEAD' 2>/dev/null)" ]; then
  git push -q 2>>"$LOG" && log "enviado" || log "falha no push"
fi
