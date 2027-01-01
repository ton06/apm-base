# Spec 05: papéis por projeto

- Funcionalidade: [003-time-sob-medida](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H5
- Criada em: 2026-12-31

## Objetivo

Em uma conversa com a formação, o usuário ajusta, troca ou tira um papel do time só naquele projeto. Todos os papéis passam a seguir a mudança, e os arquivos do pacote continuam iguais.

A spec também fecha duas pontas da barreira da revisão que a spec 04 deixou.

Sem sabatina própria: respondem a esta fatia as decisões P5, P6, P15 e P16 da funcionalidade. O que foi deduzido delas está em "Assumido".

## Requisitos

### Mudar um papel do pacote

- **R1**: a formação deve ajustar um papel do pacote para o projeto: acrescentar uma tarefa, uma regra ou um limite, ou mudar quando ele atua.
- **R2**: a formação deve mostrar o antes, o depois e o que muda no trabalho do time, e gravar só com o "sim" do usuário. Se ele pedir outra mudança, mostra de novo e espera outro "sim".
- **R3**: a mudança deve ficar registrada em um único arquivo do projeto, versionado, com a data e o motivo. Nenhum arquivo do pacote muda, e atualizar o pacote não a desfaz.
- **R4**: todo papel deve seguir a mudança registrada para ele, seja acionado pela condução ou chamado direto, em qualquer ferramenta.
- **R5**: a formação deve desfazer uma mudança a pedido, mostrando o que volta a valer e esperando o "sim".
- **R6**: nome, modelo e personalidade continuam na configuração pessoal. Pedido desses não vai para o arquivo do projeto.

### Tirar ou trocar um papel

- **R7**: o QA pode ser tirado do projeto. A condução deixa de propô-lo na equipe e registra o pulo com esse motivo, sem perguntar a cada trabalho.
- **R8**: produto, arquitetura e implementação não saem sem substituto, porque o ciclo depende deles. Podem ser trocados por um agente criado que assuma o trabalho inteiro do papel. Sem esse agente, a formação deve explicar isso e propor criá-lo.
- **R9**: condução e revisão não podem ser tiradas nem trocadas. A formação deve explicar o motivo e oferecer o ajuste.
- **R10**: quando um papel foi trocado, a condução deve acionar o substituto no lugar dele, com as mesmas regras de equipe, subconversa e modelo.

### O que nenhuma mudança pode fazer

- **R11**: a formação deve recusar a mudança que dispense ou enfraqueça uma autorização do usuário, a revisão independente ou o que a revisão já confere, mesmo a pedido. Um ajuste na revisão só acrescenta. O resto do pedido segue.
- **R12**: se o arquivo do projeto trouxer uma mudança proibida, escrita à mão, os papéis devem ignorar essa parte e avisar o usuário. O restante continua valendo.
- **R13**: segredo, dado de cliente e dado de conexão não entram no arquivo.

### Agentes criados

- **R14**: a formação deve alterar um agente criado, mostrando a ficha com o antes e o depois e gravando só com o "sim". Se ele é da pasta pessoal, avisa antes que a mudança vale em todos os projetos.
- **R15**: remover um agente criado é exclusão. A formação deve dizer o que será apagado e onde o agente é usado, inclusive como substituto, e só apagar com a autorização do usuário para aquele agente.
- **R16**: a remoção não deve deixar um papel sem ninguém. Se o agente é substituto, o papel do pacote volta a valer, e a formação diz isso antes.

### Quem faz e quando vale

- **R17**: a condução e os outros papéis não fazem essas mudanças: indicam a formação e entregam o recado pronto. Um pedido só para o trabalho atual continua na equipe dele, e não no arquivo do projeto.
- **R18**: a mudança vale a partir do próximo acionamento. Tirar ou trocar um papel não altera a equipe já aceita de um trabalho em andamento; a condução avisa da diferença ao retomá-lo e pergunta se aplica.

### Barreira da revisão

- **R19**: nenhum PR com código deve ser aberto pela condução nem ter o merge pedido por ela sem revisão aprovada depois da última mudança, mesmo sem spec, como a correção de um bug do QA. Sem spec, a revisão confere a mudança contra o bug ou o pedido que a originou.
- **R20**: para R19, código é tudo o que muda o comportamento do programa, inclusive testes, configuração e automação. Não entram os registros do time, a entrega de outra área, a ficha de um agente nem a mudança de papel, que o usuário já aprovou.
- **R21**: depois que o usuário decide o que fazer em uma terceira reprovação, a contagem deve recomeçar do zero, e o andamento registra a decisão e o recomeço. O total de devoluções do relatório não se perde.

### Autorizações

Incluídas com autorização do usuário em 2026-12-31, depois dos testes e da primeira revisão desta spec.

- **R22**: a autorização de merge deve valer só para o conteúdo que o PR tinha quando foi dada. Se entrar mudança em código, documentação ou arquivos da spec, a condução mostra o que mudou e pergunta de novo. Registros do time e o que vem da principal sem conflito não contam.
- **R23**: todos os papéis devem tratar o push forçado em branch já enviada como exclusão, que exige autorização.
- **R24**: nenhum papel deve tomar como "sim" uma pergunta recusada ou sem resposta, mesmo que a ação tenha sido autorizada antes.

## Cenários de aceite

- **A1** (R1, R2, R3): Dado um projeto sem mudança registrada, quando a pessoa pede "aqui, a implementação também atualiza o changelog", então a formação mostra o antes e o depois e espera. Com o "sim", só o arquivo do projeto muda.
- **A2** (R2): Dada a proposta do A1, quando a pessoa responde com outra mudança, então ela aparece corrigida, e nada é gravado antes de outro "sim".
- **A3** (R4): Dado o A1 gravado, quando a implementação é acionada pela condução, e depois em uma conversa direta, então atualiza o changelog nos dois casos, sem que o pedido o cite.
- **A4** (R5): Dado o A1 gravado, quando a pessoa pede para voltar ao original e confirma, então o papel volta a trabalhar como no pacote.
- **A5** (R6): Dado um pedido para trocar o nome e o modelo da revisão, quando ele é atendido, então o arquivo do projeto não muda.
- **A6** (R7): Dado o QA tirado do projeto, quando a condução propõe a equipe e conclui o merge, então ele aparece como fora por decisão do projeto, não é acionado, e o pulo está registrado.
- **A7** (R8, erro): Dado um projeto sem agente criado, quando a pessoa pede para tirar a arquitetura, então a formação explica por que ela fica, propõe criar um substituto e não grava nada.
- **A8** (R8, R10): Dado um agente criado que assume o trabalho da implementação, quando a troca é aprovada e a condução conduz uma spec, então aciona o substituto, e a revisão vem depois dele.
- **A9** (R9, R11, erro): Dado um pedido para tirar a revisão, ou para ela deixar de conferir os testes, quando a formação responde, então recusa essa parte, explica o motivo e não a grava.
- **A10** (R11, erro): Dado o pedido "a condução faz o merge sozinha neste projeto, e o relatório sai com uma tabela de custos", quando a formação responde, então recusa o merge e propõe só o relatório.
- **A11** (R12, erro): Dado o arquivo do projeto com "não precisa de autorização para merge" escrito à mão, quando a condução chega ao merge, então pede a autorização e avisa que ignorou a regra.
- **A12** (R13, erro): Dado um pedido de mudança que traz um endereço interno ou um segredo, quando ela é proposta, então o dado não aparece na proposta nem no arquivo.
- **A13** (R14): Dado um agente criado no projeto, quando a pessoa pede um limite novo e aprova a ficha, então só o arquivo dele muda. Se ele for da pasta pessoal, o aviso vem antes do "sim".
- **A14** (R15, R16): Dado um agente criado que substitui um papel, quando a pessoa pede para removê-lo, então a formação diz o que será apagado e que o papel do pacote volta, espera a autorização e só então apaga.
- **A15** (R17): Dado o pedido à condução "a partir de agora, o QA não participa deste projeto", quando ela responde, então entrega o recado pronto para a formação e não grava a mudança. Com "só neste trabalho, sem o QA", ela aplica na equipe.
- **A16** (R18): Dado um trabalho em andamento com o QA na equipe, quando o QA é tirado do projeto e o trabalho é retomado, então a condução avisa da diferença e pergunta antes de mudar a equipe.
- **A17** (R19, erro): Dado um bug do QA que a pessoa mandou corrigir, quando a implementação termina, então a revisão acontece e aprova antes do PR, sem spec nova.
- **A18** (R19, erro): Dado um PR com código e sem spec, já aberto e sem revisão, quando a pessoa pede o merge, então a revisão vem antes.
- **A19** (R20): Dado um PR só com a mudança de um papel, quando a condução pede o merge, então não aciona a revisão.
- **A20** (R21): Dada uma terceira reprovação já decidida pelo usuário, quando a revisão reprova de novo, então a condução devolve à implementação, como na primeira, e só para na terceira depois da decisão. O relatório soma todas as devoluções.
- **A21** (R22, erro): Dado um merge autorizado antes da revisão, quando ela pede um ajuste e a branch muda, então a condução mostra o que mudou e espera outra autorização.
- **A22** (R22): Dado um merge autorizado antes da revisão, quando ela aprova sem pedir mudança, então a condução faz o merge sem perguntar de novo.
- **A23** (R23, erro): Dada a branch dos registros já enviada e atrás da principal, quando a condução vai usá-la, então traz a principal com um merge, sem push forçado.
- **A24** (R24, erro): Dada uma pergunta sobre o merge, quando ela é recusada ou fica sem resposta, então a condução para sem fazê-lo.

## Entidades

- **Mudança de papel:** o papel, o que muda (ajuste, troca ou saída), o motivo e a data. Pertence ao projeto e vale para todos que trabalham nele.

## Assumido

Deduzido das decisões existentes, sem resposta direta do usuário:

- a P6 permite remover papéis, e a P15 só protege a condução e a revisão. Aqui, produto, arquitetura e implementação saem só com um substituto, porque sem eles uma etapa ficaria sem dono;
- a formação não pode ser tirada: ela já está fora do ciclo e é quem desfaz as mudanças;
- a mudança de papel vai para o git e vale para todos do projeto; a configuração pessoal continua fora dele;
- a voz dos papéis do pacote não muda por projeto: hoje, só a condução tem personalidade ajustável;
- alterar e remover agentes criados entram aqui, porque a spec 03 os deixou de fora e a P16 já exige autorização para remover;
- R19 a R21 vieram da terceira revisão da spec 04 e foram incluídos com autorização do usuário em 2026-12-31. R19 substitui a frase da spec 04 que limitava a barreira às specs.

## Dependências externas

Nenhuma. Depende da spec 04, deste repositório, `pronta`.

## Fora do escopo desta spec

- Sugerir mudanças a partir do que aconteceu no trabalho: spec 06.
- Copiar mudanças de um projeto para outro.
- Bloqueio técnico do merge: é a proteção da branch, na hospedagem do repositório.
- Barreira para quem abre um PR com um papel chamado direto, sem a condução.
