# frozen_string_literal: true

require_relative 'base_xml_serializer'

module Serialbench
  module Serializers
    module Xml
      class LibxmlSerializer < BaseXmlSerializer
        def name
          'libxml'
        end

        def parse(xml_string)
          require 'libxml-ruby'
          LibXML::XML::Parser.string(xml_string).parse
        end

        def generate(data)
          require 'libxml-ruby'
          # If data is already a LibXML document, convert to string
          if data.respond_to?(:to_s) && data.class.name.include?('LibXML')
            data.to_s(indent: true)
          else
            # Create a simple XML structure from hash-like data
            doc = LibXML::XML::Document.new
            doc.root = build_xml_from_data(data)
            doc.to_s(indent: true)
          end
        end

        def parse_streaming(xml_string, &block)
          require 'libxml-ruby'

          # The parser invokes every callback unconditionally (the _ns
          # pair, document, comment, error, ...) and only falls back to
          # the legacy element callbacks when the handler defines them,
          # so the handler needs the gem's no-op defaults. The module
          # exists only once the library is loaded, which is after this
          # file's class body ran.
          unless StreamingHandler.include?(LibXML::XML::SaxParser::Callbacks)
            StreamingHandler.include(LibXML::XML::SaxParser::Callbacks)
          end

          handler = StreamingHandler.new(&block)
          parser = LibXML::XML::SaxParser.string(xml_string)
          parser.callbacks = handler
          parser.parse
          handler.elements_processed
        end

        def capabilities
          super | Set.new(%i[xpath stax sax])
        end

        def xpath_query(document, expression)
          document.find(expression).size
        end

        def version
          return 'unknown' unless available?

          require 'libxml-ruby'
          LibXML::XML::VERSION
        end

        def library_require_name
          'libxml-ruby'
        end

        private

        def build_xml_from_data(data, name = 'root')
          require 'libxml-ruby'

          element = LibXML::XML::Node.new(name.to_s)
          case data
          when Hash
            data.each do |key, value|
              child = build_xml_from_data(value, key.to_s)
              element << child
            end
          when Array
            data.each_with_index do |item, index|
              child = build_xml_from_data(item, "item_#{index}")
              element << child
            end
          else
            element.content = data.to_s
          end
          element
        end

        # SAX handler for streaming
        class StreamingHandler
          attr_reader :elements_processed

          def initialize(&block)
            @block = block
            @elements_processed = 0
            @current_element = nil
            @element_stack = []
          end

          def on_start_element(element, attributes)
            @elements_processed += 1
            attrs = Hash[attributes || []]
            @current_element = { name: element, attributes: attrs, children: [], text: '' }
            @element_stack.push(@current_element)
          end

          def on_end_element(_element)
            element_data = @element_stack.pop
            if @element_stack.empty?
              @block&.call(element_data)
            else
              @element_stack.last[:children] << element_data
            end
          end

          def on_characters(chars)
            return if chars.strip.empty?

            @element_stack.last[:text] += chars if @element_stack.any?
          end

          def on_cdata_block(cdata)
            @element_stack.last[:text] += cdata if @element_stack.any?
          end
        end
      end
    end
  end
end
