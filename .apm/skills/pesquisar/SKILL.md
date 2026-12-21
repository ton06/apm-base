---
name: pesquisar
description: "Investiga uma pergunta em fontes primárias confiáveis (documentação oficial, código-fonte, especificações, changelogs) e registra as descobertas, com citações e links, em um arquivo Markdown no repositório. Use quando o usuário quiser pesquisar um assunto, levantar fatos sobre uma API ou biblioteca, comparar opções técnicas ou delegar leitura a um agente em segundo plano."
---

# Pesquisar

## Passos

1. **Fixe a pergunta.** Escreva a pergunta exata e o que conta como resposta. "Qual biblioteca usar?" vira "qual biblioteca de fila funciona com Postgres, suporta reprocessamento e tem manutenção ativa?".

2. **Vá à fonte primária.** Em ordem de confiança:
   1. o código-fonte e os testes da coisa pesquisada;
   2. a documentação oficial e a especificação, na versão que o projeto usa;
   3. changelogs, issues e discussões do repositório oficial;
   4. só então artigos e respostas de terceiros, sempre confirmados por uma fonte acima.

   Verifique a versão: uma resposta certa para a v2 pode estar errada na v3.

3. **Registre** em `docs/pesquisas/AAAA-MM-DD-<tema>.md` (ou no caminho que quem pediu indicar):

   ```markdown
   # Pesquisa: <pergunta>

   - Data: AAAA-MM-DD
   - Versões consideradas: <biblioteca x.y>

   ## Resposta

   <A resposta em até cinco linhas.>

   ## Evidências

   - <afirmação> — [fonte](url), trecho: "<citação curta>"

   ## Não confirmado

   - <o que não foi possível verificar, e por quê>
   ```

4. **Separe fato de inferência.** Toda afirmação da resposta tem uma evidência. O que você deduziu, sem fonte direta, vai marcado como inferência.

## Em segundo plano

Quando for delegar a um subagente, passe a pergunta, o critério de resposta, as versões e o caminho do arquivo. O subagente devolve só a resposta curta e o caminho; o detalhe fica no arquivo.
