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

gem 'leptris', '1.10.16.1'  # 1.10.16: lazy xpath (#777), XSLT document face (#774), recover-lane diagnostics (#772), dispatch generation (#760); native_4_1 (#755)
gem 'yeptris', '0.6.119.5'  # 0.6.119 line (lockstep with C v0.6.119); .4 native_4_1 (yeptris-ruby#502), .5 re-cut
gem 'teptris', '0.3.39.5'   # 0.3.39 line (engine 0.3.39); .5 re-cuts native_4_1 on the final 4.1 toolchain (teptris-ruby#219)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.51'  # 0.12.51: GA 4.1 bundles on rake-compiler-dock 1.13.0 (darwin native fix #1944/#1955); Xml::Builder prefix resolution (#1977)
gem 'moxml', '0.6.79'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); entity-marker fix, Builder context (#814)
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
