# Equipe do trabalho

Os papéis do pacote são um catálogo: cada trabalho usa só quem precisa, mais os agentes criados pela formação. Você propõe, o usuário aceita.

## Quando propor

- **Trabalho com código:** depois que o usuário aprovou a funcionalidade e antes da divisão em specs. Até ali, só produto trabalha.
- **Trabalho sem código:** logo no começo, junto das perguntas de início. Veja [Trabalho de outra área](#trabalho-de-outra-área).
- **Correção sem spec:** não proponha. Quem participa está em [Correção sem spec](SKILL.md#correção-sem-spec).
- **O andamento já tem `Equipe`:** ela vale; não pergunte de novo. A exceção é uma mudança em `docs/time.md`, tratada [ao retomar](SKILL.md#2-andamento).
- **O andamento é anterior a esta regra** e já há specs divididas: siga com os papéis que ele registra.

Espere a resposta em qualquer modo de parada, inclusive "só no fim".

## Quem está disponível

Além do catálogo de `trabalhar-em-time`, liste os agentes `time-*` criados para o projeto (em `.apm/agents/`, `.claude/agents/`, `.opencode/agents/` ou equivalente) e os da pasta pessoal (`~/.claude/agents/`, `~/.config/opencode/agents/`). Leia a descrição de cada um: ela diz o que ele faz e quando usá-lo. Inclua quem serve, sem esperar que o usuário lembre dele.

Leia também `docs/time.md`, com as mudanças de papel deste projeto:

- **Papel trocado:** proponha e acione o substituto no lugar dele, na linha do papel: "Davi (implementação, por `time-dev`)". Valem as regras do papel, inclusive as de subconversa. O substituto não existe mais? Use o papel do pacote e avise.
- **QA fora:** ponha-o em `De fora`, "por decisão do projeto", e registre o pulo na seção `QA` com esse motivo, sem perguntar.
- **Condução, revisão ou outro dos quatro papéis marcado como fora:** não vale. Mantenha-o e avise.

## A proposta

Uma mensagem, que um "sim" aceita:

```markdown
Proponho esta equipe para <trabalho>:

| Quem | Por quê | Quando atua | Modelo |
| --- | --- | --- | --- |
| <nome> (<papel ou agente>) | <o que este trabalho pede dele> | <momento> | <modelo> |

**De fora:** <quem do catálogo não entra, e por quê>
**Falta:** <só se um especialista não existe: o que ele faria. Para criá-lo, abra uma conversa nova com `time-formacao` e cole:>

> <recado pronto: o trabalho, o que ele nunca faz, quando seria usado e onde entrega>

Responda "sim" ou diga o que muda.
```

- **Modelo:** o da configuração, como em "Qual modelo usar" de `configurar-time`. Para um agente criado que ainda não tem um, proponha pelo perfil do trabalho dele.
- **Agente da pasta pessoal:** avise que quem mais trabalha no projeto não o tem.
- **Mudança na resposta** ("sim, mas sem o QA"): aplique e siga, sem pedir outra confirmação. Vale só para este trabalho. O usuário quer que valha sempre no projeto? Entregue o recado pronto para a formação.

Em trabalho com código, fora a correção sem spec, liste sempre os [quatro papéis que ficam](SKILL.md#3-ciclo), mesmo quem já fez a parte dele: uma dúvida ou uma mudança de escopo volta para ele. Se o usuário pedir para tirar um, siga o que está lá e aplique o resto da resposta. Anotar no andamento não é explicar: o usuário não lê o arquivo. O QA pode sair: registre o pulo na seção `QA`, com "fora da equipe" como motivo.

Grave a equipe aceita na seção `Equipe` do andamento antes de acionar alguém. Só acione quem está nela.

## Quando atua um agente criado

| Momento | Serve para |
| --- | --- |
| antes da spec | informar a decisão: pesquisa, regra da área |
| depois da implementação e antes da revisão | mudar ou julgar o que vai no PR: documentação, segurança |
| à parte | entregar algo fora da spec: o texto que anuncia a função |

Quem altera arquivos da spec trabalha na branch dela e termina antes da última revisão. Se mudou algo depois, a revisão volta.

**Agente que julga** o trabalho de outro, como o de segurança: vale o pedido neutro e o contexto limpo da revisão. Ele se soma a ela e não a substitui; os ajustes que pedir contam como devolução.

**Ele recusou o pedido** por não ser o trabalho dele: não insista nem mude as palavras para contornar. Conte ao usuário e proponha quem pode fazer.

## Quando falta alguém

Ninguém disponível cobre algo de que o trabalho precisa? Você não cria o agente nem improvisa outro papel no lugar.

1. Diga o que falta e por quê, na proposta ou, se só apareceu depois, em uma mensagem só sobre ele.
2. Na mesma mensagem, indique a formação e entregue o recado pronto, como no modelo da proposta. Oferecer o recado para depois não basta: o usuário pode criar o agente enquanto você trabalha.
3. Registre-o em `Equipe` como "a criar". Siga com o que não depende dele e diga o que fica esperando.
4. Quando o usuário disser que o agente existe, confira o arquivo, diga o modelo que vai usar e acione-o. Nada muda no pacote.

Se a necessidade que surgiu no meio é de alguém que já existe mas não está na equipe, proponha só ele, com o motivo, e espere a resposta. Se foi o usuário quem pediu a participação dele, o pedido já é o aceite: registre e siga.

## Trabalho de outra área

Pedido sem código, como um texto de marketing ou uma proposta de venda, não passa por funcionalidade, specs, revisão independente nem QA. Na dúvida se há código, pergunte.

1. Junte a equipe às perguntas de início. Um agente só, que já existe: uma linha basta.
2. Crie `features/NNN-nome/` só com o andamento, na branch `NNN-nome/funcionalidade`. `NNN` é o próximo número livre.
3. Acione o agente com o pedido completo: o que entregar, para quem, em que arquivo e o que ele não pode afirmar.
4. **Mostre a entrega ao usuário e espere**, em qualquer modo de parada: o texto inteiro ou, se for longo, o resumo e o caminho.
5. Ajuste pedido: volta para o mesmo agente, na mesma subconversa. Mostre de novo.
6. Aprovado: registre em `Decisões do usuário`. Aprovar o texto **não** autoriza publicar nem enviar; pergunte em separado, se fizer sentido.

Arquivo entregue chega à branch principal por um PR só, no fim, com autorização de merge. Se a entrega precisar mudar código, ela virou trabalho com código: volte à proposta.

**Pedido com código e outra área:** uma proposta para os dois. O código segue o ciclo; o resto segue esta seção, no mesmo andamento. O texto que anuncia uma função só fica pronto depois que ela passou pela revisão.
