---
name: analisar-consistencia
description: "Analisa em modo somente leitura a consistência entre funcionalidade.md, spec.md, plan.md, tarefas.md e a constituição, e aponta lacunas de cobertura, contradições, ambiguidades e dependências entre repositórios mal definidas, sem alterar arquivos. Use depois de planejar-spec e antes de implementar, ou quando o usuário pedir uma análise de consistência."
---

# Analisar a consistência

Esta skill **não altera arquivos**. Ela entrega um relatório e só corrige algo se o usuário pedir explicitamente, item por item.

## Passos

1. **Localize a spec** pela branch e leia `funcionalidade.md`, `spec.md`, `plan.md`, `tarefas.md`, `contracts/` e `docs/constituicao.md`.

2. **Monte o mapa de cobertura:** cada história (`H`) da funcionalidade que a spec diz cobrir, cada requisito (`R`) e cenário (`A`), e as tarefas (`T`) que os atendem.

3. **Procure problemas:**
   - **cobertura**: requisito sem tarefa; tarefa sem requisito; história citada sem requisito;
   - **contradição**: a spec diz uma coisa e o plano ou as tarefas outra; terminologia diferente para a mesma coisa;
   - **ambiguidade**: requisito sem critério verificável ("rápido", "seguro", "intuitivo"); `[EM ABERTO]` que afeta o plano;
   - **constituição**: decisão do plano que viola um princípio sem justificativa;
   - **entre repositórios**: dependência sem contrato; contrato divergente do da outra spec, quando acessível; status do índice desatualizado;
   - **ordem**: tarefa de implementação antes do seu teste; dependência entre tarefas invertida.

4. **Classifique a gravidade:**
   - **crítica**: viola a constituição ou deixa um requisito sem implementação;
   - **alta**: contradição ou dependência externa sem contrato;
   - **média**: ambiguidade ou terminologia divergente;
   - **baixa**: redação ou ordem que não muda o resultado.

## Relatório

Uma tabela com ID, gravidade, categoria, onde (arquivo e identificador), o problema e a sugestão. No máximo 50 linhas; acima disso, resuma o excedente por categoria. Depois:

- a porcentagem de requisitos com pelo menos uma tarefa;
- o veredito: **pode implementar** (nenhum problema crítico) ou **corrigir antes**;
- a oferta de propor as correções, que só são aplicadas com aprovação.
