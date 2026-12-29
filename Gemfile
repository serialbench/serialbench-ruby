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

gem 'leptris', '1.10.21.0'  # 1.10.21: engine 1.10.21 (C14N long-name buffers, empty-default xmlns, SAX input normalization, internal DTD subsets); gem also carries xpath small wrapper mint (#794), small-doc SAX kind-map memo (#796), gem-namespaced bundle (#797), FFI-only capabilities + SAX parent fixes (#800); 1.10.19: XSLT + scorecard wave, cross-document attach (#784)
gem 'yeptris', '0.6.120.0'  # 0.6.120 line (lockstep with C v0.6.120); native CBOR dump walk + stack-built load sink (yeptris-ruby#514)
gem 'teptris', '0.3.40.0'   # 0.3.40 (engine 0.3.40): strict TOML 1.0 mode, source maps, diagnostics (#249/#250); 0.3.40.0 gem-namespaces the per-minor bundle (teptris-ruby#233)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.58'  # 0.12.58: standalone lutaml-model engine no longer shadowed (#2299), two-row TableBlock KV recursion fix (#468), lutaml-rs ext bump reverted (#2022); 0.12.56: differential corpus across the KV lanes, refuse subclass instances (#1991); 0.12.55: ordered-child residue on the leptris plan lane, render_default on the KV plan wire (#1994)
gem 'moxml', '0.6.86'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); trailing-content detection from the tail on non-strict parses (#852), adapter XPath results no longer assumed document-ordered (#856)
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
