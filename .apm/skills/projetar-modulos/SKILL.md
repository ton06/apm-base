---
name: projetar-modulos
description: "Vocabulário e critérios para projetar módulos profundos: interface pequena escondendo muita implementação, costuras onde o comportamento pode ser trocado, localidade das mudanças e facilidade de teste. Use quando o usuário quiser desenhar ou melhorar a interface de um módulo, decidir onde fica uma costura, deixar o código mais testável ou mais fácil para agentes navegarem, ou quando outra skill precisar desse vocabulário."
---

# Projetar módulos

## Vocabulário

Use estes termos de forma consistente, nas conversas e nos documentos:

- **Módulo**: qualquer unidade com uma interface e uma implementação: função, classe, pacote, serviço.
- **Interface**: tudo o que o chamador precisa saber para usar o módulo: assinaturas, tipos, erros, ordem de chamadas, efeitos colaterais, invariantes. Não só a assinatura.
- **Profundidade**: quanto comportamento útil o módulo entrega por unidade de interface. **Profundo**: interface pequena, muito comportamento escondido. **Raso**: a interface é quase tão grande quanto a implementação (repassadores, wrappers finos, classes com um getter por campo).
- **Costura**: o ponto onde dá para trocar um comportamento sem editar quem chama, como a injeção de um cliente HTTP, de um relógio ou de um repositório. É ali que entram os dublês de teste.
- **Adaptador**: a implementação concreta atrás de uma costura (o cliente Postgres, o cliente falso em memória).
- **Localidade**: uma mudança de requisito altera um lugar só. Pouca localidade é quando um campo novo exige editar seis arquivos.
- **Alavancagem**: quanto o chamador ganha por aprender a interface. Um módulo de alta alavancagem é usado em muitos lugares sem que ninguém precise ler a implementação.

## Critérios

1. **Esconda decisões que podem mudar.** Formato de armazenamento, protocolo, algoritmo, biblioteca de terceiro: tudo atrás da interface.
2. **Interface pelo caso de uso, não pela estrutura.** `registrarPedido(carrinho)` é melhor que `criarPedido()`, `adicionarItem()` e `salvar()` chamados sempre juntos.
3. **Costura só onde há variação real:** dois adaptadores em produção, ou um em produção e um em teste. Costura sem variação é indireção pura.
4. **Erros fazem parte da interface.** Prefira definir os erros para fora da existência (uma operação idempotente não falha por "já existe") a obrigar todo chamador a tratá-los.
5. **Teste pela interface.** Se um módulo só pode ser testado abrindo a implementação, a interface está errada ou o módulo é raso.

## Projete duas vezes

Para um módulo importante, esboce **duas interfaces bem diferentes** antes de escolher: por exemplo, uma orientada a comandos e outra a dados, ou uma síncrona e outra baseada em eventos. Para cada uma, escreva como o chamador mais comum ficaria. Compare pelo tamanho da interface, pela localidade das mudanças prováveis e pela facilidade de teste. Muitas vezes a melhor é uma mistura das duas.

## Sinais de módulo raso

- Métodos que só repassam a chamada para outro objeto.
- O chamador precisa conhecer a ordem certa de várias chamadas.
- Muitos parâmetros de configuração que quase ninguém muda.
- O mesmo conhecimento (formato, regra, limite) aparece em vários módulos.
