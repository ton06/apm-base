---
description: "Rascunha as notas de release com as mudanças desde uma referência do git"
input:
  - ref: "Referência do git para comparar, como v0.1.0 ou HEAD~10"
---

Liste as mudanças entre ${input:ref} e HEAD (`git log ${input:ref}..HEAD` e o diff correspondente) e escreva as notas de release para quem usa o produto.

Agrupe em **Novidades**, **Mudanças**, **Correções** e **Remoções**, omitindo grupos vazios. Cada item diz o efeito para quem usa, em uma linha, com o link da funcionalidade, spec, issue ou PR quando houver. Deixe de fora refatorações e mudanças só internas. Destaque no topo qualquer mudança que quebre compatibilidade, com o que a pessoa precisa fazer.
