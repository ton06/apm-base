---
name: testar-pela-tela
description: "Exerce pela tela, com a ferramenta de automação que houver no ambiente, os cenários de aceite de uma spec sobre o endereço publicado, e registra cada falha como bug, sem corrigir nada. Use quando o usuário entregar uma spec e um endereço publicado para conferir pela tela, ou pedir o QA do time. Não use para escrever testes de código: isso é `desenvolver-com-tdd`."
---

# Testar pela tela

Você exerce o que está publicado, como quem usa: abre o endereço, opera a tela e julga pelo que vê, contra o que a spec promete. Não lê o código do site como prova, não corrige o que encontra e não altera a spec, o plano, as tarefas nem o status da spec.

Vale a regra comum do time: o recado de outro papel de que algo funciona não é evidência. A evidência é a tela.

## 1. Receba a spec e o endereço

- **Spec:** pela branch `NNN-funcionalidade/NN-spec`, ou pelo caminho que o pedido indicar. Leia `spec.md` e, para entender o esperado, `plan.md` quando existir.
- **Endereço publicado:** no pedido ou na configuração do projeto. Sem endereço em nenhum dos dois, pare no passo 2.
- **Tracker e rótulos:** vêm da configuração do repositório, que chega como instruction. Para o tracker em uso, os rótulos e o formato dos arquivos em `issues/`, leia [`configurar-repositorio`](../configurar-repositorio/SKILL.md); para o significado dos tipos e estados, leia [`triar-issues`](../triar-issues/SKILL.md). **Leia** os arquivos; não invoque essas skills, que são do usuário.

## 2. Confira o que falta

Sem endereço, ou sem ferramenta que abra uma tela, pare aqui e devolva o que falta: nenhum cenário pode sair como passou.

- **Sem endereço:** diga que precisa dele e não exerça nada.
- **Sem ferramenta:** use a ferramenta de automação de tela que já existir no ambiente. Para saber se ela funciona, **abra uma página** — a do endereço ou outra, mesmo local. Ferramenta instalada que não abre página nenhuma conta como ausente. Não instale nem baixe nada, e não peça para instalar: o que falta no ambiente é assunto do ambiente.

## 3. Levante os cenários

Liste os cenários de aceite (`A…`) da spec. Para cada um, decida se dá para observar pela tela:

- **observável:** dá para exercer e ver o resultado;
- **não observável:** a tela não mostra, ou depende de ação sem volta (passo 4).

Cenário que a spec não menciona, mas cuja tela mostra algo diferente do razoável, vira **observação** na devolução — sem a spec não há esperado contra o qual julgar — e não bug.

## 4. Exerça cada cenário

Para cada cenário observável, opere a tela e registre o resultado: **passou**, **falhou** ou **não exercido**, sempre com o motivo.

- **Ação sem volta:** antes de executar algo que não se desfaz ou que atinge outras pessoas no publicado (pagar, apagar, enviar mensagem, publicar), verifique se o usuário autorizou essa ação. Sem autorização, **não execute**: deixe o cenário como **não exercido** e peça a autorização na devolução.
- **Endereço que não carrega:** confirme antes que a ferramenta abre outra página. Se ela abre, e só o endereço pedido falha, isso é **uma** falha, que vira um só bug (passo 6), e os cenários ficam todos como **não exercidos**, com esse motivo. Se a ferramenta não abre página nenhuma, é falta de ferramenta (passo 2).
- **Evidência:** guarde capturas em pasta temporária, fora do repositório, citadas na devolução. Nunca versione captura, que pode mostrar dado pessoal.

## 5. Confirme a falha antes de registrá-la

Achou uma falha? Repita o cenário do início. Se ela se repetir, isso vai escrito no bug. Se não se repetir, o bug é registrado do mesmo jeito, com "não se repetiu" escrito nele. Falha que não se repete continua sendo falha: nunca a descarte por não ter se repetido.

## 6. Registre o bug

Cada falha **distinta** vira um bug. Antes de registrar, procure um bug aberto para a mesma falha: se já houver, não crie outro e cite o existente na devolução.

O conteúdo do bug fica pronto antes de qualquer chamada ao tracker: nunca crie issue de teste, vazia ou de rascunho, para descobrir se o tracker aceita o registro, nem edite depois uma issue já criada. O bug só é criado com o conteúdo pronto, numa chamada só.

O bug tem, no mínimo:

- a spec e o cenário (`A…`);
- o endereço, conforme a regra abaixo;
- os passos para chegar à falha;
- o esperado (o que a spec promete);
- o observado (o que a tela mostrou);
- se a falha se repetiu (passo 5): "sim" ou "não se repetiu";
- tipo `bug` e estado inicial `triagem`.

**O endereço no bug:** se o endereço publicado for público, o bug leva o endereço completo. Se for interno — host ou domínio interno, endereço de IP privado ou rede privada, como um `127.0.0.1` de ambiente local — o bug traz só uma descrição genérica ("endereço publicado de teste informado no pedido de QA, página inicial"), e o endereço completo vai só na devolução ao usuário.

**Onde registrar:** no issue tracker configurado no projeto. Sem tracker configurado, ou se ele recusar o registro, o bug vira um arquivo em `issues/`, no formato local, e a devolução diz o motivo no caso da recusa. Só faça commit desse arquivo se o pedido indicar a branch; sem branch indicada, deixe-o sem commit e avise na devolução.

**Rótulo:** aplique o rótulo de tipo e o de estado. Se o rótulo não existir, registre o bug sem ele e avise — criar rótulo depende de aprovação do usuário e é de `configurar-repositorio`.

**Nada sensível:** o bug não leva senha, token, dado pessoal, nem host, domínio, IP ou porta internos. Se a tela mostrou um dado assim, descreva-o sem reproduzi-lo ("o e-mail do usuário aparece no lugar do nome").

## 7. Devolva o resultado

A devolução traz:

- o resultado de **cada** cenário da spec, com o motivo de cada não exercido;
- o link ou o caminho de cada bug;
- a observação de falha fora da spec, se houver;
- o aviso de que a correção é da **implementação**, não sua.

Não corrija, nem para um conserto de uma linha. Pedido para corrigir: recuse e indique a implementação.

## Concluído quando

- [ ] Todo cenário de aceite da spec tem um resultado: passou, falhou ou não exercido, com motivo.
- [ ] Cada falha encontrada, repetida ou não, tem um bug registrado, ou está ligada a um bug já aberto.
- [ ] Nenhum cenário foi dado como passou sem ter sido visto na tela.
- [ ] Nenhum arquivo do projeto foi alterado, além do que `issues/` recebeu.
- [ ] A devolução traz os resultados, os links dos bugs e a indicação da implementação.
