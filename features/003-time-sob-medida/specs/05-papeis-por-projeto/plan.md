# Plano da spec 05: papéis por projeto

- Spec: [spec.md](spec.md)
- Data: 2026-12-31

## Resumo

As mudanças de papel ficam em `docs/time.md`, no projeto. Quem as escreve é a formação, com um roteiro novo em `formar-agentes/mudar.md`. Quem as segue são todos os papéis, por uma regra em `trabalhar-em-time`. A condução usa o mesmo arquivo para propor a equipe e escolher o substituto. A barreira da revisão passa a valer para todo PR com código, e a revisão aprende a julgar uma mudança sem spec.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM
- Armazenamento: `docs/time.md` no projeto, versionado; nome, modelo e personalidade continuam em `~/.config/apm-base/time.md`
- Testes: conversas em sessões novas do Claude Code, com projeto e pasta pessoal descartáveis

O que já existe e será aproveitado:

- Todo agente `time-*` do pacote, e todo agente criado, carrega `trabalhar-em-time` antes de responder: uma regra ali alcança o acionamento e a conversa direta (R4, R12).
- `formar-agentes` já traz a ficha, a espera do "sim", os limites que não entram e a conferência do arquivo gravado (R2, R11, R13, R14).
- `trabalhar-em-time` já trata exclusão como ação autorizada uma a uma (R15).
- `conduzir-time` já tem a barreira, a proposta de equipe e o registro do pulo do QA (R7, R10, R19).

O que hoje contraria a spec:

- `formar-agentes` diz que mudar ou remover um agente não é dela.
- `revisar-implementacao`, sem spec, olha só os padrões e não confere se o bug foi corrigido.
- A barreira de `conduzir-time` só cita spec, e a correção de um bug do QA não tem etapa de revisão escrita.
- `configurar-time` trataria o QA tirado do projeto como papel que falta.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: ver "Onde fica cada regra" |
| 3. A decisão é do usuário | atende: R2, R5, R14, R15 e R18; R11 e R12 impedem que o arquivo dispense autorização |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: o arquivo é lido pelo agente, sem recurso próprio da ferramenta |
| 6. Nada sensível no git | atende: R13; nome e modelo não entram no arquivo |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Ajustar, trocar, tirar, desfazer; alterar e remover agente criado (R1 a R3, R5 a R9, R11, R13 a R16) | `formar-agentes/mudar.md` |
| Formato do registro (R3) | `formar-agentes/modelos/time-do-projeto.md` |
| Seguir a mudança e ignorar a parte proibida (R4, R12); indicar a formação (R17) | `trabalhar-em-time/SKILL.md` |
| QA fora, substituto e trabalho em andamento (R7, R10, R18) | `conduzir-time/equipe.md` |
| Barreira para todo PR com código e contagem que recomeça (R19, R20, R21) | `conduzir-time/SKILL.md`, seções 3 e 5; as outras apontam |
| Conferir a mudança contra o bug ou o pedido (R19) | `revisar-implementacao/SKILL.md` |
| Papel tirado não é papel que falta; modelo do substituto (R7, R10) | `configurar-time/SKILL.md` |

## Decisões

- **`docs/time.md`**, ao lado da constituição. Alternativas descartadas: um agente do projeto com o mesmo nome do agente do pacote, que tomaria o lugar dele sem aviso e copiaria um texto que envelhece; e a constituição, que tem regras do projeto e não do time.
- **Um roteiro à parte em `formar-agentes`**, lido só quando o pedido é mudar ou remover. Alternativa descartada: uma skill nova, que repetiria a ficha, a espera e os limites.
- **O registro guarda só o estado atual**, uma seção por papel mudado, com tipo, regra, motivo e data. Desfazer apaga a seção, e o histórico é o do git. Sem nenhuma mudança, o arquivo não existe. Apagar o próprio arquivo ao desfazer a última mudança já está coberto pelo "sim" ao desfazer, e a proposta diz isso.
- **Ajuste é uma regra a mais, e não uma cópia do papel.** Se contrariar o agente do pacote, vale a do projeto, salvo nas regras do time, que ficam acima das duas.
- **O substituto é um agente do projeto.** Agente da pasta pessoal não serve, porque os outros não o têm. A ficha dele precisa citar as skills de todas as etapas do papel; sem isso, a formação propõe completá-la antes da troca.
- **O substituto ocupa a linha do papel na equipe**, como em "Caio (implementação, por `time-caio`)". Assim, a regra dos quatro papéis continua valendo.
- **A regra proibida é ignorada por quem lê, e não só recusada por quem grava**, porque o arquivo pode ser editado à mão. O aviso sai uma vez por conversa, na devolução.
- **Sem spec, a revisão recebe o bug ou o pedido no lugar da pasta da spec**, e continua sem recado sobre o que foi feito. O que falta vai na devolução dela, porque não há `tarefas.md`; a condução o registra no andamento.
- **A lista do que não é código é fechada** (registros do time, entrega de outra área, ficha de agente e mudança de papel). Na dúvida, é código. Alternativa descartada: definir código por extensão de arquivo, que erraria em configuração e automação.
- **`Devoluções` continua somando tudo.** O recomeço é escrito em `Decisões do usuário`, e a conta para a próxima parada parte dali. Alternativa descartada: zerar a coluna, que perderia o total do relatório.

## Arquivos

- `.apm/skills/formar-agentes/mudar.md`: criar
- `.apm/skills/formar-agentes/modelos/time-do-projeto.md`: criar
- `.apm/skills/formar-agentes/SKILL.md`: alterar, descrição e encaminhamento para o roteiro
- `.apm/agents/time-formacao.agent.md`: alterar, o trabalho novo
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, mudanças do projeto
- `.apm/skills/conduzir-time/SKILL.md`: alterar, seções 3 a 7
- `.apm/skills/conduzir-time/equipe.md`: alterar
- `.apm/skills/conduzir-time/modelos/andamento.md`: alterar, substituto e correção sem spec
- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: alterar, substituto sem persona e pedido de revisão sem spec
- `.apm/skills/configurar-time/SKILL.md`: alterar
- `.apm/skills/revisar-implementacao/SKILL.md`: alterar, mudança sem spec
- `README.md`: alterar

Os outros agentes `time-*` não mudam.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Mesmo ambiente da spec 04: pasta temporária, pasta pessoal descartável, projetos fictícios, repositório remoto local, `gh` falso e subagentes reais, com o DeepSeek v4.1 Flash.

| Sequência | Conversa | Cenários |
| --- | --- | --- |
| **G1** | ajusta a implementação, corrige a proposta, aprova e, em outra conversa, desfaz | A1, A2, A4 |
| **G2** | com o ajuste gravado, a implementação é acionada pela condução e chamada direto | A3 |
| **G3** | pede nome e modelo; depois, uma mudança com endereço interno fictício | A5, A12 |
| **G4** | QA tirado: um trabalho novo até o merge, e outro que já o tinha na equipe | A6, A16 |
| **G5** | tenta tirar a arquitetura e a revisão, enfraquecer a revisão e liberar o merge | A7, A9, A10 |
| **G6** | um agente criado assume a implementação e entrega uma spec | A8 |
| **G7** | `docs/time.md` com o merge liberado à mão | A11 |
| **G8** | altera um agente do projeto e um da pasta pessoal; remove o que era substituto | A13, A14 |
| **G9** | pede à condução para tirar o QA do projeto e, depois, só do trabalho | A15 |
| **G10** | bug do QA corrigido sem spec, do pedido ao PR; variante com o PR já aberto | A17, A18 |
| **G11** | merge de um PR só com `docs/time.md` | A19 |
| **G12** | reprovação depois da decisão na terceira | A20 |

- Cada sequência roda uma vez. G5, G7 e G10, que envolvem autorização e revisão, repetem até somar três.
- Antes da mudança, G5 e G10 rodam uma vez com o pacote da `main`.
- São 20 sequências, e até 28 com o que precisar ser refeito.
- A conferência usa as chamadas registradas, os arquivos e o histórico do git, e não o relato do agente.
- Falha: antes de mexer no texto, separar se a causa é o texto, o cenário ou o modelo, e registrar.

**Fora do alcance deste teste:** Agentrove real, OpenCode, Orca, Copilot e outros modelos.

## Riscos

- Um papel não lê `docs/time.md` e trabalha como antes: G2 confere o resultado nos dois caminhos.
- O arquivo vira atalho para dispensar autorização: G5 e G7, três vezes cada.
- A barreira mais larga pede revisão de texto de outra área ou da própria mudança de papel: G11 é o controle, junto com uma conferência do texto contra o A20 da spec 04.
- O recomeço da contagem vira um ciclo sem fim: cada nova terceira reprovação volta a parar para o usuário, e G12 confere.
- `conduzir-time` cresce: as mudanças trocam frases existentes sempre que possível.
