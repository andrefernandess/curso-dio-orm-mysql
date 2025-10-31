require 'mysql2'
require 'yaml'
require 'erb'

module Infra
  class Db
    def initialize
      env = ENV['APP_ENV'] || 'dev'
      config_path = File.expand_path('../config/database.yml', __dir__)
      db_config = YAML.load(ERB.new(File.read(config_path)).result)
      config = db_config[env]

      @client = Mysql2::Client.new(
        host: config['host'],
        port: config['port'],
        database: config['database'],
        username: config['username'],
        password: config['pass']
      )
    end

    def execute(sql, params =[])
      begin
        statement = @client.prepare(sql)
        result = statement.execute(*params)
        return result.to_a
      ensure
        statement.close if statement
      end
    end
  end
end