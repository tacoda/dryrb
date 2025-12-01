#!/usr/bin/env ruby
require "dry/configurable"

module MyModule
  extend Dry::Configurable

  setting :adapter
end

class MyClass
  extend Dry::Configurable

  setting :adapter
end

MyModule.config.adapter = :http
MyModule.config.adapter # => :http

MyClass.config.adapter = :tcp
MyClass.config.adapter # => :tcp

# class App
#   extend Dry::Configurable
#
#   # Pass a block for nested configuration (works to any depth)
#   setting :database do
#     # Can pass a default value
#     setting :dsn, default: 'sqlite:memory'
#   end
#   # Defaults to nil if no default value is given
#   setting :adapter
#   # Construct values
#   setting :path, default: 'test', constructor: proc { |value| Pathname(value) }
#   # Passing the reader option as true will create attr_reader method for the class
#   setting :pool, default: 5, reader: true
#   # Passing the reader attributes works with nested configuration
#   setting :uploader, reader: true do
#     setting :bucket, default: 'dev'
#   end
# end
#
# App.config.database.dsn
# # => "sqlite:memory"
#
# App.config.database.dsn = 'jdbc:sqlite:memory'
# App.config.database.dsn
# # => "jdbc:sqlite:memory"
# App.config.adapter
# # => nil
# App.config.path
# # => #<Pathname:test>
# App.pool
# # => 5
# App.uploader.bucket
# # => 'dev'