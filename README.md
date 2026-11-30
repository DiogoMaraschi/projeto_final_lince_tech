# Arquitetura do projeto

## Visão geral

O projeto usa uma organização inspirada em Clean Architecture. A interface recebe as ações da pessoa usuária, os casos de uso coordenam as operações e os repositórios acessam as fontes de dados.

## Organização de pastas

- `entities/`: entidades e modelos de negócio usados pelo aplicativo.
- `modules/`: funcionalidades agrupadas por domínio, como pedidos, produtos e clientes. Cada módulo contém casos de uso, contratos de repositório, implementações e fontes de dados.
- `core/`: recursos compartilhados, como banco de dados, dependências, formatadores e utilitários.
- `ui/`: telas, widgets e controllers que gerenciam o estado apresentado na interface.
- `l10n/`: textos traduzidos do aplicativo.

## Responsabilidades

### Interface (`ui/`)

Apresenta os dados, recebe interações e observa o estado dos controllers. Não deve executar consultas SQL diretamente.

### Controllers

Preparam os dados para a interface, chamam casos de uso e notificam a tela quando o estado muda. Também guardam estados de apresentação, como carregamento e falha atual.

### Casos de uso (`modules/<feature>/usecases/`)

Representam operações da aplicação, como criar um pedido ou buscar os dados necessários para editá-lo. Aplicam verificações de negócio que pertencem à operação.

### Repositórios

Definem como os dados são consultados e salvos. A interface do repositório fica junto ao módulo; a implementação escolhe a fonte de dados e transforma falhas técnicas em resultados esperados pelo módulo.

### Fontes de dados (`datasources/`)

Acessam serviços externos ou recursos concretos, como SQLite e APIs.

## Fluxo de uma operação

Exemplo: salvar um pedido.

1. A tela chama um método do `OrderDetailsController`.
2. O controller monta os dados do pedido e chama o caso de uso.
3. O caso de uso verifica as regras necessárias e chama o repositório.
4. O repositório salva o pedido e seus itens no SQLite.
5. O resultado retorna ao controller, que atualiza o estado e notifica a tela.
6. A interface mostra o sucesso ou a falha correspondente.

## Tratamento de falhas

Falhas esperadas da operação são representadas por `Either`, usando tipos de falha do módulo. O controller transforma essas falhas em estado para a interface; a tela escolhe a mensagem localizada a exibir. Exceções técnicas devem ser capturadas onde possam ser tratadas ou convertidas em uma falha adequada.

## Dependências

A interface depende dos controllers e dos casos de uso. Os casos de uso dependem dos contratos dos repositórios. As implementações dos repositórios dependem das fontes de dados. A camada de domínio não deve depender de widgets ou de `BuildContext`.