# Desafio SQL: Banco de dados Empresa

Projeto com modelagem relacional, operações de CRUD, agrupamento (GROUP BY) e junção (JOIN) em MySQL.

## Estrutura

- **Funcionarios** (`id`, `nome`, `cargo`): chave primária `id`
- **Salarios** (`id`, `funcionario_id`, `salario`, `data_pagamento`): chave primária `id` e chave estrangeira `funcionario_id` referenciando `Funcionarios(id)`

## Conteúdo do script (`empresa.sql`)

1. Criação do banco `Empresa` e das tabelas
2. INSERT de 5 funcionários e seus salários
3. UPDATE do salário de um funcionário
4. DELETE de um funcionário e do respectivo salário
5. SELECT listando funcionários com seus salários
6. GROUP BY com o salário médio por cargo
7. JOIN unindo nome, salário e cargo

## Como executar

1. Instale o MySQL Server e o MySQL Workbench
2. Abra o arquivo `empresa.sql` no Workbench
3. Execute o script (ícone do raio) ou rode os blocos um a um com `Ctrl + Enter`
