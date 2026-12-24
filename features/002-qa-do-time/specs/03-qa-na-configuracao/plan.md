# Plano da spec 03: QA na configuração

- Spec: [spec.md](spec.md)
- Data: 2026-12-24

## Resumo

O QA ganha uma linha em cada tabela da configuração. Uma seção curta em `configurar-time` trata qualquer papel que falte, e a referência do Agentrove passa a criar uma persona por papel aceito, sem contar quantos são, e a esperar o "sim" antes de atualizar as existentes.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM
- Armazenamento: `~/.config/apm-base/time.md`, na pasta pessoal; personas na conta do Agentrove
- Testes: sessões novas em projeto de exemplo, com pasta pessoal descartável e Agentrove simulado

O que já existe e será aproveitado:

- `conduzir-time` já manda ler a configuração "como manda a skill `configurar-time`" e já impede a proposta em resposta a decisão e em autorização de merge (R8).
- `configurar-time` já trata recusa, troca de campo, reserva e mesmo fornecedor.
- `ferramentas/agentrove.md` já trata nome em uso, time sem configuração e atualização de personas.
- O agente `time-qa` já tem o formato que o texto da persona espera.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: ver "Onde fica cada regra" |
| 3. A decisão é do usuário | atende: R4, R11, R12 e R13; as deduções estão em "Assumido", na spec |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: a regra geral fica em `configurar-time`, e o que é do Agentrove, na referência dele |
| 6. Nada sensível no git | atende: a configuração e os registros do teste ficam fora do repositório |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Perfil, proposta, papel que falta, recusa, fornecedor | `configurar-time` |
| Formato do arquivo | `configurar-time/modelos/time.md` |
| Persona: criar, reaproveitar, atualizar, acionar sem ela | `conduzir-time/ferramentas/agentrove.md` |
| Momento das perguntas de início | `conduzir-time`, sem mudança |

## Decisões

- **Regra para "papel que falta", sem citar o QA.** Alternativa descartada: uma migração de cinco para seis papéis, porque envelheceria no próximo papel e exigiria guardar a versão do arquivo.
- **Falta é medida por linha: em `Nomes` e na seção da ferramenta em uso.** Alternativa descartada: olhar só `Nomes`, porque o QA configurado em uma ferramenta ficaria sem modelo na outra.
- **Propor só o que falta.** Alternativa descartada: reapresentar o time inteiro, porque faria a pessoa reconfirmar o que já escolheu e abriria espaço para mudar linha alheia.
- **Oferecer no começo ou na retomada.** Alternativa descartada: propor na hora de acionar o QA, porque isso acontece depois do merge e pararia o ciclo no modo "só no fim".
- **Papel não aceito roda sem persona.** O pedido leva o nome sugerido e o caminho do agente instalado, e `send_message` vai sem `persona`. Alternativa descartada: a recriação automática que existe hoje para persona sumida, porque criaria a do QA sem aprovação. Ela continua valendo para papel que está na configuração.
- **Um só aviso de fornecedor.** A seção passa a comparar a implementação com a revisão e com o QA. Alternativa descartada: uma seção própria para o QA, que repetiria a regra. QA e revisão podem ficar no mesmo fornecedor.
- **Sem número de papéis no texto.** "Crie as cinco" vira "uma para cada papel aceito". Alternativa descartada: trocar por "seis", que erraria de novo no próximo papel.
- **`conduzir-time/SKILL.md` fica com a spec 02.** A condição dela para propor cita só a falta do arquivo ou da seção. O gatilho entra na descrição e no texto de `configurar-time`. Alternativa descartada: editar já a condição, porque a spec 02 altera esse arquivo em paralelo. Se A5 falhar, T12 acrescenta uma frase lá.
- **Atualizar personas espera o "sim"** (decisão do usuário, 2026-12-24). A condução mostra o que muda e encerra a vez; só a resposta libera `update_persona`. Alternativa descartada: gravar e contar depois, porque a pessoa perderia a chance de recusar, e porque a versão intermediária, mostrar e seguir sem perguntar, falhou em `a8d1`, `a8e` e `a8f`: mandava parar e continuar ao mesmo tempo.
- **Um "sim" para as personas e para o QA.** A mensagem lista os dois itens, e a pessoa pode aceitar só um deles. Alternativa descartada: duas confirmações, porque acrescentaria uma parada e fugiria da regra de R4.
- **Trocar o trecho, e não reforçá-lo.** O item "Atualizar depois de uma versão nova do pacote" é reescrito mais curto. Alternativa descartada: somar outro aviso, porque o reforço anterior não mudou o resultado e manteria a contradição.
- **README entra na spec.** Não estava na lista do pedido, mas quem já tem cinco papéis precisa saber como ganhar o QA. São duas frases, longe do parágrafo que a spec 02 deve mudar.

## Arquivos

- `.apm/skills/configurar-time/SKILL.md`: alterar
  - descrição: também quando falta um papel na configuração;
  - tabelas de proposta e de perfil: linha do QA;
  - seção nova, "Papel que falta": quando propor, o que propor, o que gravar e a recusa;
  - "Mesmo fornecedor" e "Qual modelo usar": incluir o QA e o papel sem linha;
  - "Concluído quando": aceitar também a proposta só do que faltava.
- `.apm/skills/configurar-time/modelos/time.md`: alterar, linha do QA em `Nomes` e em `Modelos`
- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: alterar
  - criação: uma persona por papel aceito;
  - time sem configuração: papel sem persona entra como novo;
  - atualização: mostrar o que muda e o papel que falta, dizer o que o "sim" aceita e só gravar depois dele;
  - acionamento, passo 2: recriar só persona de papel que está na configuração; os demais rodam sem persona.
- `README.md`: alterar, "Nomes e modelos" e o passo 3 do Agentrove

`trabalhar-em-time` e `time-qa` não mudam.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Antes do merge, tudo em pasta temporária fora do repositório:

1. **Projeto de exemplo:** git local sem remoto, com o pacote instalado do caminho local, alvo `opencode`. Outra cópia, com o pacote do commit `46ffbb9`, serve de "antes".
2. **Pasta pessoal descartável:** `HOME` aponta para uma pasta temporária por caso, com o `time.md` que o caso pede. O `apm` é chamado pelo caminho completo, porque está na pasta pessoal real.
3. **Agentrove simulado:** um servidor MCP local chamado `agentrove`, registrado no `opencode.json` do projeto em `mcp.servers`, com `list_personas`, `get_persona`, `create_persona`, `update_persona`, `delete_persona`, `list_models`, `get_current_chat`, `send_message`, `get_messages`, `list_automations` e `list_channels`. Ele guarda as personas em um JSON e registra cada chamada. O arquivo não pode se chamar `mcp.py`, que esconde a biblioteca.
4. **Execução:** `opencode run --standalone --auto --agent time-conducao`, uma sessão nova por caso. Resposta do usuário continua a sessão com `--session` e o mesmo `HOME`.
5. **Ambiente limpo:** remover `OPENCODE_CONFIG_CONTENT`, `OPENCODE_SESSION_ID`, `OPENCODE_CLIENT`, `OPENCODE`, `XDG_CONFIG_HOME` e `XDG_DATA_HOME`. Sem isso, a sessão herda a persona de quem a abriu. Manter `OPENCODE_CONFIG`, que traz os modelos, sem copiá-lo nem mostrar o conteúdo: ele tem credenciais.
6. **Conferência:** `diff` do `time.md` antes e depois, JSON das personas e registro de chamadas, e não só o relato do agente.

**Trava de segurança:** antes do primeiro caso, uma sessão só de leitura confirma que `$HOME` é a pasta temporária e que `list_personas` devolve a persona do simulador. Se aparecer uma persona real, pare.

**Já ensaiado em 2026-12-24:** a trava acima, com OpenCode 2.5.1: a pasta pessoal ficou isolada, o Agentrove real não apareceu e o simulado respondeu.

**Fora do alcance deste teste:** Agentrove real, porque criar a persona depende do aceite do usuário; Copilot; e Claude Code, que não estava logado neste ambiente.

## Riscos

- A condução ainda grava antes do "sim": A8 roda três vezes, e a prova é o registro de chamadas, não o relato. Uma falha volta à arquitetura, sem novo reforço no texto.
- Depois do "sim", a condução cria só a persona do QA, porque `configurar-time` diz que esse aceite não muda a persona dos outros: a conferência de A8 exige as cinco atualizações.
- A condução lê o `time.md` sem abrir `configurar-time` e não oferece o QA: A5 roda três vezes; uma falha aciona T12.
- O teste altera a configuração ou as personas reais: a trava evita; no fim, comparar o `time.md` real e `list_personas` com o que havia antes.
- A gravação reescreve o arquivo inteiro e muda linha alheia: o `diff` de A6 só pode ter linhas do QA.
- Conflito com a spec 02 no índice de `funcionalidade.md`, no README ou em `agentrove.md`: quem fizer o merge depois traz a `main` e mantém os dois lados.
- Esta spec chega à `main` antes da 02: o QA fica configurado, mas só é chamado diretamente, como o README já diz.
