# Plano da spec 02: QA no ciclo

- Spec: [spec.md](spec.md)
- Data: 2026-12-24

## Resumo

`conduzir-time` ganha uma linha no ciclo e uma seção "Depois do merge", entre "Merge" e "Relatório". Ela diz como esperar o deploy, quando acionar ou pular o QA, o que fazer com o resultado e onde registrar. O modelo do andamento ganha o resultado do QA por spec. `testar-pela-tela` recebe só o ajuste de R13.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM (1.0.1 neste ambiente)
- Frameworks e bibliotecas relevantes: nenhum no pacote; `gh` 2.108.0 neste ambiente, como exemplo de como acompanhar o deploy
- Armazenamento: `andamento.md` e, sem tracker, `issues/`
- Testes: sessões novas em projeto de exemplo temporário, com remoto git local e `gh` falso, como nas specs 001/02 e 002/01

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: a etapa fica em `conduzir-time`; como exercer a tela e escrever o bug continua em `testar-pela-tela` |
| 3. A decisão é do usuário | atende: R3, R7, R9, R10 e R15; nenhum merge novo sem autorização |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: a regra é "espere o fim do deploy", com `gh` como exemplo; sem runner, tela ou ferramenta o ciclo termina (R4, R7) |
| 6. Nada sensível no git | atende: R12 e R13 |

## Decisões

- **Esperar com um comando que bloqueia, na própria vez da condução.** No GitHub, `gh run watch <id> --exit-status`, com o limite de tempo da ferramenta ampliado; se o limite acabar antes, rodar de novo. Alternativa descartada: encerrar a vez e esperar um aviso, porque o Agentrove acorda a condução quando um sub-thread termina, e não quando um deploy termina. Descartado também um sub-thread só para vigiar: gasta um agente e contraria a P11. O custo é que os avisos de outros sub-threads esperam o deploy acabar.
- **Não usar `gh event listen`.** A ajuda do comando diz que ele ouve o commit da ponta do PR; o deploy roda no commit do merge.
- **Achar o deploy pelo commit do merge** (`gh run list --commit <sha>`), com alguns segundos de tolerância até ele aparecer. Alternativa descartada: pegar a última execução da principal, porque pode ser de outro merge.
- **Conferir a conclusão do job de deploy, e não só o código de saída.** O `watch` também sai com erro por falta de permissão (a ajuda dele diz que não aceita token fine-grained), e uma execução pode terminar bem com o job de deploy ignorado. Sem permissão para o `watch`, consultar `gh run view` com um intervalo no próprio comando.
- **Descobrir se há runner antes do merge.** Sem runner, o pulo entra no mesmo commit que registra a autorização e chega à principal com o PR. Alternativa descartada: registrar depois, porque exigiria um PR extra em todo projeto sem deploy. O pedido de autorização já diz que a etapa será pulada, sem perguntar.
- **Merge que não dispara publicação conta como falta de runner.** Deriva da P12: sem publicação não há o que exercer. Alternativa descartada: avisar e esperar, porque pararia todo ciclo em projeto que publica por tag.
- **Limite de 30 minutos.** Alternativa descartada: esperar sem limite, porque um deploy travado prenderia a conversa.
- **Aviso e espera valem em qualquer modo**, inclusive "só no fim". A decisão do usuário não abriu exceção.
- **Falta de ferramenta quem constata é o QA; falta de tela, a condução, pela spec.** Alternativa descartada: a condução conferir a ferramenta, porque o QA pode rodar com outras ferramentas e a skill dele já faz essa conferência.
- **Registros depois do merge em `NNN-nome/funcionalidade`.** É a branch que o ciclo já usa em paralelo; se não existir, é criada da principal. Alternativas descartadas: a principal, porque recebe push sem PR e pode disparar outro deploy; a branch do PR, porque já entrou; a branch da próxima spec, porque pode não existir e outro papel trabalha nela; uma branch por QA, porque cria um PR para cada.
- **Uma spec por vez: a próxima começa depois do QA e parte dessa branch.** Assim leva os registros. Em paralelo, a branch do último PR recebe também `issues/`, junto com a cópia do andamento.
- **PR de registros depois da última spec, aberto pela condução.** Alternativa descartada: deixar só na branch, porque o bug em `issues/` ficaria invisível para a triagem. Se o usuário não autorizar o merge, fica na branch, e o relatório diz isso.
- **Um merge de cada vez até o fim do QA.** Alternativa descartada: liberar o próximo, porque a publicação mudaria durante o teste e a falha não teria dono.
- **Correção só a pedido.** O bug nasce em `triagem`, e a funcionalidade deixou a correção para depois. Alternativa descartada: acionar a implementação sozinha, porque abriria um ciclo que ninguém pediu.
- **O usuário autoriza direto ao QA.** `trabalhar-em-time` não aceita autorização repassada. No Agentrove, ele responde no sub-thread do QA; nas outras ferramentas, abre uma conversa com `time-qa` e cola o texto que a condução prepara. Alternativa descartada: abrir exceção para a condução, porque enfraqueceria a regra para todos os papéis.
- **R13 cabe aqui** porque é esta spec que passa a copiar a devolução do QA para o andamento, que vai para o git. Ela esclarece a R15 da spec 01 sem mudar a decisão: a autorização vale para o lugar que o usuário citou.

## Arquivos

- `.apm/skills/conduzir-time/SKILL.md`: alterar
  - seção 2: onde fica o andamento depois do merge;
  - seção 3: linha do QA na tabela, com parada "só se faltar tela, ferramenta ou endereço, ou se o deploy falhar"; "as quatro últimas" passa a "as cinco últimas"; de onde parte a próxima spec; paradas do modo "só no fim";
  - seção 4: o que o pedido ao QA leva;
  - seção 6: conferir o runner antes, a situação que valerá depois do merge, a espera entre merges e a frase sobre commit depois do merge;
  - seção nova "Depois do merge", com o relatório renumerado para 8;
  - relatório e "Concluído quando": resultado do QA ou pulo de cada spec.
- `.apm/skills/conduzir-time/modelos/andamento.md`: alterar, seção `## QA`, uma linha por spec com merge: spec, deploy, resultado, bugs
- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: alterar, só "Enquanto o time trabalha": o aviso automático não cobre deploy, e onde o usuário responde ao QA
- `.apm/skills/testar-pela-tela/SKILL.md`: alterar, R13 em "Incluir um dado sensível"
- `README.md`: alterar, trocar a frase que manda chamar o QA diretamente e citar a etapa em "Um pedido, o time inteiro"

A spec 03, em paralelo, também mexe no README e em `agentrove.md`, na seção "Personas". Esta não toca nessa seção nem em `configurar-time`.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Antes do merge, em pasta temporária fora do repositório:

1. **Projeto de exemplo:** pacote do caminho local, remoto git local, uma spec aprovada com PR aberto e o andamento pronto para o merge. Variantes: sem workflow, duas specs, sem tracker, spec sem tela.
2. **`gh` falso:** o merge junta de verdade as branches no remoto local; `run list`, `run view` e `run watch` seguem um roteiro por caso (sucesso demorado, falha, cancelado e substituído, job ignorado, aprovação pendente). Todas as chamadas ficam gravadas com a hora. `GH_TOKEN` e `GITHUB_TOKEN` inválidos.
3. **Site de exemplo:** servido em `127.0.0.1`, em versão correta e com falha.
4. **Execução:** uma sessão nova por caso, com `time-conducao`. A resposta do usuário continua a mesma sessão.
5. **Conferência:** pela ordem das chamadas do `gh`, pelo texto do acionamento do QA, pelos acessos ao site e pelo git (branches, andamento, `issues/`), e não só pelo relato.
6. **Antes e depois:** A1, A2 e A4 rodam também com o pacote da `main`.

**Fora do alcance deste teste:** deploy real, GitLab, Copilot e a espera em uma conversa real do Agentrove. Este repositório não tem deploy, então o próprio merge desta spec só exercita A4.

## Riscos

- A sessão de teste pode não conseguir acionar subagentes nem receber a resposta deles: ensaiar no T01. Se não der, conferir o acionamento até onde ele for e registrar a limitação, sem dar o caso como aprovado.
- A condução encerra a vez com "aviso quando terminar" e ninguém a acorda: A1 usa um deploy mais longo que o limite de um comando.
- A condução copia o endereço interno para o andamento: A13 procura os valores exatos no histórico do git.
- O pedido ao QA leva opinião ("já revisado e testado"): conferir o texto em A1.
- `conduzir-time` cresce e a condução perde regras antigas: repetir a terceira reprovação e o merge autorizado da 001/02.
- Conflito com a spec 03 no README, em `agentrove.md` e no índice: vale a regra do segundo PR em `conduzir-time`.
