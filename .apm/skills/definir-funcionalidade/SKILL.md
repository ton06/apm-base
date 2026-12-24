---
name: definir-funcionalidade
description: "Transforma uma ideia ou pedido em uma funcionalidade definida, por meio de uma sabatina completa, e grava features/NNN-nome/funcionalidade.md com problema, usuários, histórias, critérios de sucesso e escopo. Use quando o usuário quiser começar uma funcionalidade nova, descrever o que quer construir ou trazer para este repositório uma funcionalidade definida em outro."
---

# Definir a funcionalidade

Uma funcionalidade é uma capacidade inteira do produto, vista pelo lado de quem usa. Ela pode precisar de trabalho em vários repositórios. Aqui se decide **o quê** e **por quê**; o **como** fica para as specs.

## Antes de começar

1. Leia `docs/constituicao.md`. Sem constituição, pare e sugira rodar `definir-constituicao` primeiro.
2. Veja se a funcionalidade já existe em `features/`. Se o usuário apontar uma funcionalidade de outro repositório, vá para [Trazer uma funcionalidade de outro repositório](#trazer-uma-funcionalidade-de-outro-repositório).

## Passos

1. **Escolha o número e o nome.** O número é o próximo livre em `features/`, com três dígitos (`001`, `002`, ...). O nome é curto, em kebab-case, e descreve a capacidade (`checkout-por-pix`, não `melhorias`). Funcionalidades que atravessam repositórios usam o mesmo número e nome em todos eles; quem cria a primeira cópia escolhe.

2. **Sabatine.** Chame a skill `sabatinar` com o tema da funcionalidade e o arquivo de sabatina em `features/NNN-nome/sabatina.md`. Cubra:
   - o problema e quem sofre com ele hoje;
   - quem usa e em que situação;
   - as histórias de usuário, em alto nível e em ordem de prioridade;
   - os critérios de sucesso, mensuráveis e sem tecnologia ("o pagamento é confirmado em até 10 s para 95% dos pedidos");
   - o que fica de fora, explicitamente;
   - quais repositórios devem receber trabalho, da lista da constituição ou fora dela.

   Fatos que estão no código ou na documentação você mesmo levanta; só decisões vão para o usuário.

3. **Escreva** `features/NNN-nome/funcionalidade.md` a partir de [modelos/funcionalidade.md](modelos/funcionalidade.md). A linha `Repositório canônico` indica o nome curto do repositório que guarda a versão oficial; na dúvida, é o atual. Deixe a seção `## Specs` com o cabeçalho da tabela e a nota "a preencher com `dividir-em-specs`".

4. **Proponha a branch.** O trabalho de definição fica na branch `NNN-nome/funcionalidade`. Não crie branches nem faça commits sem o usuário pedir.

## Trazer uma funcionalidade de outro repositório

Quando a funcionalidade já foi definida em outro repositório do sistema:

1. Leia a versão canônica, se estiver acessível (caminho local, clone ou URL). Se não estiver, peça ao usuário o conteúdo.
2. Crie `features/NNN-nome/funcionalidade.md` com o **mesmo** número e nome, copiando o conteúdo sem reescrever e mantendo a linha `Repositório canônico` original.
3. Siga para `dividir-em-specs`, que cria as pastas só para as specs deste repositório.

## Concluído quando

- [ ] `funcionalidade.md` existe, com todas as seções preenchidas e o repositório canônico indicado.
- [ ] Nenhuma decisão de tecnologia aparece no documento.
- [ ] A sabatina está marcada como concluída.
- [ ] O usuário sabe que o próximo passo é `dividir-em-specs`.
