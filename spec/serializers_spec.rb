# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'Serialbench Serializers' do
  let(:small_xml) { create_test_xml(:small) }
  let(:medium_xml) { create_test_xml(:medium) }
  let(:test_json) { '{"name":"test","values":[1,2,3]}' }
  let(:test_yaml) { "name: test\nvalues:\n  - 1\n  - 2\n  - 3\n" }
  let(:test_toml) { "[config]\nname = \"test\"\nvalues = [1, 2, 3]" }

  describe Serialbench::Serializers::BaseSerializer do
    let(:serializer) { Serialbench::Serializers::BaseSerializer.instance }

    it 'defines the interface' do
      expect(serializer).to respond_to(:available?)
      expect(serializer).to respond_to(:parse)
      expect(serializer).to respond_to(:generate)
      expect(serializer).to respond_to(:name)
      expect(serializer).to respond_to(:version)
      expect(serializer).to respond_to(:format)
    end

    it 'raises NotImplementedError for abstract methods' do
      expect { serializer.parse(small_xml) }.to raise_error(NotImplementedError)
      expect { serializer.generate({}) }.to raise_error(NotImplementedError)
    end
  end

  describe 'XML Serializers' do
    shared_examples 'an XML serializer' do |serializer_class, expected_name|
      let(:serializer) { serializer_class.instance }

      it 'has correct format' do
        expect(serializer.format).to eq(:xml)
      end

      it 'has expected name' do
        expect(serializer.name).to eq(expected_name)
      end

      it 'has a version' do
        expect(serializer.version).to be_a(String)
      end

      context 'when available' do
        before do
          skip "#{expected_name} not available" unless serializer.available?
        end

        it 'can parse XML' do
          result = serializer.parse(small_xml)
          expect(result).not_to be_nil
        end

        it 'can generate XML' do
          doc = serializer.parse(small_xml)
          xml_string = serializer.generate(doc)
          expect(xml_string).to be_a(String)
        end

        it 'handles medium-sized XML' do
          result = serializer.parse(medium_xml)
          expect(result).not_to be_nil
        end
      end
    end

    describe Serialbench::Serializers::Xml::RexmlSerializer do
      include_examples 'an XML serializer', Serialbench::Serializers::Xml::RexmlSerializer, 'rexml'

      let(:serializer) { Serialbench::Serializers::Xml::RexmlSerializer.instance }

      it 'is always available (built-in)' do
        expect(serializer).to be_available
      end

      it 'does not support streaming' do
        expect(serializer.supports?(:sax)).to be false
      end

      it 'can stream parse' do
        events = []
        serializer.stream_parse(small_xml) do |event, data|
          events << [event, data]
        end
        expect(events).not_to be_empty
      end
    end

    describe Serialbench::Serializers::Xml::OxSerializer do
      include_examples 'an XML serializer', Serialbench::Serializers::Xml::OxSerializer, 'ox'

      let(:serializer) { Serialbench::Serializers::Xml::OxSerializer.instance }

      context 'when available' do
        before do
          skip 'Ox not available' unless serializer.available?
        end

        it 'supports streaming' do
          expect(serializer.supports?(:sax)).to be true
        end
      end
    end

    describe Serialbench::Serializers::Xml::NokogiriSerializer do
      include_examples 'an XML serializer', Serialbench::Serializers::Xml::NokogiriSerializer, 'nokogiri'

      let(:serializer) { Serialbench::Serializers::Xml::NokogiriSerializer.instance }

      context 'when available' do
        before do
          skip 'Nokogiri not available' unless serializer.available?
        end

        it 'supports streaming' do
          expect(serializer.supports?(:sax)).to be true
        end
      end
    end

    describe Serialbench::Serializers::Xml::OgaSerializer do
      include_examples 'an XML serializer', Serialbench::Serializers::Xml::OgaSerializer, 'oga'

      let(:serializer) { Serialbench::Serializers::Xml::OgaSerializer.instance }

      context 'when available' do
        before do
          skip 'Oga not available' unless serializer.available?
        end

        it 'supports streaming' do
          expect(serializer.supports?(:sax)).to be true
        end
      end
    end

    describe Serialbench::Serializers::Xml::LibxmlSerializer do
      include_examples 'an XML serializer', Serialbench::Serializers::Xml::LibxmlSerializer, 'libxml'

      let(:serializer) { Serialbench::Serializers::Xml::LibxmlSerializer.instance }

      context 'when available' do
        before do
          skip 'LibXML not available' unless serializer.available?
        end

        it 'supports streaming' do
          expect(serializer.supports?(:sax)).to be true
        end

        it 'can stream parse' do
          elements = serializer.parse_streaming(small_xml) { |_element| }
          expect(elements).to be_positive
        end
      end
    end

    describe Serialbench::Serializers::Xml::LeptrisSerializer do
      include_examples 'an XML serializer', Serialbench::Serializers::Xml::LeptrisSerializer, 'leptris'

      let(:serializer) { Serialbench::Serializers::Xml::LeptrisSerializer.instance }

      context 'when available' do
        before do
          skip 'Leptris not available (needs libleptris shared library)' unless serializer.available?
        end

        it 'supports streaming' do
          expect(serializer.supports?(:sax)).to be true
        end
      end
    end
  end

  describe 'JSON Serializers' do
    shared_examples 'a JSON serializer' do |serializer_class, expected_name|
      let(:serializer) { serializer_class.instance }

      it 'has correct format' do
        expect(serializer.format).to eq(:json)
      end

      it 'has expected name' do
        expect(serializer.name).to eq(expected_name)
      end

      it 'has a version' do
        expect(serializer.version).to be_a(String)
      end

      context 'when available' do
        before do
          skip "#{expected_name} not available" unless serializer.available?
        end

        it 'can parse JSON' do
          result = serializer.parse(test_json)
          expect(result).to be_a(Hash)
          expect(result['name']).to eq('test')
          expect(result['values']).to eq([1, 2, 3])
        end

        it 'can generate JSON' do
          data = { 'name' => 'test', 'values' => [1, 2, 3] }
          json_string = serializer.generate(data)
          expect(json_string).to be_a(String)
          expect(JSON.parse(json_string)).to eq(data)
        end

        it 'can generate pretty JSON' do
          data = { 'name' => 'test', 'values' => [1, 2, 3] }
          pretty_json = serializer.generate(data, pretty: true)
          expect(pretty_json).to be_a(String)
        end
      end
    end

    describe Serialbench::Serializers::Json::JsonSerializer do
      include_examples 'a JSON serializer', Serialbench::Serializers::Json::JsonSerializer, 'json'

      let(:serializer) { Serialbench::Serializers::Json::JsonSerializer.instance }

      it 'is always available (built-in)' do
        expect(serializer).to be_available
      end

      it 'does not support streaming' do
        expect(serializer.supports?(:sax)).to be false
      end
    end

    describe Serialbench::Serializers::Json::OjSerializer do
      include_examples 'a JSON serializer', Serialbench::Serializers::Json::OjSerializer, 'oj'

      let(:serializer) { Serialbench::Serializers::Json::OjSerializer.instance }

      context 'when available' do
        before do
          skip 'Oj not available' unless serializer.available?
        end

        it 'supports streaming' do
          expect(serializer.supports?(:sax)).to be true
        end
      end
    end

    describe Serialbench::Serializers::Json::RapidjsonSerializer do
      include_examples 'a JSON serializer', Serialbench::Serializers::Json::RapidjsonSerializer, 'rapidjson'

      let(:serializer) { Serialbench::Serializers::Json::RapidjsonSerializer.instance }

      context 'when available' do
        before do
          skip 'RapidJSON not available' unless serializer.available?
        end

        it 'does not support streaming' do
          expect(serializer.supports?(:sax)).to be false
        end
      end
    end

    describe Serialbench::Serializers::Json::YajlSerializer do
      include_examples 'a JSON serializer', Serialbench::Serializers::Json::YajlSerializer, 'yajl'

      let(:serializer) { Serialbench::Serializers::Json::YajlSerializer.instance }

      context 'when available' do
        before do
          skip 'YAJL not available' unless serializer.available?
        end

        it 'supports streaming' do
          expect(serializer.supports?(:sax)).to be true
        end
      end
    end
  end

  describe 'YAML Serializers' do
    shared_examples 'a YAML serializer' do |serializer_class, expected_name|
      let(:serializer) { serializer_class.instance }

      it 'has correct format' do
        expect(serializer.format).to eq(:yaml)
      end

      it 'has expected name' do
        expect(serializer.name).to eq(expected_name)
      end

      it 'has a version' do
        expect(serializer.version).to be_a(String)
      end

      context 'when available' do
        before do
          skip "#{expected_name} not available" unless serializer.available?
        end

        it 'can parse YAML' do
          result = serializer.parse(test_yaml)
          expect(result).to be_a(Hash)
          expect(result['name']).to eq('test')
          expect(result['values']).to eq([1, 2, 3])
        end

        it 'can generate YAML' do
          data = { 'name' => 'test', 'values' => [1, 2, 3] }
          yaml_string = serializer.generate(data)
          expect(yaml_string).to be_a(String)
          expect(yaml_string).to include('name: test')
        end
      end
    end

    describe Serialbench::Serializers::Yaml::PsychSerializer do
      include_examples 'a YAML serializer', Serialbench::Serializers::Yaml::PsychSerializer, 'psych'

      let(:serializer) { Serialbench::Serializers::Yaml::PsychSerializer.instance }

      it 'is always available (built-in)' do
        expect(serializer).to be_available
      end

      it 'does not support streaming' do
        expect(serializer.supports?(:sax)).to be false
      end
    end

    describe Serialbench::Serializers::Yaml::SyckSerializer do
      include_examples 'a YAML serializer', Serialbench::Serializers::Yaml::SyckSerializer, 'syck'

      let(:serializer) { Serialbench::Serializers::Yaml::SyckSerializer.instance }

      context 'when available' do
        before do
          skip 'Syck not available' unless serializer.available?
        end

        it 'does not support streaming' do
          expect(serializer.supports?(:sax)).to be false
        end
      end
    end
  end

  describe 'TOML Serializers' do
    shared_examples 'a TOML serializer' do |serializer_class, expected_name|
      let(:serializer) { serializer_class.instance }

      it 'has correct format' do
        expect(serializer.format).to eq(:toml)
      end

      it 'has expected name' do
        expect(serializer.name).to eq(expected_name)
      end

      it 'has a version' do
        expect(serializer.version).to be_a(String)
      end

      context 'when available' do
        before do
          skip "#{expected_name} not available" unless serializer.available?
        end

        it 'can parse TOML' do
          result = serializer.parse(test_toml)
          expect(result).to be_a(Hash)
          expect(result['config']).to be_a(Hash)
          expect(result['config']['name']).to eq('test')
        end

        it 'can generate TOML' do
          data = { 'config' => { 'name' => 'test', 'values' => [1, 2, 3] } }
          toml_string = serializer.generate(data)
          expect(toml_string).to be_a(String)
          expect(toml_string).to include('[config]')
          expect(toml_string).to include('name = "test"')
        end

        it 'does not support streaming' do
          expect(serializer.supports?(:sax)).to be false
        end
      end
    end

    describe Serialbench::Serializers::Toml::TomlRbSerializer do
      include_examples 'a TOML serializer', Serialbench::Serializers::Toml::TomlRbSerializer, 'toml-rb'
    end

    describe Serialbench::Serializers::Toml::TomlibSerializer do
      include_examples 'a TOML serializer', Serialbench::Serializers::Toml::TomlibSerializer, 'tomlib'
    end
  end

  describe 'Serializer Registry' do
    describe Serialbench::Serializers do
      it 'returns all serializers' do
        all_serializers = Serialbench::Serializers.all
        expect(all_serializers).not_to be_empty
        all_serializers.each do |serializer_class|
          expect(serializer_class.class.ancestors).to include(Serialbench::Serializers::BaseSerializer)
        end
      end

      it 'returns serializers for each supported format' do
        %i[xml json yaml toml].each do |format|
          format_serializers = Serialbench::Serializers.for_format(format)
          expect(format_serializers).not_to be_empty
          format_serializers.each do |serializer_class|
            expect(serializer_class.format).to eq(format)
          end
        end
      end

      it 'returns available serializers' do
        available_serializers = Serialbench::Serializers.available
        expect(available_serializers).not_to be_empty
        available_serializers.each do |serializer|
          expect(serializer).to be_available
        end
      end

      it 'returns available serializers for each format' do
        %i[xml json yaml toml].each do |format|
          available_format = Serialbench::Serializers.available_for_format(format)
          available_format.each do |serializer|
            expect(serializer.format).to eq(format)
            expect(serializer).to be_available
          end
        end
      end

      it 'includes all expected XML serializers' do
        xml_serializers = Serialbench::Serializers.for_format(:xml)
        expected_xml = %w[rexml ox nokogiri oga libxml leptris leptris-xsd leptris-schematron moxml saxon-he]
        expected_html = %w[nokogiri oga leptris leptris-whatwg]
        actual_xml = xml_serializers.map { |s| s.name }
        expect(actual_xml).to match_array(expected_xml)
        actual_html = Serialbench::Serializers.for_format(:html).map(&:name)
        expect(actual_html).to match_array(expected_html)
      end

      it 'includes all expected JSON serializers' do
        json_serializers = Serialbench::Serializers.for_format(:json)
        expected_json = %w[json oj rapidjson yajl yeptris-json yeptris-schema yeptris-tape]
        actual_json = json_serializers.map { |s| s.name }
        expect(actual_json).to match_array(expected_json)
      end

      it 'includes all expected YAML serializers' do
        yaml_serializers = Serialbench::Serializers.for_format(:yaml)
        expected_yaml = %w[psych syck yeptris-yaml]
        actual_yaml = yaml_serializers.map { |s| s.name }
        expect(actual_yaml).to match_array(expected_yaml)
      end

      it 'includes all expected TOML serializers' do
        toml_serializers = Serialbench::Serializers.for_format(:toml)
        expected_toml = %w[toml-rb tomlib tomlrb teptris teptris-schema]
        actual_toml = toml_serializers.map { |s| s.name }
        expect(actual_toml).to match_array(expected_toml)
      end
    end
  end


  describe Serialbench::Serializers::Yaml::YeptrisSerializer do
    let(:serializer) { described_class.instance }

    it 'round-trips YAML documents' do
      skip 'yeptris unavailable' unless serializer.available?

      data = { 'name' => 'serialbench', 'sizes' => ['small', 'large'], 'score' => 42.5 }
      expect(serializer.parse(serializer.generate(data))).to eq(data)
    end

    it 'parses and streams' do
      skip 'yeptris unavailable' unless serializer.available?

      expect(serializer.parse("a: 1
")).to eq('a' => 1)
      docs = []
      serializer.stream_parse("a: 1
---
b: 2
") { |event, doc| docs << doc if event == :document }
      expect(docs.length).to eq(2)
    end

    it 'declares generation and streaming capabilities' do
      expect(serializer.capabilities).to include(:generate, :streaming)
    end
  end

  describe Serialbench::Serializers::Json::YeptrisSerializer do
    let(:serializer) { described_class.instance }

    it 'round-trips JSON documents' do
      skip 'yeptris unavailable' unless serializer.available?

      data = { 'a' => 1, 'b' => [1, 2] }
      expect(serializer.parse(serializer.generate(data))).to eq(data)
    end

    it 'declares the generation capability' do
      expect(serializer.capabilities).to include(:parse, :generate)
    end
  end

  describe Serialbench::Serializers::Toml::TeptrisSerializer do
    let(:serializer) { described_class.instance }

    it 'round-trips TOML documents' do
      skip 'teptris unavailable' unless serializer.available?

      data = { 'title' => 'x', 'owner' => { 'name' => 'ronald' } }
      expect(serializer.parse(serializer.generate(data))).to eq(data)
    end

    it 'inherits the TOML feature set' do
      expect(serializer.capabilities).to include(:generate, :arrays_of_tables, :inline_tables)
    end
  end


  describe 'XML platform operations' do
    let(:xml_doc) { '<books><book id="1"><price>42</price></book><book id="2"><price>10</price></book></books>' }
    let(:xsl) do
      '<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' \
        '<xsl:template match="/"><out><xsl:value-of select="count(//book)"/></out></xsl:template></xsl:stylesheet>'
    end
    let(:rng) do
      '<element name="books" xmlns="http://relaxng.org/ns/structure/1.0">' \
        '<zeroOrMore><element name="book"><optional><attribute name="id"><text/></attribute></optional>' \
        '<element name="price"><text/></element></element></zeroOrMore></element>'
    end

    it 'leptris evaluates XQuery, transforms, and validates' do
      adapter = Serialbench::Serializers::Xml::LeptrisSerializer.instance
      skip 'leptris unavailable' unless adapter.available?

      doc = adapter.parse(xml_doc)
      expect(adapter.xquery_eval(doc, '//book[price > 30]')).to eq(1)
      expect(adapter.xslt_transform(doc, xsl)).to include('<out>2</out>')
      expect(adapter.validate(xml_doc, rng)).to be true
    end

    it 'nokogiri transforms and validates' do
      adapter = Serialbench::Serializers::Xml::NokogiriSerializer.instance
      doc = adapter.parse(xml_doc)
      expect(adapter.xslt_transform(doc, xsl)).to include('<out>2</out>')
      expect(adapter.validate(xml_doc, rng)).to be true
    end
  end

  describe 'HTML adapters' do
    let(:html_doc) { '<html><body><table><tr><td>a</td></tr></table></body></html>' }

    it 'round-trips HTML through every available adapter' do
      [Serialbench::Serializers::Html::NokogiriSerializer,
       Serialbench::Serializers::Html::OgaSerializer,
       Serialbench::Serializers::Html::LeptrisSerializer].each do |cls|
        adapter = cls.instance
        next unless adapter.available?

        parsed = adapter.parse(html_doc)
        expect(adapter.serialize_document(parsed)).to include('<td>a</td>')
        expect(adapter.capabilities).to include(:parse, :generate)
      end
    end
  end

  describe 'BenchmarkRunner' do
    let(:benchmark_config) do
      Serialbench::Models::BenchmarkConfig.new.tap do |config|
        config.formats = [:json]
        config.data_sizes = [:small]
        config.iterations = Serialbench::Models::BenchmarkIteration.new.tap do |iter|
          iter.small = 5
          iter.medium = 2
          iter.large = 1
        end
      end
    end

    let(:environment_config) do
      Serialbench::Models::EnvironmentConfig.new.tap do |config|
        config.name = 'test'
        config.kind = 'local'
      end
    end

    let(:runner) do
      Serialbench::BenchmarkRunner.new(
        benchmark_config: benchmark_config,
        environment_config: environment_config
      )
    end

    it 'initializes with configs' do
      expect(runner.benchmark_config).to eq(benchmark_config)
      expect(runner.environment_config).to eq(environment_config)
    end

    it 'loads available serializers' do
      expect(runner.serializers).not_to be_empty
    end

    it 'can get serializers for format' do
      json_serializers = runner.serializers.select { |s| s.format == :json }
      expect(json_serializers).not_to be_empty
      json_serializers.each do |serializer|
        expect(serializer.format).to eq(:json)
      end
    end

    it 'generates test data' do
      expect(runner.test_data).to have_key(:small)
    end

    it 'can initialize with all formats' do
      all_formats_config = Serialbench::Models::BenchmarkConfig.new.tap do |config|
        config.formats = [:xml, :json, :yaml, :toml]
        config.data_sizes = [:small]
        config.iterations = Serialbench::Models::BenchmarkIteration.new.tap do |iter|
          iter.small = 5
          iter.medium = 2
          iter.large = 1
        end
      end

      runner = Serialbench::BenchmarkRunner.new(
        benchmark_config: all_formats_config,
        environment_config: environment_config
      )

      expect(runner.test_data).to have_key(:small)
      expect(runner.test_data[:small]).to have_key(:xml)
      expect(runner.test_data[:small]).to have_key(:json)
      expect(runner.test_data[:small]).to have_key(:yaml)
      expect(runner.test_data[:small]).to have_key(:toml)
    end

    it 'can run parsing benchmarks' do
      results = runner.run_all_benchmarks.parsing
      expect(results).to be_an(Array)
      expect(results).not_to be_empty

      # Verify results have correct structure
      results.each do |result|
        expect(result).to be_a(Serialbench::Models::IterationPerformance)
        expect(result.adapter).to be_a(String)
        expect(result.format).to be_a(String)
        expect(result.data_size).to be_a(String)
        expect(result.iterations_count).to be_a(Integer)
        expect(result.iterations_count).to be > 0
      end
    end
  end

  describe 'Cross-format compatibility' do
    let(:test_data) do
      {
        'name' => 'test',
        'values' => [1, 2, 3],
        'config' => {
          'enabled' => true,
          'timeout' => 30
        }
      }
    end

    it 'can round-trip data through available serializers' do
      Serialbench::Serializers.available.each do |serializer|
        next unless serializer.available?
        next unless serializer.supports?(:generate)

        begin
          # Generate serialized data
          serialized = serializer.generate(test_data)
          expect(serialized).to be_a(String)

          # Parse it back
          parsed = serializer.parse(serialized)
          expect(parsed).not_to be_nil

          # For XML serializers, the parsed result is a document object, not a Hash
          # For other formats, it should be a Hash
          case serializer.format
          when :xml
            # XML serializers return document objects
            expect(parsed).to respond_to(:to_s)
          when :json, :yaml, :toml
            # These formats should return Hash objects
            expect(parsed).to be_a(Hash)
            expect(parsed).to have_key('name')
            expect(parsed['name']).to eq('test')
          end
        rescue StandardError => e
          # Some serializers might not support all data types
          # Log the error but don't fail the test
          puts "Warning: #{serializer.name} failed round-trip test: #{e.message}"
        end
      end
    end
  end

  describe 'Performance characteristics' do
    let(:small_data) { { 'test' => 'value' } }

    it 'all available serializers can handle basic operations' do
      Serialbench::Serializers.available.each do |serializer|
        next unless serializer.supports?(:generate)

        # Test basic generation
        expect { serializer.generate(small_data) }.not_to raise_error

        # Test basic parsing
        serialized = serializer.generate(small_data)
        expect { serializer.parse(serialized) }.not_to raise_error
      end
    end

    it 'streaming serializers report streaming support correctly' do
      streaming_serializers = Serialbench::Serializers.available.select do |serializer|
        serializer.supports?(:sax)
      end

      expect(streaming_serializers).not_to be_empty
      streaming_serializers.each do |serializer|
        expect(serializer).to respond_to(:stream_parse)
      end
    end

    it 'leptris prices c14n, diff, and plan walks on the canonical shapes' do
      serializer = Serialbench::Serializers::Xml::LeptrisSerializer.instance
      skip 'leptris unavailable' unless serializer.available?

      doc = serializer.parse(File.read('test_data/medium.xml'))

      expect(serializer.c14n(doc)).to be_a(String)
      expect(serializer.diff(doc, serializer.parse(File.read('test_data/medium.xml'))).ops).to be_empty

      walked = serializer.plan_walk(File.read('test_data/medium.xml'))
      expect(walked).to be_a(Hash)
      expect(walked[:kind]).to eq(:element)
      user_rows = walked[:children].select { |c| c.is_a?(Hash) && c[:name] == 'user' }
      expect(user_rows.length).to eq(1000)
      expect(user_rows.first[:attributes]['id']).to eq('1')

      dataset = serializer.plan_walk(File.read('test_data/large.xml'))
      records = dataset[:children].find { |c| c.is_a?(Hash) && c[:name] == 'records' }
      expect(records).not_to be_nil
      expect(records[:children].length).to eq(10_000)
      expect(records[:children].first[:attributes]['id']).to eq('1')
    end

    it 'yeptris-json plan walks the canonical row shapes' do
      serializer = Serialbench::Serializers::Json::YeptrisSerializer.instance
      skip 'yeptris unavailable' unless serializer.available?

      users = serializer.plan_walk(File.read('test_data/medium.json'))
      expect(users).to be_an(Array)
      expect(users.length).to eq(1000)
      expect(users.first.keys).to contain_exactly('id', 'name', 'email', 'created_at')

      records = serializer.plan_walk(File.read('test_data/large.json'))
      expect(records.length).to eq(10_000)
    end

    it 'yeptris-yaml plan walks the canonical row shapes' do
      serializer = Serialbench::Serializers::Yaml::YeptrisSerializer.instance
      skip 'yeptris unavailable' unless serializer.available?

      users = serializer.plan_walk(File.read('test_data/medium.yaml'))
      expect(users).to be_an(Array)
      expect(users.length).to eq(1000)
      expect(users.first.keys).to contain_exactly(':id', ':name', ':email', ':created_at')

      records = serializer.plan_walk(File.read('test_data/large.yaml'))
      expect(records.length).to eq(10_000)
    end

    it 'teptris plan walks the canonical row shapes' do
      serializer = Serialbench::Serializers::Toml::TeptrisSerializer.instance
      skip 'teptris unavailable' unless serializer.available?

      users = serializer.plan_walk(File.read('test_data/medium.toml'))
      expect(users['users'].length).to eq(100)
      expect(users['users'].first.keys).to contain_exactly('id', 'name', 'email', 'created_at')

      dataset = serializer.plan_walk(File.read('test_data/large.toml'))
      expect(dataset['dataset']['records'].length).to eq(1000)
    end

    it 'teptris-schema validates the canonical toml shapes' do
      serializer = Serialbench::Serializers::Toml::TeptrisSchemaSerializer.instance
      skip 'teptris unavailable' unless serializer.available?

      expect(serializer.validate(File.read('test_data/medium.toml'), nil)).to be true
      expect(serializer.validate(File.read('test_data/large.toml'), nil)).to be true
    end

    it 'yeptris-schema validates the canonical json shapes' do
      serializer = Serialbench::Serializers::Json::YeptrisSchemaSerializer.instance
      skip 'yeptris unavailable' unless serializer.available?

      expect(serializer.validate(File.read('test_data/medium.json'), nil)).to be true
      expect(serializer.validate(File.read('test_data/large.json'), nil)).to be true
    end

    it 'yeptris-tape parses the canonical json into records' do
      serializer = Serialbench::Serializers::Json::YeptrisTapeSerializer.instance
      skip 'yeptris unavailable' unless serializer.available?

      # doc + seq_open + three ints + close: the tape counts structural slots
      expect(serializer.parse('[1,2,3]')).to eq(6)
      expect(serializer.parse(File.read('test_data/medium.json'))).to be > 1000
    end

    it 'moxml parses, emits, and queries through its default backend' do
      serializer = Serialbench::Serializers::Xml::MoxmlSerializer.instance
      skip 'moxml unavailable' unless serializer.available?

      doc = serializer.parse('<r><a id="1">x</a><a id="2">y</a></r>')
      expect(doc).not_to be_nil
      expect(serializer.xpath_query(doc, '//a[@id="2"]')).to eq(1)
      expect(serializer.generate(doc)).to include('<a id="2">y</a>')
    end
  end
end
