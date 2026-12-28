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

gem 'leptris', '1.10.19.0'  # 1.10.19: XSLT + scorecard wave, cross-document attach (#784); 1.10.18: small-document fixed cost, batch-drop RSS (#782); 1.10.16: lazy xpath (#777), XSLT document face (#774); native_4_1 (#755)
gem 'yeptris', '0.6.120.0'  # 0.6.120 line (lockstep with C v0.6.120); native CBOR dump walk + stack-built load sink (yeptris-ruby#514)
gem 'teptris', '0.3.39.5'   # 0.3.39 line (engine 0.3.39); .5 re-cuts native_4_1 on the final 4.1 toolchain (teptris-ruby#219)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.56'  # 0.12.56: differential corpus across the KV lanes, refuse subclass instances (#1991); 0.12.55: ordered-child residue on the leptris plan lane, render_default on the KV plan wire (#1994); 0.12.53: mapped-element namespaces (#1980); 0.12.51: GA 4.1 bundles on rake-compiler-dock 1.13.0 (darwin native fix #1944/#1955)
gem 'moxml', '0.6.84'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); entity-marker re-keying, FFI-only lane parity (0.6.83–0.6.84)
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
