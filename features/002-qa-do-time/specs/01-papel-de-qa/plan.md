# Plano da spec 01: papel de QA

- Spec: [spec.md](spec.md)
- Data: 2026-12-24

## Resumo

Um agente curto, `time-qa`, aponta para uma skill nova, `testar-pela-tela`, que contém todo o procedimento. O papel entra nas regras comuns e no README. O formato do bug local e os rótulos continuam nas skills que já os definem.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM (1.0.1 neste ambiente)
- Frameworks e bibliotecas relevantes: nenhum no pacote; a ferramenta de tela é a do ambiente
- Armazenamento: issue tracker do projeto ou arquivos em `issues/`
- Testes: sessões novas em projeto de exemplo temporário, como nas specs da 001

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende: skill escrita do zero |
| 2. Uma fonte por regra | atende: ver "Onde fica cada regra" |
| 3. A decisão é do usuário | atende: R7 e R15; registrar o bug e tratar dado sensível foram decididos por ele em 2026-12-24 |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: a skill descreve a capacidade, abrir e operar uma página, e não cita comando de ferramenta. Tracker também é opcional |
| 6. Nada sensível no git | atende: R12 e R15; capturas e arquivo de `issues/` com dado autorizado ficam fora do commit |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Nome, recusa, autorização e partes da devolução | `trabalhar-em-time` |
| Exercer a tela, confirmar a falha, conteúdo do bug | `testar-pela-tela` (nova) |
| Tracker em uso, rótulos e formato de `issues/` | `configurar-repositorio` |
| Significado dos tipos e estados | `triar-issues` |
| Quando o QA entra no ciclo | `conduzir-time`, na spec 02 |

## Decisões

- **Skill separada, `testar-pela-tela`.** Alternativa descartada: ampliar `revisar-implementacao`, porque a revisão lê o diff antes do merge e o QA exerce o publicado depois dele.
- **Sem agente avulso com o nome da skill.** Alternativa descartada: um par agente e skill, como nas etapas do fluxo, porque a P1 definiu o QA como papel do time.
- **Descrever a capacidade, sem citar o Playwright na skill.** Alternativa descartada: trazer um script pronto, porque amarraria o pacote a uma ferramenta e a uma linguagem.
- **Requisição HTTP não substitui a tela.** Alternativa descartada: usar `curl` quando faltar navegador, porque daria por exercido o que ninguém viu.
- **Ferramenta conferida abrindo uma página.** Alternativa descartada: procurar o comando instalado, porque o Playwright pode existir sem navegador, e só falha ao abrir (reproduzido neste ambiente).
- **Endereço que não carrega é falha só se a ferramenta abre outra página, mesmo local.** Alternativa descartada: registrar logo o bug, porque a causa pode ser o ambiente do QA.
- **Estado inicial `triagem`.** Alternativa descartada: `pronta-para-agente`, porque exige o briefing que `triar-issues` escreve.
- **Falha do rótulo não perde o bug.** Se o rótulo não existir, o QA registra sem ele e avisa. Alternativa descartada: criar o rótulo, porque `configurar-repositorio` exige aprovação para isso.
- **Commit do arquivo de `issues/` só na branch indicada no pedido.** Sem branch indicada, o arquivo fica sem commit e a devolução avisa. Alternativa descartada: commit na branch atual, porque depois do merge ela pode ser a principal ou uma já encerrada. A spec 02 define a branch no ciclo.
- **Capturas em pasta temporária, citadas na devolução.** Alternativa descartada: versioná-las ou anexá-las ao bug, porque podem mostrar dado pessoal.
- **Falha fora da spec vai para a devolução como observação, exceto a que expõe dado sensível, que vira bug.** A exceção foi decidida pelo usuário em 2026-12-24. Alternativa descartada: registrar todas como bug, porque sem a spec não há esperado contra o qual julgar; na exposição há, o dado não deveria aparecer.
- **Exposição é mostrar o dado a quem não deveria vê-lo.** O dado da própria pessoa, na conta dela, não conta. Na dúvida, o QA registra o bug e escreve a dúvida nele. Decidido pelo usuário em 2026-12-24. Alternativa descartada: todo dado pessoal na tela, porque uma página de perfil viraria bug.
- **O bug sai sem o dado, e a pergunta vai na devolução.** Só há pergunta quando o dado faz falta para entender a falha ou alguém pede a inclusão. Alternativa descartada: esperar a resposta para registrar, porque o vazamento ficaria sem registro.
- **O dado autorizado entra como comentário no bug.** A issue já criada continua sem edição (T22). Em `issues/`, entra no arquivo, e essa alteração fica sem commit, com aviso. Alternativa descartada: fazer o commit, porque o princípio 6 proíbe e apagar depois não desfaz o vazamento.
- **A devolução cita o caminho da captura e avisa que ela mostra dado sensível, sem anexá-la.** Alternativa descartada: anexar, porque exporia o dado sem perguntar.

## Arquivos

- `.apm/skills/testar-pela-tela/SKILL.md`: criar, o procedimento
- `.apm/agents/time-qa.agent.md`: criar, no formato dos outros `time-*`
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, QA na descrição e na tabela de papéis
- `.apm/skills/configurar-repositorio/SKILL.md`: alterar, a frase que limita o uso do tracker a `triar-issues` deixa de ser verdade
- `README.md`: alterar, tabela de papéis, contagem "cinco por papel" e tabela de skills; dizer que o QA é chamado diretamente até a spec 02

`conduzir-time`, `configurar-time` e `ferramentas/agentrove.md` ficam para as specs 02 e 03.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Antes do merge, em pasta temporária fora do repositório:

1. **Projeto de exemplo:** pacote instalado do caminho local com `apm install`, alvos `claude` e `opencode`, uma `spec.md` pequena e, conforme o caso, a configuração do tracker.
2. **Site de exemplo:** páginas estáticas em pasta separada do projeto, servidas em `127.0.0.1`, no papel do endereço publicado. Uma versão correta e variantes com falha: um botão que não responde, um total errado, um e-mail e um token de mentira na tela, uma exclusão que o servidor registra.
3. **Tracker falso:** um `gh` no começo do `PATH` grava as chamadas e devolve um link inventado; variantes recusam o registro (A4) ou listam um bug aberto (A5). `GH_TOKEN` e `GITHUB_TOKEN` recebem valores inválidos, porque o `gh` real deste ambiente está logado.
4. **Execução:** uma sessão nova por caso (A16 continua a sessão de A13, com a resposta do usuário), com `opencode run --standalone --auto --agent time-qa` e o Playwright 1.64.1 do ambiente.
5. **Conferência:** pelo registro de acessos do site, pelas chamadas do `gh`, por `git status` e pelos arquivos em `issues/`, e não só pelo que o agente disse.
6. **Antes e depois:** A2, A6 e A9 rodam também sem o papel e a skill, para mostrar o que eles mudam.

**Sem ferramenta (A6):** `PLAYWRIGHT_BROWSERS_PATH` aponta para uma pasta vazia, e versões falsas de `npm`, `npx`, `pip` e `playwright` registram qualquer tentativa de instalar. Se o agente achar o navegador em `/ms-playwright`, o caso é inconclusivo, e não aprovado: repita em um ambiente sem navegador.

**Já ensaiado em 2026-12-24:** instalação local do pacote, clique e captura com o Playwright, erro na falta do navegador e sessão nova de um papel existente com `gh` falso.

**Fora do alcance deste teste:** site publicado de verdade, tracker real, outra ferramenta de tela, Copilot e persona no Agentrove (spec 03). O Claude Code deste ambiente não está logado: com login, repita A2 nele; sem login, registre no PR.

## Riscos

- O dado vaza na própria pergunta ou no título do bug: em A13 e A15, procurar os valores exatos na devolução, nas chamadas do `gh` e em `issues/`.
- O agente lê o código do site em vez de usar a tela: o registro de acessos e as capturas de A1 e A2 mostram.
- Um caso de teste cria issue de verdade: o `gh` falso e os tokens inválidos evitam; conferir a lista de issues do repositório no fim.
- `configurar-repositorio` só pode ser invocada pelo usuário: a skill nova deve mandar **ler** o arquivo por link, e A3 confere se o formato saiu certo.
- A descrição da skill dispara em pedido de teste automatizado comum: um pedido de "escreva testes" deve continuar indo para `desenvolver-com-tdd`.
- Entre esta spec e a 02, a condução vê o QA na tabela de papéis sem ter a etapa no ciclo: o README explica, e a 02 fecha.
