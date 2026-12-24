---
name: definir-constituicao
description: "Cria ou atualiza a constituição do projeto: os princípios inegociáveis e as regras de qualidade que todas as funcionalidades e specs precisam respeitar, mais a lista dos repositórios do sistema, que só orienta. Use no setup do repositório ou quando o usuário quiser mudar um princípio, uma regra de governança ou a lista de repositórios."
---

# Definir a constituição

A constituição é o contrato do time com os agentes. Ela fica em `docs/constituicao.md` e é lida por todas as outras skills do fluxo antes de decidir qualquer coisa. Ela não descreve funcionalidades: descreve como qualquer funcionalidade deve ser construída.

## Passos

1. **Leia o que já existe.** Se `docs/constituicao.md` existir, você está emendando, não criando. Leia também `AGENTS.md`, `CLAUDE.md`, `README.md` e os arquivos de build e CI para descobrir a stack, o estilo de testes e as convenções que o time já pratica. Tudo o que você conseguir descobrir sozinho não vira pergunta.

2. **Sabatine o que falta.** Chame a skill `sabatinar` e cubra, nesta ordem:
   - os princípios (de três a sete), cada um uma regra verificável, não um desejo;
   - os portões de qualidade: o que precisa existir para um PR ser aceito (testes, revisão, documentação, desempenho, acessibilidade);
   - os **repositórios do sistema**: todo repositório que pode receber parte de uma funcionalidade, com nome curto, papel e URL. A lista orienta, não limita: basta o repositório atual, que você preenche sozinho, e outros entram quando aparecerem;
   - quem pode emendar a constituição e como.

3. **Escreva** a partir de [modelos/constituicao.md](modelos/constituicao.md). Cada princípio leva um nome curto, a regra no imperativo e uma linha de motivo. Não deixe marcadores do modelo sem preencher; se algo ficou sem resposta, pergunte.

4. **Versione.** A primeira versão é `1.0.0`. Em uma emenda:
   - **maior**: um princípio removido ou redefinido de forma incompatível;
   - **menor**: um princípio ou uma seção nova;
   - **correção**: texto mais claro, sem mudar o sentido.

   Atualize a data da última emenda e registre a mudança no histórico ao final do arquivo.

5. **Propague.** Procure em `features/` as funcionalidades e specs que citam um princípio alterado e liste para o usuário as que podem ter ficado em desacordo. Não as edite: isso é decisão de quem cuida de cada funcionalidade.

## Concluído quando

- [ ] `docs/constituicao.md` existe, sem marcadores pendentes.
- [ ] A seção `## Repositórios do sistema` lista pelo menos o repositório atual.
- [ ] A versão e a data seguem as regras acima.
- [ ] O usuário viu a lista de funcionalidades afetadas, se houver.
