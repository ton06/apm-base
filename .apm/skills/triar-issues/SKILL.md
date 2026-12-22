---
name: triar-issues
description: "Faz a triagem de issues e PRs do issue tracker: classifica em bug ou melhoria, reproduz o relato, pede informação que falta, e prepara a issue para um agente ou uma pessoa implementar, com um briefing autossuficiente. Use quando o usuário quiser triar issues, revisar a fila de entrada, ou preparar uma issue para implementação."
---

# Triar issues

Use o issue tracker e os rótulos definidos por `configurar-repositorio` (seção `## Configuração das skills`, carregada no contexto como instruction). Sem configuração, sugira rodar `configurar-repositorio` antes.

## Estados

Cada issue tem **um** rótulo de tipo e **um** rótulo de estado:

- Tipo: `bug` ou `melhoria`.
- Estado:
  - `triagem`: chegou e ainda não foi avaliada;
  - `precisa-de-info`: aguardando quem abriu;
  - `pronta-para-agente`: tem briefing completo e pode ser implementada por um agente sem supervisão;
  - `pronta-para-humano`: pronta, mas exige julgamento, acesso ou decisão que um agente não tem;
  - `nao-sera-feita`: fechada, com o motivo.

Os nomes reais dos rótulos podem ser outros; use o mapeamento da configuração.

## Para cada issue

1. **Leia** a issue, os comentários e as issues ligadas.
2. **Verifique a alegação.** Bug: tente reproduzir com os passos do relato e diga o resultado (reproduzido, com o caminho no código; não reproduzido; passos insuficientes). PR: rode os testes e confirme que o diff faz o que diz.
3. **Decida o estado:**
   - Falta informação: escreva perguntas **específicas** ("qual versão do app?", "o erro aparece com outro cartão?"), nunca "forneça mais detalhes", e mude para `precisa-de-info`.
   - Fora do escopo do produto: proponha `nao-sera-feita` com o motivo, para o mantenedor confirmar.
   - Pedido vago mas válido: chame `sabatinar` com o mantenedor para dar forma.
   - Pronto: escreva o briefing.
4. **Mostre o que vai fazer** (rótulos, comentário, fechamento) e só aplique depois da confirmação. Se o mantenedor já disse o estado ("passa a #42 para pronta-para-agente"), aplique direto.

## Briefing

Comentário na issue, autossuficiente: quem implementar não deve precisar ler o resto da conversa.

```markdown
## Briefing

**Objetivo:** <o comportamento esperado, em uma frase>

**Contexto:** <o que já foi verificado, com caminhos de arquivo>

**Critérios de aceite:**
- [ ] <comportamento verificável>

**Fora do escopo:** <o que não fazer>

**Pistas:** <onde começar, testes parecidos, armadilhas conhecidas>
```

Se a issue for grande demais para um PR, sugira transformá-la em funcionalidade com `definir-funcionalidade`.
