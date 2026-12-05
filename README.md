<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/memoria-dark.jpg">
    <source media="(prefers-color-scheme: light)" srcset="assets/memoria-light.jpg">
    <img alt="Memória" src="assets/memoria-light.jpg" width="100%">
  </picture>
</p>

# Memória

**O agente que lembra do que você decidiu.**

[![Licença MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-1634C4)](LICENSE)
![Agent Skills](https://img.shields.io/badge/Claude%20Code%20%C2%B7%20Codex%20%C2%B7%20Gemini-133AAA)
![Obsidian](https://img.shields.io/badge/cofre-Obsidian-1634C4)

Todo agente sofre de amnésia. Você explica que não quer travessão no texto, que o projeto usa Supabase e não Firebase, que aquele cliente odeia emoji. Na conversa seguinte, ele esqueceu tudo e você explica de novo.

Esta skill dá ao agente um caderno. Antes de cada tarefa ele lê o que importa. Depois de cada entrega ele anota o que aprendeu. Quando você pede algo que contradiz o que já decidiu, ele para e pergunta qual vale. Você nunca precisa pedir.

O caderno é um cofre de Markdown que abre no Obsidian, então você também lê, edita e navega pelo grafo. Uso esse mesmo cofre no Claude Code, no Codex e num servidor há meses.

## Instalação (30 segundos)

<details open>
<summary><strong>Claude Code</strong> (plugin)</summary>

```text
/plugin marketplace add manoagois/memoria
/plugin install memoria@memoria
```

Depois peça: **"configura a memória"**.

</details>

<details>
<summary><strong>Sem plugin</strong> (Claude Code, Codex ou Gemini)</summary>

```bash
git clone https://github.com/manoagois/memoria.git
./memoria/skills/memoria/scripts/instalar.sh ~/Documents/Memória
```

O script cria o cofre e escreve o protocolo em `~/.claude/CLAUDE.md`, e também em `~/.codex/AGENTS.md` e `~/.gemini/GEMINI.md` se você usa esses agentes. Pode rodar de novo quando quiser: ele atualiza o bloco sem duplicar e sem mexer no resto do arquivo.

</details>

## Como funciona

**Antes de cada tarefa**, o agente lê só o índice mestre, o último registro, o hub do projeto atual e as preferências. Depois abre no máximo 8 notas cujo título combina com a tarefa. Nunca lê o cofre inteiro.

**Quando o pedido contradiz a memória**, ele não executa:

> Conflito com memória. Em 12/10, no projeto Loja, você decidiu usar Stripe porque o Mercado Pago travava o checkout. Agora está pedindo Mercado Pago.
> (a) manter a memória · (b) seguir e atualizar o registro · (c) exceção pontual

**Depois de cada entrega**, registra o que muda como um agente deveria agir no futuro. Rejeição sempre entra, com o motivo, porque "não faz assim" vale mais que "ficou bom". Atualiza a nota que já existe em vez de criar outra e fecha a resposta com uma linha:

```text
Memória: +1 [[dec-stripe-no-checkout]] · ~2 [[Loja]], [[pref-texto-sem-travessao]]
```

## O cofre

```
00 ÍNDICE MESTRE.md       mapa curto, abaixo de 8 KB
_meta/
  último-registro.md      o que aconteceu na última sessão
  templates/nota.md       modelo de nota
10 Projetos/              um hub por projeto
20 Decisões/              escolhemos X em vez de Y, e por quê
30 Padrões/               o que funcionou e o que foi rejeitado
40 Preferências/          valem para tudo, sempre
50 Stack/                 uma nota por tecnologia, com uso por projeto
60 Aprendizados/          lições para o próximo projeto
```

Cada pasta tem um `_índice.md` com uma linha por nota. Memória de um projeto vale nos outros: o padrão que funcionou num app com Supabase é candidato natural no próximo.

## Sincronizar entre máquinas

Peça **"sincroniza a memória com o GitHub"**. O agente transforma o cofre num repositório privado e liga dois hooks do Claude Code: puxa as mudanças quando a sessão começa e envia em segundo plano quando ela termina. Em conflito, o script aborta e não envia nada.

No macOS, launchd não serve para isso: o sistema bloqueia processo em segundo plano dentro de `~/Documents`. Os hooks contornam isso.

## O que nunca entra

Senhas e tokens, o que já está no código ou no git, logs e dados pessoais de outras pessoas.

## Estrutura

```
.claude-plugin/            manifesto do plugin e do marketplace
skills/memoria/
  SKILL.md                 instalar, sincronizar e cuidar do cofre
  protocolo.md             o texto que vai para as instruções globais
  modelo/                  a estrutura vazia do cofre
  scripts/instalar.sh      cria o cofre e instala o protocolo
  scripts/sync.sh          commit, pull --rebase e push
```

## Licença

[MIT](LICENSE)
