---
name: desenvolver-com-tdd
description: "Desenvolve com TDD em ciclos curtos de teste falhando, código mínimo e refatoração, um comportamento por vez, testando pela interface pública. Use quando o usuário quiser construir ou corrigir algo com testes primeiro, mencionar TDD ou vermelho-verde-refatora, ou quando implementar-spec executar uma tarefa."
---

# Desenvolver com TDD

## Princípios

- **Teste comportamento, não implementação.** O teste usa a interface pública, como um chamador usaria, e sobrevive a uma refatoração interna. Se renomear um método privado quebra o teste, o teste está acoplado demais.
- **Um comportamento por ciclo.** Não escreva todos os testes antes. Cada ciclo é uma fatia vertical: um teste, o código que o faz passar, e só então o próximo.
- **Dublê só nas fronteiras.** Substitua o que você não controla ou que é lento: rede, relógio, aleatoriedade, serviços de terceiros, outro repositório. Não substitua os próprios módulos do projeto para "isolar" a unidade; use os reais.
- **Ferramenta da casa.** Use o framework de teste, a estrutura de pastas e os helpers que o projeto já tem.

## Ciclo

1. **Escolha o próximo comportamento**, o menor que agrega valor. Se houver spec, é um cenário de aceite (`A…`) ou parte dele.
2. **Vermelho.** Escreva um teste com nome que descreve o comportamento ("recusa cupom vencido"). Rode e veja falhar **pelo motivo esperado**. Falhou por erro de import ou de sintaxe? Isso não conta; conserte e rode de novo.
3. **Verde.** Escreva o mínimo para passar. Valor fixo vale, se o próximo teste vai forçar a generalização.
4. **Refatore.** Com tudo verde, remova duplicação, melhore nomes, aprofunde o módulo. Rode os testes depois de cada passo.
5. **Repita** até a tarefa estar coberta. Depois rode a suíte inteira.

## Onde testar

Prefira o nível mais alto que ainda é rápido e determinístico: a interface do módulo (veja `projetar-modulos`), uma rota HTTP com o servidor em memória, um componente renderizado. Desça de nível só quando o mais alto não conseguir provocar o caso de borda.

## Correção de bug

Primeiro um teste que reproduz o bug e falha. Depois a correção. O teste fica, para o bug não voltar.

## Sinais de problema

- Precisou de muitos dublês para montar o teste: o módulo tem dependências demais na interface.
- O teste repete a lógica do código para calcular o esperado: use valores concretos.
- Teste passa de primeira: ou o comportamento já existia, ou o teste não testa o que parece. Quebre o código de propósito e confirme que ele falha.
