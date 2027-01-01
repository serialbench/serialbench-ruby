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

gem 'leptris', '1.10.38.0'  # 1.10.38: engine 1.10.38 (streaming XSLT 3.0 S4-S6 #2691/#2710/#2711; schema-aware XSLT 3.0 S4/S5; XSLT extensions/transform-scoped function hooks #2693/#863); 1.10.37: XSLT 2.0 xsl:function #2703/#2708, fn:serialize fixes; 1.10.35: XSLT ext functions, streaming + schema-aware S0-S2
gem 'yeptris', '0.6.127.0'  # 0.6.127 line (lockstep with C v0.6.127): JSON tape-write 1.37x/1.31x medium/large + 1.40x small and CBOR parse 1.21-1.35x (#2014), JSON parse SIMD; ruby: native bundles for Ruby 3.2 (9 envs), Init_native preemption fix (#550), CBOR dump 1.33-1.35x, GC-window/compaction fix (#549/#544), TOML/JMESPath faces (#547); 0.6.125/126: JSON5 parse face, CBOR diagnostic notation, msgpack timestamp helpers, non-finite emit fix
gem 'teptris', '0.3.43.0'   # 0.3.43 (engine 0.3.43): teptris_parse_diagnostics line/BOL cursor cache — 350 KB many-error input 2 s -> 3.2 ms (#271); 0.3.42: Document#get + engine path lookup, CST renameKey/remove-table, strict validate (#259-#261); 0.3.42.1 ruby: key-cache sizing / inline parse under GVL below 4 KB (#252)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.84'  # 0.12.84: kv partition keyed mappings with when_attribute (#2154), XML plan serialization for delegated model instances (#2156), LML v2 mappings.rdf exporter (#2153), native XML plan lane through the Magnus bridge (#2147)
gem 'moxml', '0.6.98'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); 0.6.98: XSD 1.1 facade validation gaps closed (pass 2 #999; CTA static errors, openContent, all extension, wildcard union, union restrictions #1000); 0.6.97: Moxml.capabilities runtime capability report (#971), migration guides/evidence dashboard/governance docs
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
