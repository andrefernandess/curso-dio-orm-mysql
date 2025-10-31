require 'json'
require 'byebug'
require_relative '../infra/db'

module ORM
  module DIO
    class << self
      def tabela(obj)
        obj.to_s.split("::").last.downcase + "s"
      end
    end

    def self.included(base)
      base.extend(MetodosClasse)
      base.include(MetodosInstancia)

      base.class_variable_set(:@@nome_tabela, DIO::tabela(base)) unless base.class_variable_defined?(:@@nome_tabela)

      tabela = base.class_variable_get(:@@nome_tabela)
      
      dados_tabela = Infra::Db.new.execute("DESC #{tabela}")

      atributos = dados_tabela.map { |dado| dado['Field'] }

      atributos.each do |atributo|
        base.define_method("#{atributo}=") do |value|
          instance_variable_set("@#{atributo}", value)
        end

        base.define_method("#{atributo}") do
          instance_variable_get("@#{atributo}")
        end
      end
    end

    module MetodosClasse
      def todos
        self.class_variable_set(:@@nome_tabela, DIO::tabela(self)) unless self.class_variable_defined?(:@@nome_tabela)
        tabela = self.class_variable_get(:@@nome_tabela)

        dados = Infra::Db.new.execute("SELECT * FROM #{ tabela }")
        clientes = []
        dados.each do |dado|
          cliente = self.new
          dado.each do |chave, valor|
            cliente.send("#{chave}=", valor)
          end
          clientes << cliente
        end
        clientes
      end
    end

    module MetodosInstancia
      def incluir
        self.class.class_variable_set(:@@nome_tabela, DIO::tabela(self.class)) unless self.class.class_variable_defined?(:@@nome_tabela)
        tabela = self.class.class_variable_get(:@@nome_tabela)

        colunas = []
        self.methods.each do |method|
          if method.to_s.end_with?("=")
            key = method.to_s.chomp("=")
            colunas << key if key.scan(/id|\=|\!|\?/).empty?
          end
        end

        sql = "insert into #{tabela}(#{colunas.join(", ")})values(#{colunas.map{|c| "?"}.join(", ")})"
        params = []
        colunas.each do |coluna|
          params << self.instance_variable_get("@#{coluna}")
        end
       
        Infra::Db.new.execute(sql, params)
      end
    end
  end
end