---
name: passar-bastao
description: "Condensa a sessão atual em um documento de passagem de bastão para que outra sessão ou outra pessoa continue o trabalho sem reler a conversa: objetivo, estado, decisões, arquivos, próximos passos e armadilhas. Use quando o usuário pedir um handoff, um resumo para continuar depois, ou quando o contexto estiver perto do limite."
disable-model-invocation: true
---

# Passar o bastão

Grave em `docs/passagens/AAAA-MM-DD-<tema>.md` (ou onde o usuário pedir). Escreva para quem não viu nada da conversa.

```markdown
# Passagem: <tema>

- Data: AAAA-MM-DD
- Branch: <nome>, último commit <hash curto>

## Objetivo

<O que se quer alcançar, em duas frases.>

## Estado

- Feito: <o que está pronto e verificado>
- Em andamento: <o que está pela metade, e em que ponto exato>
- Não começado: <o que falta>

## Decisões

- <decisão>: <motivo>. (Link para spec, ADR ou sabatina, se houver.)

## Arquivos que importam

- `<caminho>`: <papel na tarefa>

## Próximos passos

1. <o próximo passo concreto, com o comando se houver>

## Armadilhas

- <o que deu errado, o que parece certo mas não é, comandos lentos ou perigosos>
```

## Regras

- **Concreto:** caminhos, comandos, nomes de teste, mensagens de erro exatas. Nada de "ajustar o módulo de pagamento".
- **Verificado vs. suposto:** diga o que foi testado e o que só se acredita ser verdade.
- **Aponte, não copie:** se uma spec, sabatina ou ADR já guarda o detalhe, linke.
- **Alterações não commitadas** são listadas com `git status --short`, para que não se percam.
- No fim, mostre o caminho do arquivo e uma frase pronta para abrir a próxima sessão ("Leia docs/passagens/... e continue pelo passo 1").
