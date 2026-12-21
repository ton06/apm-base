---
name: diagnosticar-bug
description: "Diagnostica bugs difíceis, falhas intermitentes e regressões de desempenho com um método disciplinado: um ciclo de reprodução rápido, redução do caso, hipóteses testáveis, instrumentação e correção com teste de regressão. Use quando o usuário relatar algo quebrado, lançando erro, falhando, lento ou instável, ou pedir para depurar ou diagnosticar."
---

# Diagnosticar bug

A regra que guia tudo: **sem um jeito rápido de reproduzir, não há diagnóstico, só palpite.**

## 1. Construa o ciclo de reprodução

Encontre o comando mais curto que mostra o problema e diz, sem ambiguidade, se ele aconteceu: um teste que falha, um `curl`, um script, um benchmark com número. Quanto mais rápido, mais hipóteses você consegue testar.

- Erro: capture a mensagem exata e o primeiro quadro do código do projeto no stack trace.
- Intermitente: rode em laço (`for i in $(seq 100)`) e meça a taxa de falha. Uma correção só vale se a taxa for a zero com folga.
- Desempenho: meça antes de mexer. Defina o número que conta (p95, tempo total, memória) e o valor aceitável.
- Só o usuário consegue reproduzir (hardware, conta, ambiente)? Escreva um script que conduz a pessoa passo a passo e coleta a saída de cada passo, e peça que ela rode.

## 2. Reduza

Corte o que não é necessário para o problema acontecer: dados, passos, módulos, configuração. Um caso mínimo costuma apontar a causa sozinho. `git bisect` com o ciclo de reprodução encontra o commit que introduziu uma regressão.

## 3. Levante hipóteses

Liste de duas a quatro explicações possíveis, cada uma com **a observação que a confirmaria ou descartaria**. Comece pela mais barata de testar, não pela mais provável.

## 4. Instrumente

Teste uma hipótese por vez: logs com marcador único (`[DIAG]`), asserts temporários, um depurador, um profiler. Mude uma coisa e rode o ciclo. Anote o resultado antes de seguir.

Não "conserte para ver se resolve". Uma mudança que faz o sintoma sumir sem que você saiba por quê esconde o bug.

## 5. Corrija

1. Transforme o ciclo de reprodução em um teste automatizado que falha (veja `desenvolver-com-tdd`).
2. Corrija a **causa**, no lugar onde ela nasce. Procure os outros chamadores do código alterado: o mesmo bug pode estar em outro caminho.
3. Rode o teste, a suíte, e o ciclo original.
4. Remova toda a instrumentação temporária (`grep -rn "\[DIAG\]"`).

## Relatório

A causa em uma frase, a evidência que a comprova, a correção, o teste que impede a volta e o que **não** foi verificado.
