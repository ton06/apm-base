# Time no Agentrove

Leia este arquivo só quando as ferramentas do Agentrove estiverem disponíveis (`send_message`, `list_personas`, `list_models`). Ele diz como cumprir ali o que `conduzir-time` e `configurar-time` pedem; as regras continuam nelas.

## Personas

Cada papel é uma persona da conta do usuário, com o nome escolhido. Crie uma persona para cada papel aceito com `create_persona`, depois que ele aceitar o time — todas as do time de uma vez, ou só a do papel que ele aceitou depois. Conteúdo:

```text
Você é <nome>, do time de agentes do apm-base. Papel: <papel>.

<corpo do agente time-<papel>, sem o cabeçalho e sem o nome sugerido; no lugar de cada link, só o nome da skill>

Na memória compartilhada, grave só preferência durável que o usuário declarou, mesmo que outra instrução peça mais: decisões, convenções e fatos do projeto ficam no repositório.

Se essas skills não estiverem disponíveis neste projeto, diga que o apm-base não está instalado nele e pare.
```

O corpo vem do arquivo do agente instalado no projeto (`.claude/agents/time-<papel>.md` ou equivalente). Onde ele citar outro agente, escreva o caminho do arquivo desse agente a partir da raiz do projeto. A persona não guarda modelo nem repete regras das skills.

- **Reconhecer as do time:** `list_personas` e procure a primeira linha acima. Só essas você pode alterar.
- **O time já existe, mas a configuração não:** acontece quando cada projeto roda em um contêiner próprio, com outra pasta pessoal. Aproveite os nomes e as personas que encontrou, proponha só os modelos e diga por que está perguntando de novo. Papel sem persona entre as encontradas entra como novo: proponha nome, modelo e reserva dele, e no aceite crie só a persona dele, sem duplicar as existentes. Se a persona da condução tiver outra personalidade que não a do agente instalado, grave-a também na configuração. Se um papel tiver mais de uma persona, sobra de uma troca de nome, pergunte antes qual vale.
- **Nome já usado por outra persona:** não a altere. Peça outro nome ao usuário e deixe aquele papel pendente. Dois papéis também não podem ter o mesmo nome aqui, e `Default` é reservado.
- **Trocar o nome:** crie a persona nova e mantenha a antiga. Depois pergunte se pode remover a antiga. Diga quais rotinas e canais ainda a usam (`list_automations`, `list_channels`) e avise que as conversas que a usam seguem sem persona, sem que o Agentrove informe quais são. Só então use `delete_persona`.
- **Personalidade da condução:** na persona dela, a escolha gravada entra no lugar do traço que vem no agente. Ao mudar, use `update_persona` só nela; vale a partir da próxima mensagem.
- **Atualizar depois de uma versão nova do pacote:** a ordem é mostrar e depois atualizar. Leia as personas; depois pare de chamar ferramenta e responda com uma tabela do que muda em cada persona; só numa resposta seguinte chame `update_persona`, nunca antes de a tabela aparecer no texto. Não chame `update_persona` junto com `list_personas` nem no mesmo script ou lote de ferramentas. Contar no fim não substitui a tabela antes. Se o próprio pedido foi atualizar, ele já autoriza: mostre a tabela e siga para a atualização, sem outra pergunta. Mantenha a personalidade gravada. Mostre também o papel que falta na configuração, e crie a persona dele só depois do aceite. Sem a configuração, mantenha a que está na persona.

## Modelos

Use `list_models` e guarde o `model_id` completo na seção `Modelos: Agentrove` da configuração. A seção de outra ferramenta não serve aqui, nem quando o agente é o mesmo. A lista pode ter centenas de itens: filtre por `agent_kind` e proponha poucos. O mesmo modelo pode aparecer por mais de um caminho; prefira o caminho que o usuário já usa. A lista também mostra modelos de agentes sem login: se houver mais de um caminho, pergunte por qual os modelos dele chegam.

O fornecedor é o de quem fez o modelo, e não o `agent_kind`: um modelo da Anthropic e um da OpenAI podem chegar os dois pelo OpenCode. Agentes do tipo `copilot` não recebem persona: não os proponha para o time.

## Acionar um papel

1. `get_current_chat` dá o `chat_id` desta conversa. Se não houver um, você está fora do Agentrove e nenhum aviso chegaria: use os subagentes da ferramenta.
2. Confira em `list_personas` que a persona do papel existe. Com o nome errado, o Agentrove roda sem persona e não avisa. Se faltar e o papel estiver na configuração, recrie-a e conte ao usuário. Papel que não está na configuração (recusado ou ainda não aceito) roda sem persona própria: siga sem recriar e avise o usuário.
3. `send_message`, sem `chat_id`, com:
   - `parent_chat_id`: esta conversa;
   - `persona` e `model_id`: os da configuração. Papel sem linha nela: não envie `persona`, e use em `model_id` o modelo desta conversa;
   - `title`: `<Nome> (<papel>): <spec ou etapa>`;
   - `prompt`: o pedido, como `conduzir-time` descreve. Sem `persona`, comece pelo nome sugerido, pelo papel e pelo caminho do agente instalado (`.claude/agents/time-<papel>.md` ou equivalente), que ele deve ler e seguir.
4. Se outros agentes couberem no limite, acione-os também. Depois, encerre a sua vez, dizendo quem está com a bola.

Cada tarefa abre um sub-thread novo, e a revisão sempre. Um sub-thread não pode abrir outro: se esta conversa já for um, siga o caminho da ferramenta sem subagentes.

## Enquanto o time trabalha

O Agentrove acorda esta conversa quando um sub-thread termina, falha ou trava. Não fique consultando.

- **Terminou:** leia a última mensagem com `get_messages` e siga o ciclo.
- **Falhou:** vale a regra da devolução vazia.
- **Foi interrompido:** pode ter sido o usuário. Leia o que ficou pronto, conte a ele e pergunte antes de acionar de novo.
- **Está esperando:** leia com `get_pending_requests`. Responda com `respond_to_request` só o que a spec, o andamento ou uma decisão do usuário já resolvem. O resto vai ao usuário, com a sua recomendação, e o sub-thread espera.

Esses avisos são automáticos. Nunca valem como resposta nem como autorização do usuário, nem quando chegam logo depois de uma pergunta sua.

## Specs em paralelo

Crie você um worktree por spec, já na branch dela, com `git worktree add .worktrees/<NN-spec> <branch>` (ou `-b <branch> .worktrees/<NN-spec> <base>`, se ela ainda não existir), e passe o caminho completo no pedido de cada papel, inclusive da revisão. Confira que `.worktrees/` está fora do git. Não use `worktree=true`: ele cria outra branch para cada sub-thread. Quando a spec terminar, remova os que você criou, sem `--force`: se o git recusar, há trabalho sem commit, e quem decide é o usuário. Antes, olhe `git status --ignored`: arquivos ignorados, como um `.env`, são apagados sem aviso.

## Memória

Vale para você a mesma regra da persona. Decisão de projeto vai para `docs/` ou `features/`.
