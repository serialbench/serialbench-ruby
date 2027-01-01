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

gem 'leptris', '1.10.35.0'  # 1.10.35: engine 1.10.35 (XSLT 3.0 transform-scoped extension functions #2693/#2695; streaming XSLT 3.0 S0-S2 #2691/#2697; schema-aware XSLT 3.0 S0-S2 #2692/#2698); 1.10.34: XSD token-family whitespace collapse infinite-loop fix #2681, XSD 1.1 assertion conformance restored #2682
gem 'yeptris', '0.6.127.0'  # 0.6.127 line (lockstep with C v0.6.127): JSON tape-write 1.37x/1.31x medium/large + 1.40x small and CBOR parse 1.21-1.35x (#2014), JSON parse SIMD; ruby: native bundles for Ruby 3.2 (9 envs), Init_native preemption fix (#550), CBOR dump 1.33-1.35x, GC-window/compaction fix (#549/#544), TOML/JMESPath faces (#547); 0.6.125/126: JSON5 parse face, CBOR diagnostic notation, msgpack timestamp helpers, non-finite emit fix
gem 'teptris', '0.3.43.0'   # 0.3.43 (engine 0.3.43): teptris_parse_diagnostics line/BOL cursor cache — 350 KB many-error input 2 s -> 3.2 ms (#271); 0.3.42: Document#get + engine path lookup, CST renameKey/remove-table, strict validate (#259-#261); 0.3.42.1 ruby: key-cache sizing / inline parse under GVL below 4 KB (#252)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.82'  # 0.12.82: bundled lutaml-rs crate upgraded to 0.1.11 (#2135); 0.12.74: runtime matrix docs + hot-path fixes (#2083: diagnostics File.read, native KV benchmark)
gem 'moxml', '0.6.98'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); 0.6.98: XSD 1.1 facade validation gaps closed (pass 2 #999; CTA static errors, openContent, all extension, wildcard union, union restrictions #1000); 0.6.97: Moxml.capabilities runtime capability report (#971), migration guides/evidence dashboard/governance docs
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
