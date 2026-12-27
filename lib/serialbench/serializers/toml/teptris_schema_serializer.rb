# frozen_string_literal: true

require_relative 'base_toml_serializer'

module Serialbench
  module Serializers
    module Toml
      # Teptris TOML schema validation pricing: one compiled schema per
      # canonical shape (config/users/dataset), then validate the raw
      # bytes per iteration — the py/C contract (parse inside).
      class TeptrisSchemaSerializer < BaseTomlSerializer
        def name
          'teptris-schema'
        end

        def capabilities
          Set.new(%i[validation])
        end

        def available?
          return @available if defined?(@available)

          @available = begin
            require 'teptris'
            require 'teptris/schema'
            Teptris::Schema.compile('{"type":"object"}')
            true
          rescue StandardError, LoadError => e
            warn "#{name} unavailable: #{e.class}: #{e.message}"
            false
          end
        end

        def version
          return 'unknown' unless available?

          require 'teptris'
          Teptris::VERSION
        end

        def validate(toml_string, _schema)
          require 'teptris'
          require 'teptris/schema'

          stem = if toml_string =~ /^\[\[users\]\]/
                   'users'
                 elsif toml_string =~ /^\[dataset\]|^\[\[.*records\]\]/
                   'dataset'
                 else
                   'config'
                 end
          schema = schemas[stem] ||= begin
            path = File.join('test_data', "#{stem}.schema.json")
            raise "missing #{path}" unless File.exist?(path)

            Teptris::Schema.compile(File.read(path))
          end
          schema.valid?(toml_string)
        end

        def library_require_name
          'teptris'
        end

        private

        def schemas
          @schemas ||= {}
        end
      end
    end
  end
end
