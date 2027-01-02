# Plano da spec 01: condução como bot

- Spec: [spec.md](spec.md)
- Data: 2027-01-02

## Resumo

Um arquivo novo, só do bot, no material do Orca: o texto para colar, os passos da tela e o que muda no trabalho. O `orca.md` aponta para ele em dois momentos: quando a pessoa pede o bot e quando a conversa já é de um bot. As regras gerais do time não mudam.

## Contexto técnico

- Conteúdo: Markdown, empacotado pelo APM 1.0.1.
- Ferramenta: Orca 1.4.328, com OpenCode 2.5.1.
- Testes: uso real em um Orca descartável, em contêiner, com `gh` falso. O bot é criado pela tela, em um navegador automatizado. Modelo: DeepSeek v4.1 Flash.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: o texto do bot aponta para o agente da condução, sem copiar regra |
| 3. A decisão é do usuário | atende: define quando a resposta em "Needs you" autoriza e impede que a memória autorize |
| 4. Testado em uso | atende: todo cenário roda antes do PR, que diz o que ficou de fora |
| 5. Independente de ferramenta | atende: fica isolado no material do Orca e é opcional |
| 6. Nada sensível no git | atende: varredura antes de cada commit |

## Decisões

- **Arquivo separado, em uma subpasta:** `ferramentas/orca/bot.md`. Alternativa descartada: uma seção no `orca.md`, porque toda condução comum no Orca a carregaria. Também não fica ao lado do `orca.md`, porque a condução lê o começo de todo arquivo dali para reconhecer a ferramenta.
- **Como saber que é um bot:** pela frase com que o Orca abre a conversa dele ("a bot that runs in Orca"). Alternativa descartada: uma variável de ambiente, porque não há uma que o identifique.
- **O texto manda seguir o agente instalado do projeto.** Assim, atualizar o pacote atualiza o bot. Alternativa descartada: colar as regras no bot, que envelheceriam ali.
- **Texto com até 1.000 caracteres**, o limite do Orca para a descrição, e em um parágrafo só.
- **Espaço dos papéis:** no bot, `--worktree "path:<projeto>"`. O `current` do `orca.md` é a pasta do bot, e foi onde a primeira Bia nasceu no teste.
- **"Needs you":** um item por funcionalidade ou correção, reaproveitado a cada parada, com uma pergunta por decisão. Alternativa descartada: um item por pergunta, porque a lista encheria.
- **O que vale como resposta em "Needs you":** só o aviso do remetente de itens do Orca que diz que o dono respondeu. Com o nome de outra pessoa, não autoriza.
- **Memória:** os passos mandam desligar a arrumação automática ("Memory upkeep") e a busca por sugestões ("Look around"). Se uma autorização aparecer na memória mesmo assim, ela não vale, e o bot a remove. Alternativa descartada: só proibir no texto, porque o teste mostrou que a arrumação ignora a proibição.

## Arquivos

- `.apm/skills/conduzir-time/ferramentas/orca/bot.md`: criar.
- `.apm/skills/conduzir-time/ferramentas/orca.md`: alterar. Aponta para o arquivo novo e aceita a resposta dada em "Needs you", que hoje a frase "só vale o que ele escrever nesta conversa" exclui.
- `README.md`: alterar. Como criar, o que o bot faz sozinho e o que não foi testado; sai "e não um bot".
- `apm.lock.yaml`: atualizar.

## Riscos

- **O bot seguir o padrão do Orca**, com um agente só e sem revisão: o A4 e o A5 comparam com a condução comum, em mais de uma rodada.
- **Uma versão nova do Orca mudar a tela ou o texto dele:** os passos citam os nomes dos campos da versão testada, e o README diz qual é.
- **O texto do `orca.md` afetar a condução comum:** o A14 repete o pedido nela.
- **O modelo de teste ser melhor ou pior que o de uso:** o glm-5.3 fica como não testado.
