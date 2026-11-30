# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

# Platform-specific dependencies
# nokogiri and libxml-ruby fail to compile on Windows ARM due to libxml2
# compilation issues, but work on other platforms
unless Gem.win_platform? && RUBY_PLATFORM.include?('aarch64')
  gem 'nokogiri'
  gem 'libxml-ruby'
end

gem 'leptris', '1.9.455.0'  # 1.9.455 releases the plan-walk arena chunks (leptris#2246): the 1.9.44x line leaked ~2.4MB/cycle and OOM-killed the xml CI legs; probe plateaus on .455
gem 'yeptris', '0.6.96.0'   # JSON/CBOR load/dump + json/yaml Descriptor faces; 0.6.9x line (tape+plan parity with the rs crate)
gem 'teptris', '0.3.33.1'   # 0.3.3x line; schema validation exposed (compile_schema/schema_validate)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml-model', '~> 0.8'
gem 'moxml'                 # lutaml unified XML API; prices the abstraction layer over its default leptris backend
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
