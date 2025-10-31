# 🧠 curso-dio-orm-mysql

Este projeto é um **estudo prático de Ruby**, focado em **metaprogramação** e **integração com bancos de dados MySQL**.  
O objetivo é desenvolver um **micro ORM (Object-Relational Mapper)** do zero, capaz de conectar-se ao MySQL, recuperar registros e adicionar novos dados de forma dinâmica.

---

## 🚀 Funcionalidades

- 🔗 Conexão com **MySQL** utilizando **Ruby puro**.  
- 🧩 Mapeamento automático de **tabelas e atributos** do banco para classes Ruby.  
- 📋 **Recuperação de registros:** busca todos os registros de uma tabela como objetos Ruby.  
- ➕ **Inclusão de registros:** adiciona novos registros no banco a partir de instâncias das classes.  

---

## Estrutura do Projeto

orm_mysql/
├── config/           # Configurações do banco de dados
│   └── database.yml
├── infra/            # Infraestrutura de conexão
│   └── db.rb
├── models/           # Modelos de domínio
│   ├── cliente.rb
│   └── fornecedor.rb
├── orm/              # Implementação do micro ORM
│   └── dio.rb
├── dump.sql          # Dump de exemplo do banco
├── Gemfile           # Dependências do projeto
├── init.rb           # Inicializador do projeto
└── README.md         # Este arquivo

## ⚙️ Como usar

1. **Configure o banco de dados**  
   Edite o arquivo `config/database.yml` conforme o seu ambiente MySQL.

2. **Instale as dependências**
   ```bash
    bundle install
3. ** Execute o projeto
   ```bash
    ruby init.rb
