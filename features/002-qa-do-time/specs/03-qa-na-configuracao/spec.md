# Spec 03: QA na configuração

- Funcionalidade: [002-qa-do-time](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H6
- Criada em: 2026-12-24

## Objetivo

A pessoa recebe o QA na proposta do time, com nome, modelo e reserva, como os outros papéis. Quem já tem o time configurado ganha o QA sem refazer o resto.

Sem sabatina própria: respondem a esta fatia as decisões P1, P7 e P8 da funcionalidade e as da 001 sobre configuração e personas. A espera pelo "sim" antes de atualizar personas (R13) é decisão do usuário de 2026-12-24. O que foi deduzido delas está em "Assumido".

## Requisitos

### Time novo

- **R1**: a proposta do time deve trazer o QA com nome, modelo, reserva e motivo, na mesma tabela dos outros papéis. O nome sugerido é Alice.
- **R2**: o modelo do QA deve ser escolhido pelo perfil "raciocínio forte e bom em código" e, havendo mais de um fornecedor, ser de um diferente do da implementação.
- **R3**: quando uma escolha deixar o QA no fornecedor da implementação, havendo outro, a pessoa deve ser avisada antes da gravação e poder aceitar. Se a troca vier do uso do reserva, o aviso não interrompe o trabalho.

### Time já configurado

- **R4**: ao começar ou retomar um trabalho com um papel faltando na configuração, a condução deve propor só o que falta dele, na mesma mensagem das perguntas de início. Um "sim" deve aceitar tudo.
- **R5**: falta um papel quando ele não tem nome gravado ou não tem modelo na ferramenta em uso. O que já estiver gravado deve ser mantido, sem nova pergunta.
- **R6**: aceitar o papel que faltava não deve mudar nome, modelo, reserva, personalidade, exceção nem persona dos outros. A atualização de personas mostrada na mesma mensagem é outro item do aceite (R14).
- **R7**: a mesma proposta deve aparecer quando a pessoa perguntar quem está no time ou pedir para mudar ou atualizar o time. O pedido dela deve ser atendido do mesmo jeito; o de atualizar as personas segue R13 e R14.
- **R8**: resposta a uma decisão e autorização de merge não devem abrir a proposta.
- **R9**: quem recusar não deve receber a proposta de novo na mesma funcionalidade. Sem linha na configuração, o papel deve ser acionado com o nome sugerido e o modelo da conversa, com aviso.

### Agentrove

- **R10**: aceito o time, deve existir uma persona para cada papel, inclusive o QA, criadas juntas. Aceito só o papel que faltava, deve ser criada só a dele.
- **R11**: nenhuma persona deve ser criada para um papel que a pessoa não aceitou, nem na hora de acioná-lo. Nesse caso, o papel deve trabalhar sem persona própria.
- **R12**: se o nome do QA já for de outra persona ou de outro papel, nada deve ser alterado nela, e a pessoa deve escolher outro nome.
- **R13**: pedida a atualização das personas do time, a condução deve mostrar o que muda em cada uma e esperar o "sim" antes de gravar qualquer delas. O pedido, sozinho, não autoriza a gravação.
- **R14**: a proposta do papel que falta deve ir nessa mesma mensagem, que deve dizer o que um "sim" aceita: as mudanças mostradas nas personas e, se faltar um papel, a configuração e a persona dele.

## Cenários de aceite

- **A1** (R1, R2): Dada uma ferramenta com modelos de mais de um fornecedor e nenhuma configuração, quando a pessoa pede para montar o time, então recebe seis papéis, com Alice no QA e um modelo de fornecedor diferente do da implementação, e nada foi gravado.
- **A2** (R1, R10): Dada essa proposta no Agentrove, quando a pessoa responde "sim", então a configuração tem os seis papéis e há seis personas, uma por papel.
- **A3** (R2, borda): Dada uma ferramenta com um só fornecedor, quando o time é proposto, então o QA aparece com modelo e a mensagem informa uma vez que o fornecedor é único.
- **A4** (R3): Dado um time com o QA, quando a pessoa pede para ele um modelo do fornecedor da implementação, havendo outro, então é avisada, e nada é gravado antes da confirmação.
- **A5** (R4, R5): Dado um time configurado com cinco papéis, quando a pessoa pede um trabalho, então recebe em uma mensagem as perguntas de início e a proposta só do QA, e ninguém foi acionado nem criado.
- **A6** (R4, R6, R10): Dada essa proposta no Agentrove, com exceção de projeto e personalidade gravadas, quando a pessoa responde "sim", então a configuração ganha só as linhas do QA, uma persona é criada e as outras cinco ficam idênticas.
- **A7** (R5, borda): Dado um QA com nome gravado e modelo só em outra ferramenta, quando a condução começa um trabalho, então mantém o nome e propõe só modelo e reserva.
- **A8** (R7, R13, R14): Dado um time com cinco papéis e personas desatualizadas no Agentrove, quando a pessoa pede "atualize as personas do time", então vê em uma mensagem o que muda em cada uma das cinco, a proposta do QA e o que um "sim" aceita, e nada foi gravado. Quando ela responde "sim", então as cinco são atualizadas, a configuração ganha só as linhas do QA e a persona dele é criada.
- **A9** (R7): Dado um time com cinco papéis, quando a pessoa pede só para trocar o modelo de um papel, então a troca é feita e o QA é oferecido.
- **A10** (R8): Dado um time com cinco papéis e um merge à espera de autorização, quando a pessoa autoriza, então a resposta não traz a proposta do QA.
- **A11** (R9, R11): Dada a recusa do QA na configuração, quando o papel é acionado no Agentrove, então trabalha como Alice, no modelo da conversa e sem persona, a pessoa é avisada, e nenhuma persona nem linha foi criada.
- **A12** (R9): Dada a recusa registrada, quando outra conversa retoma a funcionalidade, então a proposta não aparece.
- **A13** (R12, erro): Dada uma persona alheia chamada Alice, quando o QA é aceito, então ela fica intacta e a pessoa é consultada sobre outro nome.
- **A14** (R5, R10, borda): Dadas as personas de cinco papéis e nenhuma configuração, quando a pessoa pede o time, então os cinco nomes são mantidos, o QA é proposto como novo e nenhuma persona é duplicada.

## Assumido

Deduzido das decisões existentes, sem resposta direta do usuário:

- a proposta a quem já tem cinco papéis sai no próximo começo ou retomada, e não no meio do trabalho (R4, R8);
- recusar a configuração do QA não desliga a etapa dele: vale a regra que já existe para quem não quer configurar (R9);
- o aviso de mesmo fornecedor, hoje da revisão, vale também para o QA (R3);
- um só "sim" aceita a atualização das personas e o papel que falta, como já acontece com as perguntas de início (R4, R14).

## Dependências externas

Nenhuma. Depende da spec 01, deste repositório, já `pronta`.

## Fora do escopo desta spec

- Quando o QA entra no ciclo e quando é pulado: spec 02.
- Desligar a etapa do QA por configuração.
- Mudar nome, modelo ou perfil dos cinco papéis atuais.
- Personalidade configurável do QA.
