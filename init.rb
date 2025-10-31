require_relative 'infra/db'
require_relative 'models/cliente'
require_relative 'models/fornecedor'
require 'terminal-table'

cliente = Models::Cliente.new
cliente.nome = "Novo Cliente"
cliente.cpf = Time.now.to_i.to_s

cliente.incluir()

clientes = Models::Cliente.todos

rows = clientes.map do |cliente|
  [cliente.id, cliente.nome, cliente.cpf]
end

table = Terminal::Table.new do |t|
  t.title = "Clientes"
  t.headings = ['ID', 'Nome', 'CPF']
  t.rows = rows
end

puts table

fornecedor = Models::Fornecedor.new
fornecedor.nome = "Novo fornecedor"
fornecedor.cnpj = Time.now.to_i.to_s
fornecedor.telefone = "1234-5678"

fornecedor.incluir()

fornecedores = Models::Fornecedor.todos

rows_fonecedores = fornecedores.map do |fornecedor|
  [fornecedor.id, fornecedor.nome, fornecedor.cnpj, fornecedor.telefone]
end

table_fornecedores = Terminal::Table.new do |t|
  t.title = "Fornecedores"
  t.headings = ['ID', 'Nome', 'CNPJ', 'Telefone']
  t.rows = rows_fonecedores
end

puts table_fornecedores