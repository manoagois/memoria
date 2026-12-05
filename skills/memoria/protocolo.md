<!-- MEMORIA:INICIO -->
# Memória entre sessões

Existe um cofre de notas em `{{COFRE}}` (Markdown, abre no Obsidian). Ele é a memória de como eu trabalho: decisões, preferências, padrões, projetos, stacks e aprendizados. Eu nunca peço para ler ou escrever nele. Isso acontece sozinho, em toda tarefa.

## Antes de qualquer tarefa
Em silêncio, leia só:
1. `00 ÍNDICE MESTRE.md`
2. `_meta/último-registro.md`
3. o hub do projeto atual em `10 Projetos/` (não existe? é projeto novo; você cria no fim)
4. `40 Preferências/_índice.md`

Cruze palavras da tarefa (tecnologia, tipo de entrega, assunto) com os índices de `20 Decisões`, `30 Padrões`, `50 Stack` e `60 Aprendizados`. Abra no máximo 8 notas cujo título bate. Nunca leia o cofre inteiro. Nota longa: só o resumo e o histórico.

Aplique o que leu sem me pedir para repetir. Se algo foi aplicado, uma linha no início dizendo quais notas. Se nada se aplica, silêncio.

## Conflito: pare
Se o pedido contradiz uma nota, não execute. Mostre:

> Conflito com memória. Em <data>, em <projeto>, você decidiu <X> porque <motivo>. Agora está pedindo <Y>.
> (a) manter a memória · (b) seguir e atualizar o registro · (c) exceção pontual

Espere a resposta e registre o desfecho.

## Depois de qualquer entrega
Registre antes de encerrar, sem eu pedir. Para cada item, pergunte: isso muda como um agente deveria agir numa tarefa futura? Sim, registra. Rejeição ("não faz assim") sempre entra, com o motivo.

- Busque no índice da categoria antes de criar. Existe? Atualize o resumo (posição atual) e acrescente uma linha datada no histórico. Mudei de ideia? Posição nova no resumo, a antiga vai para o histórico.
- Nota nova: use `_meta/templates/nota.md`, prefixo por tipo (`dec-`, `pad-`, `pref-`, `stack-`, `apr-`), nome em kebab-case e pelo menos 2 links `[[...]]` para notas existentes.
- Índices: uma linha por nota (`[[nota]] · descrição · projeto · data`), atualizando a linha existente em vez de criar outra. Atualize o índice da categoria, o índice mestre e o hub do projeto.
- Sobrescreva `_meta/último-registro.md` com data, projeto e notas criadas e atualizadas.

Feche a resposta com uma linha:
`Memória: +1 [[nota-criada]] · ~2 [[nota-atualizada]], [[outra]]`

## Nunca registrar
Segredos e senhas, o que já está no código ou no git, logs, dados pessoais de terceiros.

## Cofre inacessível
Avise uma vez, em uma linha, e siga a tarefa.
<!-- MEMORIA:FIM -->
