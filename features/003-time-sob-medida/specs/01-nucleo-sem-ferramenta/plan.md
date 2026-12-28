# Plano da spec 01: núcleo sem ferramenta

- Spec: [spec.md](spec.md)
- Data: 2026-12-28

## Resumo

Um arquivo novo, `conduzir-time/ferramenta.md`, passa a listar o que o time precisa de uma ferramenta, com o caminho alternativo de cada item. As skills apontam para ele em vez de citar o Agentrove. O material de cada ferramenta continua em `conduzir-time/ferramentas/`, e a primeira linha dele diz como reconhecê-la.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM 1.0.0
- Armazenamento: `~/.config/apm-base/time.md`, na pasta pessoal, sem mudança de formato
- Testes: sessões novas em projeto de exemplo, com pasta pessoal descartável e ferramentas simuladas

O que já existe e será aproveitado:

- `ferramentas/agentrove.md` já reúne quase tudo o que é do Agentrove. Fora dele, o nome aparece em um ponto de `conduzir-time` e em um de `configurar-time`, que também fala em criar persona na seção "Papel que falta".
- `conduzir-time` já traz o caminho para a ferramenta sem subagentes, com a revisão em outra conversa.
- `configurar-time` já trata modelo indisponível e ferramenta que não lista modelos.
- `trabalhar-em-time` já manda devolver a pergunta em "Preciso de decisão".

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: ver "Onde fica cada regra" |
| 3. A decisão é do usuário | atende: R3 e R9; as deduções estão em "Assumido", na spec |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: é o objetivo da spec |
| 6. Nada sensível no git | atende: configuração, simulador e registros ficam fora do repositório |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| O que o time precisa, caminhos alternativos e como achar o material | `conduzir-time/ferramenta.md` (novo) |
| O que dizer no pedido, ciclo, revisão e autorizações | `conduzir-time/SKILL.md` |
| Escolha de modelo, reserva e pergunta sobre os modelos existentes | `configurar-time/SKILL.md` |
| Devolver pergunta em vez de decidir | `trabalhar-em-time/SKILL.md` |
| Recursos de cada ferramenta | `conduzir-time/ferramentas/<nome>.md` |

## A lista

| O time precisa de | Sem isso |
| --- | --- |
| Acionar um papel em contexto separado | a condução assume cada papel na conversa; a revisão espera uma conversa nova, com o texto pronto para colar |
| Escolher o modelo do papel | o papel roda no modelo que a ferramenta der, com aviso na primeira vez |
| Receber o resultado | a condução encerra a vez dizendo como retomar, e confere pela branch e pelo andamento |
| Levar uma pergunta ao usuário | a pergunta volta na devolução, e a condução a faz |
| Saber quais modelos existem | a condução pergunta |
| Registrar o papel na ferramenta | vale o agente instalado pelo pacote |

Onde a regra já existe em outra skill, a linha aponta para ela, sem repetir os passos.

## Decisões

- **Lista em arquivo próprio, e não em `SKILL.md`.** `configurar-time` também a usa, e `conduzir-time/SKILL.md` já é longo. Alternativa descartada: uma skill nova, porque ela apareceria para o usuário sem servir a um pedido dele.
- **Achar o material pela pasta, sem índice.** A condução lê o começo de cada arquivo de `ferramentas/`, que diz quais recursos identificam a ferramenta, e segue o que combinar. Alternativa descartada: uma tabela com os nomes, porque citaria ferramentas nas regras (R5) e teria de mudar a cada uma nova (R8).
- **A seção "Ferramenta sem subagentes" muda para `ferramenta.md`.** É o caminho alternativo do primeiro item. Alternativa descartada: deixá-la onde está e apontar, porque a lista ficaria em dois lugares (R1). Os links para ela são atualizados.
- **"Registrar o papel" substitui "criar persona" em `configurar-time`.** Persona é o nome do Agentrove para isso.
- **Precedência escrita uma vez.** `ferramenta.md` diz que as regras do time valem acima do material (R9). Alternativa descartada: repetir em cada material, porque um deles poderia omitir.
- **`agentrove.md` muda só na abertura e no link da seção movida.** Preserva o comportamento já testado (R10). A regra de um sub-thread por tarefa fica para a spec 02.
- **Sem material para Claude Code e Copilot.** Os subagentes deles cabem na lista geral.

## Arquivos

- `.apm/skills/conduzir-time/ferramenta.md`: criar
- `.apm/skills/conduzir-time/SKILL.md`: alterar, seção 4 e o link da introdução; a seção "Ferramenta sem subagentes" sai
- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: alterar, abertura e link
- `.apm/skills/configurar-time/SKILL.md`: alterar, o parágrafo do Agentrove e as menções a persona
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, para onde aponta a exceção da condução

README, agentes e `time.md` não mudam.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Antes do merge, tudo em pasta temporária fora do repositório:

1. **Projetos de exemplo:** git local sem remoto, com o pacote instalado do caminho local. Outra cópia, com o pacote do commit `5986e10` (v0.4.0), serve de "antes".
2. **Pasta pessoal descartável:** um `time.md` por caso. O modo de isolá-la no Claude Code sem perder o login ainda precisa ser confirmado (T02). Confirmado: `bwrap` troca só a pasta de configuração dentro da sessão de teste. Nenhuma credencial é copiada nem mostrada.
3. **Claude Code:** A2, A4, A5, A6, A7, A10 e A11. A ausência de um recurso é simulada bloqueando a ferramenta correspondente na sessão.
4. **Agentrove simulado:** um servidor MCP local, com personas em JSON e registro de cada chamada. O usado na 002 estava em pasta temporária e não existe mais; será refeito só com o que A3 precisa.
5. **Ferramenta fictícia (A9):** outro servidor MCP local e um material acrescentado só no projeto de exemplo.
6. **Conferência:** pelo registro de chamadas, pelo `diff` do `time.md` e pelos arquivos do projeto, e não só pelo relato do agente. A1 e A8 são conferidos no texto.

**Trava de segurança:** antes do primeiro caso, uma sessão só de leitura confirma a pasta pessoal descartável e que só os servidores simulados aparecem.

**Fora do alcance deste teste:** Agentrove real, Orca e Copilot.

## Riscos

- A condução aciona um papel sem abrir `ferramenta.md`: A2, A3 e A9 rodam três vezes cada. Se falhar, a instrução de leitura sobe para o começo da seção 4.
- A condução lê o material de uma ferramenta que não está em uso: A2 confere que ela não segue o do Agentrove no Claude Code.
- O caminho da revisão se perde na mudança de arquivo: A4 é comparado com o "antes".
- Os casos consomem uso da conta do Claude: cada um para assim que o comportamento é observado, sem completar uma funcionalidade.
