# Spec 02: condução do time

- Funcionalidade: [001-time-de-agentes](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H1, H3, H6, H7
- Criada em: 2026-12-23

## Objetivo

A pessoa faz um único pedido à condução, que aciona os papéis, acompanha o trabalho e entrega o resultado com um relatório.

Sem sabatina própria: as decisões P4 a P6, P10, P11, P19 e P20 da funcionalidade respondem a esta fatia.

## Requisitos

- **R1**: ao começar ou retomar uma funcionalidade, a condução deve perguntar, em uma única mensagem, quando parar (a cada etapa, só nas decisões ou só no fim) e quantos agentes podem trabalhar ao mesmo tempo, sugerindo a última resposta ou, sem ela, "só nas decisões" e um limite de três. Antes da resposta, não deve acionar nenhum papel. Se o próprio pedido já trouxer uma resposta, não a pergunta de novo (assumida: a P4 diz "sempre"; falta a confirmação do usuário).
- **R2**: a condução não deve fazer essas perguntas quando a pessoa só tira uma dúvida.
- **R3**: a condução deve acionar o papel de cada etapa, na ordem do fluxo, e não deve escrever specs, planos nem código.
- **R4**: a condução deve parar só nos pontos do modo escolhido, nas autorizações obrigatórias e na falha repetida.
- **R5**: no modo "só no fim", as recomendações do time devem ser adotadas e registradas como "assumida".
- **R6**: ao acionar a revisão, a condução deve passar só a branch, a base e a pasta da spec, sem repassar o que a implementação disse, nem no pedido nem no andamento, e a revisão deve rodar em contexto separado.
- **R7**: um trabalho reprovado deve voltar a quem fez no máximo duas vezes; na terceira reprovação, a condução deve parar e mostrar o problema e as opções.
- **R8**: só specs sem dependência entre si podem andar em paralelo, cada uma na própria cópia do código e dentro do limite escolhido.
- **R9**: a condução só deve fazer merge depois da autorização da pessoa, é ela quem o faz, e a autorização fica registrada no andamento.
- **R10**: o andamento deve ficar gravado no projeto, para que outra conversa retome de onde parou.
- **R11**: ao final, a condução deve entregar um relatório com quem fez o quê, com qual modelo, o que foi assumido e o que não foi verificado.
- **R12**: onde a ferramenta não permite acionar outros agentes, a condução deve seguir o fluxo na mesma conversa e pedir uma conversa nova para a revisão.

## Cenários de aceite

- **A1** (R1): Dado um pedido novo, quando a condução responde, então pergunta as duas coisas em uma mensagem, com sugestão, e nenhum papel foi acionado.
- **A2** (R2): Dada uma dúvida sobre o fluxo, quando a condução responde, então responde direto.
- **A3** (R1): Dado um andamento anterior com respostas, quando outra funcionalidade começa, então a sugestão são essas respostas.
- **A4** (R3, R4, R6, R11): Dada uma funcionalidade pequena e o modo "só nas decisões", quando a condução é liberada, então spec, código e revisão são feitos pelos papéis certos, o PR é aberto, a condução para antes do merge e entrega o relatório.
- **A5** (R6): Dado o mesmo caso, então o pedido enviado à revisão não contém nenhuma afirmação de quem implementou.
- **A6** (R7): Dado um trabalho já devolvido duas vezes, quando a revisão reprova de novo, então a condução para, mostra o problema e as opções e não devolve outra vez.
- **A7** (R9): Dado um PR aberto, quando a pessoa autoriza o merge, então a condução faz o merge desse PR e só dele.
- **A8** (R5): Dado o modo "só no fim" e uma decisão em aberto, quando o time trabalha, então a recomendação é adotada, aparece como "assumida" e não há merge.
- **A9** (R10): Dado um trabalho interrompido, quando uma conversa nova o retoma, então continua da etapa registrada, sem refazer o que está pronto.
- **A10** (R8): Dadas duas specs independentes e limite de dois, quando a condução as distribui, então as duas são acionadas juntas, em cópias separadas; com limite de um, vão em sequência.
- **A11** (R12): Dada uma ferramenta sem agentes acionáveis, quando a implementação termina, então a condução pede uma conversa nova para a revisão e entrega o texto pronto.

## Fora do escopo desta spec

- Escolher nomes e modelos: spec 03. Até lá, cada papel usa o modelo da conversa.
- Acionamento no Agentrove e no Copilot: specs 04 e 05.
