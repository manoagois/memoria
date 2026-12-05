---
name: memoria
description: Dá memória entre sessões ao agente com um cofre de notas em Markdown (Obsidian). Cria o cofre, instala o protocolo de ler antes e registrar depois nas instruções globais (Claude Code, Codex, Gemini), liga a sincronização por git entre máquinas e faz manutenção (índices, notas duplicadas, auditoria). Use quando a pessoa disser "configura a memória", "quero que você lembre das minhas decisões", "segundo cérebro", "cofre do Obsidian para o agente", "sincroniza a memória", "arruma o índice da memória" ou reclamar que o agente esquece o que foi decidido.
---

# Memória

O trabalho de todo dia não passa por esta skill: depois de instalado, o protocolo fica nas instruções globais e o agente lê e registra sozinho. Esta skill serve para **instalar**, **sincronizar** e **cuidar** do cofre.

## Instalar

1. Pergunte onde fica o cofre. Sugira `~/Documents/Memória` (ou um cofre do Obsidian que a pessoa já tenha; nada existente é sobrescrito).
2. Rode `scripts/instalar.sh "<pasta>"`. Ele cria a estrutura que falta, guarda o caminho em `~/.config/memoria/cofre` e escreve o protocolo entre `<!-- MEMORIA:INICIO -->` e `<!-- MEMORIA:FIM -->` em `~/.claude/CLAUDE.md` (e em `~/.codex/AGENTS.md` e `~/.gemini/GEMINI.md`, se essas pastas existirem). Rodar de novo atualiza o bloco sem duplicar e sem mexer no resto do arquivo. Outro arquivo de instruções: passe o caminho como argumento a mais.
3. Mostre o que foi criado e diga que vale a partir da próxima conversa.

## Sincronizar entre máquinas (opcional)

1. O cofre vira um repositório git **privado** (`git init`, `gh repo create <nome> --private --source . --push`, ou o remoto que a pessoa preferir). Nunca público: o cofre guarda decisões e contexto de trabalho.
2. Configure hooks do Claude Code em `~/.claude/settings.json`, preservando os hooks que já existem:
   - `SessionStart`: comando `<skill>/scripts/sync.sh`, timeout 30.
   - `Stop`: comando `(nohup <skill>/scripts/sync.sh >/dev/null 2>&1 &)`, timeout 5, para não travar o fim da resposta.
3. Em outra máquina: clone o cofre, rode `scripts/instalar.sh` apontando para o clone e configure os mesmos hooks.
4. O log fica em `~/.config/memoria/sync.log`. Conflito no pull: o script aborta o rebase e não envia nada; resolva com a pessoa.

No macOS, não use launchd para rodar o sync dentro de `~/Documents`: o sistema bloqueia processo em segundo plano nessa pasta. Os hooks rodam no processo do agente e não têm esse problema.

## Cuidar do cofre

Quando a pessoa pedir manutenção:
- **Índices:** cada nota de categoria tem uma linha no `_índice.md` dela, e só uma. Corrija linhas duplicadas e notas órfãs.
- **Duplicadas:** notas que dizem a mesma coisa viram uma só. A outra vira link e o histórico das duas é preservado.
- **Índice mestre curto:** abaixo de 8 KB. O que aconteceu e quando vai para `_meta/último-registro.md`; o índice mestre guarda só a posição atual.
- **Auditoria:** procure segredos, senhas, tokens e dados pessoais de terceiros. Encontrou? Mostre e proponha remover. Nunca apague nota sem a pessoa confirmar.

## O protocolo

O texto que vai para as instruções globais está em `protocolo.md`. Resumo: ler os índices antes (no máximo 8 notas), parar e perguntar quando o pedido contradiz a memória, registrar depois de cada entrega (rejeições sempre, com motivo), atualizar em vez de duplicar e fechar a resposta com a linha `Memória: +criadas · ~atualizadas`.
