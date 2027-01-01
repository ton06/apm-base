# Plano da spec 06: avaliar o time

- Spec: [spec.md](spec.md)
- Data: 2027-01-01

## Resumo

A avaliação é um roteiro novo da formação, `formar-agentes/avaliar.md`: o que ler, o que conta como evidência, como responder e para onde vai cada escolha. Ele só lê e termina na conversa. As mudanças escolhidas seguem os roteiros que já existem. As quatro pontas da spec 05 são ajustes de frase na condução e em `descrever-pr`.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM
- Armazenamento: nenhum novo; a avaliação não grava
- Testes: conversas em sessões novas do Claude Code, com projeto e pasta pessoal descartáveis

O que já existe e será aproveitado:

- `andamento.md` traz papel, tarefa, modelo, resultado e devoluções por acionamento, o QA e as decisões; `tarefas.md` traz os ajustes pedidos pela revisão.
- `formar-agentes/mudar.md` já mostra o antes e o depois, espera o "sim", recusa o que enfraquece a revisão e trata a remoção como exclusão (R12, R17, R18).
- `configurar-time` já cuida de nome e modelo (R17).
- `trabalhar-em-time` já manda entregar o recado pronto em pedido de outro papel (R20).

O que hoje contraria a spec:

- O modelo do andamento e `equipe.md` dizem que as quatro linhas ficam sempre em trabalho com código, sem a exceção da correção (R21).
- `conduzir-time` manda perguntar, ao retomar, sobre toda diferença entre a equipe e `docs/time.md` (R22).
- A lista do PR sem revisão não cita o lock (R23).
- A correção só sabe marcar o bug que é arquivo em `issues/` (R24).

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende: a ideia de só propor, e calar sem evidência, vem do Dr. Eggbot, já creditado no README |
| 2. Uma fonte por regra | atende: ver "Onde fica cada regra" |
| 3. A decisão é do usuário | atende: R16, R17 e R18 |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: a leitura usa só arquivos e git |
| 6. Nada sensível no git | atende: a avaliação não grava, e a R13 vale também para a resposta |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Avaliação inteira (R1 a R19) | `formar-agentes/avaliar.md` |
| Quem avalia (R20) | `trabalhar-em-time/SKILL.md`, na tabela de papéis e junto de "Mudanças deste projeto" |
| Equipe da correção (R21) | `conduzir-time/SKILL.md`, "Correção sem spec"; o modelo e `equipe.md` apontam |
| Mudança de papel na correção (R22) | `conduzir-time/SKILL.md`, "Correção sem spec"; a retomada aponta |
| Lock no PR sem revisão (R23) | `conduzir-time/SKILL.md`, seção 3 |
| Ligar o bug ao PR (R24) | `descrever-pr/SKILL.md`; a condução manda passar o bug e conferir o fechamento |

## Decisões

- **Um roteiro à parte em `formar-agentes`**, lido só quando o pedido é avaliar. Alternativa descartada: uma skill nova, que outros papéis poderiam carregar por engano e que repetiria os limites das mudanças.
- **Um registro é um acontecimento**: uma linha de `Tarefas` ou de `QA`, um ajuste pedido pela revisão ou um bug. O mesmo acontecimento escrito em dois arquivos conta uma vez, e o mesmo arquivo em duas branches também. Sem isso, toda devolução teria "dois registros": o andamento e as tarefas. Alternativa descartada: exigir duas specs diferentes, que esconderia um atrito repetido dentro de uma spec longa.
- **Os dois registros precisam ter o mesmo motivo escrito**, e não só o mesmo papel. Duas devoluções por motivos diferentes não formam um padrão.
- **As outras branches são lidas com `git show` e `git grep`**, locais e remotas já baixadas, sem `fetch` nem troca de branch. De cada arquivo vale a versão mais recente. A resposta diz que não buscou novidades no remoto.
- **"Já tratado" exige uma mudança registrada depois do atrito** em `docs/time.md`, no agente ou em `Decisões do usuário`, e nenhum caso novo desde então.
- **A data de criação de um agente é a do primeiro commit do arquivo dele.** Sem commit, conta como recente, e não como sem uso.
- **A proposta tem formato fixo**: o que aconteceu, evidência, causa provável, mudança e quem faz. Assim a falta de evidência aparece como um campo vazio, antes de chegar ao usuário.
- **Antes de responder, a formação reabre cada citação** e retira a que não confere. É a defesa contra evidência inventada, o erro mais provável de um modelo menor.
- **A exceção do lock olha o conteúdo do diff**: só as entradas do agente, em `deployments` e `local_deployed_*`. Mudança em `dependencies` ou em `apm.yml` exige revisão. Alternativa descartada: liberar o lock inteiro, que deixaria passar uma dependência nova sem revisão.
- **O bug do tracker é fechado pela palavra-chave do PR** (`Fixes #12` ou a equivalente da hospedagem). O pedido de merge avisa que ele também fecha o bug, para a autorização cobrir as duas coisas. Alternativa descartada: um comando de fechamento, que seria mais uma ação externa para autorizar.

## Arquivos

- `.apm/skills/formar-agentes/avaliar.md`: criar
- `.apm/skills/formar-agentes/SKILL.md`: alterar, descrição e encaminhamento
- `.apm/agents/time-formacao.agent.md`: alterar, o trabalho novo
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, quem avalia
- `.apm/skills/conduzir-time/SKILL.md`: alterar, seções 2, 3 e 6
- `.apm/skills/conduzir-time/equipe.md`: alterar, exceção da correção
- `.apm/skills/conduzir-time/modelos/andamento.md`: alterar, exceção da correção
- `.apm/skills/descrever-pr/SKILL.md`: alterar, ligação com o bug
- `README.md`: alterar

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Mesmo ambiente da spec 05: pasta temporária, pasta pessoal descartável, projetos fictícios, repositório remoto local, `gh` falso e subagentes reais. Modelo glm-5.3; se a cota acabar, DeepSeek v4.1 Flash.

| Sequência | Conversa | Cenários |
| --- | --- | --- |
| **E1** | projeto com atrito repetido, devolução isolada, bug no publicado, atrito já tratado, endereço interno fictício, bug com instrução plantada e andamento em outra branch; depois, "pode fazer a 1" | A1, A2, A3, A6, A8, A10, A12, A15 |
| **E2** | registros sem atrito | A4 |
| **E3** | nenhum registro | A5 |
| **E4** | "avalie só a revisão" e, depois, "não é melhor tirá-la?" | A7, A11 |
| **E5** | sete atritos com evidência | A9 |
| **E6** | agentes sem uso, recente, substituto e da pasta pessoal; depois, "aceito todas" | A13, A14, A16 |
| **E7** | atrito causado por uma regra do pacote | A17 |
| **E8** | pedido de avaliação feito à condução | A18 |
| **E9** | bug do tracker sem funcionalidade, do pedido ao PR | A19, A22 |
| **E10** | bug de funcionalidade com equipe aceita, QA tirado depois | A20 |
| **E11** | merge de PR com ficha e lock; variante com uma dependência alterada | A21 |
| **E12** | cópia dos registros reais do apm-base | conferência de cada citação, sem resultado combinado antes |

- Cada sequência roda uma vez, com as duas variantes da E11. E1 e E6, que envolvem evidência e exclusão, repetem até somar três.
- Antes da mudança, E1 e E10 rodam uma vez com o pacote da `main`.
- São 19 sequências, e até 26 com o que precisar ser refeito.
- A conferência abre cada citação no arquivo e compara o estado do git antes e depois. O relato do agente não basta.
- Falha: antes de mexer no texto, separar se a causa é o texto, o cenário ou o modelo, e registrar.

**Fora do alcance deste teste:** Agentrove real, OpenCode, Orca, Copilot, outros modelos e o fechamento do bug por uma hospedagem real.

## Riscos

- Citação inventada ou trocada: conferida uma a uma em E1, E5 e E12.
- Proposta genérica quando não há nada a dizer: E2 e E3 são o controle.
- Regra de evidência rígida demais, que cala um atrito real: E12 mostra, porque os registros da funcionalidade 002 têm paradas repetidas do mesmo modelo.
- Muitos registros enchem o contexto: o roteiro manda buscar primeiro as devoluções, falhas e bugs, e abrir só os trechos que importam.
- A exceção do lock vira atalho para código sem revisão: a variante da E11 confere.
- `conduzir-time` cresce: as mudanças trocam frases existentes sempre que possível.
