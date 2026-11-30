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

gem 'leptris', '1.9.385.0'  # INTERIM (leptris#2265): 1.9.44x-456 kill the linux/windows xml legs (second issue beyond the fixed #2246 arena leak; 1.9.385 passes 44-46/46 twice). Zero faces lost — re-pin on the fix.
gem 'yeptris', '0.6.99.0'   # 0.6.9x line: tape/plan parity + the #1770 cbor conversion fix (native wire routes)
gem 'teptris', '0.3.33.1'   # 0.3.3x line; schema validation exposed (compile_schema/schema_validate)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml-model', '~> 0.8'
gem 'moxml', '0.6.29'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins)
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
