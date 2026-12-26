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

gem 'leptris', '1.10.12.0'  # 1.10.12: Ruby 4.1 native bundle (leptris-ruby#755) + 1.10 line faces
gem 'yeptris', '0.6.119.4'  # 0.6.119 line (lockstep with C v0.6.119); .4 ships native_4_1 (yeptris-ruby#502)
gem 'teptris', '0.3.39.4'  # 0.3.39 line (engine 0.3.39); .4 ships native_4_1 (teptris-ruby#219)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.49'  # 0.12.49: the darwin Ruby 4.1 native fix (lutaml#1944) — earlier 4.1 bundles import impl_* undefined
gem 'moxml', '0.6.75'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins)
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
