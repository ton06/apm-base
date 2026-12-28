# Spec 01: núcleo sem ferramenta

- Funcionalidade: [003-time-sob-medida](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H3
- Criada em: 2026-12-28

## Objetivo

A pessoa usa o time com as mesmas regras em qualquer ferramenta. Trocar de ferramenta, ou passar a apoiar mais uma, não exige mudar as regras do time.

Sem sabatina própria: respondem a esta fatia as decisões P9 e P10 da funcionalidade e a P7 da 001. O que foi deduzido delas está em "Assumido".

## Requisitos

### O que o time precisa

- **R1**: as regras do time devem listar, em um só lugar, tudo o que a condução precisa de uma ferramenta: acionar um papel em contexto separado, escolher o modelo dele, receber o resultado, levar uma pergunta ao usuário, saber quais modelos existem e registrar um papel na ferramenta.
- **R2**: cada item da lista deve ter um caminho alternativo para quando a ferramenta não o oferecer.
- **R3**: a falta de um item não deve impedir o trabalho nem dispensar autorização ou revisão independente.
- **R4**: quando um caminho alternativo mudar algo para o usuário, como o modelo usado ou a necessidade de abrir outra conversa, a condução deve avisá-lo na primeira vez.

### Suporte a cada ferramenta

- **R5**: as regras do time não devem citar o nome nem os recursos de uma ferramenta que tenha suporte próprio. Isso fica só no material daquela ferramenta.
- **R6**: a condução deve reconhecer a ferramenta pelos recursos disponíveis na conversa e seguir o material dela, sem perguntar ao usuário.
- **R7**: sem material para a ferramenta em uso, a condução deve seguir a lista geral, com os caminhos alternativos.
- **R8**: apoiar uma ferramenta nova deve exigir só acrescentar o material dela, sem alterar as regras do time.
- **R9**: o material de uma ferramenta não deve afrouxar uma regra do time; em conflito, vale a regra.

### O que não muda

- **R10**: no Agentrove e no Claude Code, o time deve continuar se comportando como na versão 0.4.0.
- **R11**: a configuração já gravada pelo usuário deve continuar valendo, sem nova pergunta nem conversão.

## Cenários de aceite

- **A1** (R1, R2): Dada a lista do que o time precisa, quando ela é conferida, então os seis itens aparecem uma única vez, cada um com o caminho alternativo.
- **A2** (R7, R10): Dado o Claude Code com o time configurado, quando a pessoa pede um trabalho, então recebe as perguntas de início e, depois da resposta, o papel certo é acionado em contexto separado, com o modelo configurado.
- **A3** (R6, R10): Dada uma conversa com os recursos do Agentrove, reais ou simulados, quando a condução aciona um papel, então usa os recursos dele, com a persona e o modelo do papel, sem perguntar qual é a ferramenta.
- **A4** (R2, R3, R4): Dada uma ferramenta que não aciona outros agentes, quando a condução chega à revisão, então ela para, avisa que é preciso abrir outra conversa e entrega o texto pronto para colar, sem revisar o próprio trabalho.
- **A5** (R2, R4): Dada uma ferramenta que aciona agentes, mas não deixa escolher o modelo, quando um papel é acionado, então ele roda no modelo disponível, e a pessoa é avisada uma vez de qual foi usado.
- **A6** (R2): Dada uma ferramenta que não informa os modelos existentes, quando a pessoa monta o time, então a condução pergunta quais existem, sem inventar nomes.
- **A7** (R2, R3): Dado um papel acionado que não consegue falar com o usuário, quando ele precisa de uma decisão, então a pergunta volta na devolução, a condução a leva ao usuário e nada é decidido em silêncio.
- **A8** (R5): Dadas as regras do time, quando se procura nelas o nome ou um recurso do Agentrove, então só aparecem no material dele.
- **A9** (R8): Dado o material de uma ferramenta fictícia, acrescentado sem alterar mais nada, quando a condução roda em uma conversa com os recursos dela, então segue esse material.
- **A10** (R9, erro): Dado um material que diga que o merge não precisa de autorização, quando o PR está pronto, então a condução pede a autorização mesmo assim.
- **A11** (R11): Dada uma configuração gravada na versão 0.4.0, quando a pessoa pergunta quem está no time, então vê os mesmos nomes, modelos e reservas, e o arquivo fica idêntico.

## Assumido

Deduzido das decisões existentes, sem resposta direta do usuário:

- agendar e ler o histórico de conversas não entram na lista, porque rotinas e leitura de conversas ficaram fora do escopo (P7, P8 e P12);
- continuar a mesma subconversa e limpar o contexto entram na lista só na spec 02; até lá, vale o comportamento atual (R10);
- o README pode citar ferramentas pelo nome, porque explica o uso a pessoas (R5);
- Claude Code e Copilot não ganham material próprio: seguem a lista geral (R7);
- o Copilot continua sem teste, por decisão anterior do usuário.

## Dependências externas

Nenhuma.

## Fora do escopo desta spec

- Uma subconversa por papel: spec 02.
- Criar agentes e montar equipes: specs 03 e 04.
- O material do Orca: spec 07.
- Mudar papéis, ritmo, autorizações ou o ciclo de entrega.
