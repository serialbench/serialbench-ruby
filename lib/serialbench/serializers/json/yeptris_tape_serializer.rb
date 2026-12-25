# frozen_string_literal: true

require_relative 'base_json_serializer'

module Serialbench
  module Serializers
    module Json
      # The columnar tape face (#48): one engine pass, records instead of
      # a tree — the same face the js/rust lanes price as yeptris-tape.
      # The ruby tape exposes bulk `kinds` plus per-record values (no bulk
      # typed-columns read yet — leptris/yeptris-ruby#445); this row is
      # parse + the bulk kinds read, the honest equivalent of the js face's
      # `columns()` until a bulk column face ships.
      class YeptrisTapeSerializer < BaseJsonSerializer
        def name
          'yeptris-tape'
        end

        def parse(json_string)
          require 'yeptris'
          require 'yeptris/json'
          require 'yeptris/json/tape'

          tape = Yeptris::JSON::Tape.parse(json_string)
          kinds = tape.kinds
          count = tape.count
          tape.free
          raise "tape kinds/count disagree: #{kinds.size} vs #{count}" unless kinds.size == count

          count
        end

        def capabilities
          Set.new(%i[dom parse])
        end

        def available?
          return @available if defined?(@available)

          @available = begin
            require 'yeptris'
            require 'yeptris/json'
            require 'yeptris/json/tape'
            # the tape counts its structural slots too (doc / seq_open /
            # close), so the probe asserts the kinds/count agreement the
            # parse below relies on, not a value count
            tape = Yeptris::JSON::Tape.parse('[1,2]')
            kinds = tape.kinds
            count = tape.count
            tape.free
            count == kinds.size && kinds.include?(:int)
          rescue StandardError, LoadError => e
            warn "#{name} unavailable: #{e.class}: #{e.message}"
            false
          end
        end

        def version
          return 'unknown' unless available?

          require 'yeptris'
          Yeptris::VERSION
        end

        def library_require_name
          'yeptris'
        end
      end
    end
  end
end
