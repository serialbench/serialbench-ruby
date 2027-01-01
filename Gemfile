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

gem 'leptris', '1.10.32.0'  # 1.10.32: engine 1.10.32 (serializer fast-walker NUL-terminator written past the buffer #2601); 1.10.31: xml:space="preserve" under LEPTRIS_PARSE_DROP_WS_TEXT #2591
gem 'yeptris', '0.6.127.0'  # 0.6.127 line (lockstep with C v0.6.127): JSON tape-write 1.37x/1.31x medium/large + 1.40x small and CBOR parse 1.21-1.35x (#2014), JSON parse SIMD; ruby: native bundles for Ruby 3.2 (9 envs), Init_native preemption fix (#550), CBOR dump 1.33-1.35x, GC-window/compaction fix (#549/#544), TOML/JMESPath faces (#547); 0.6.125/126: JSON5 parse face, CBOR diagnostic notation, msgpack timestamp helpers, non-finite emit fix
gem 'teptris', '0.3.43.0'   # 0.3.43 (engine 0.3.43): teptris_parse_diagnostics line/BOL cursor cache — 350 KB many-error input 2 s -> 3.2 ms (#271); 0.3.42: Document#get + engine path lookup, CST renameKey/remove-table, strict validate (#259-#261); 0.3.42.1 ruby: key-cache sizing / inline parse under GVL below 4 KB (#252)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.74'  # 0.12.74: runtime matrix docs + hot-path fixes (#2083: diagnostics File.read, native KV benchmark); 0.12.72: profile.json UTF-8 read regardless of locale (#2066); 0.12.70: native KV emission allocation parity (#2063); 0.12.69: KV emission frame pooling (#2060)
gem 'moxml', '0.6.97'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); 0.6.97: Moxml.capabilities runtime capability report (#971), migration guides/evidence dashboard/governance docs; 0.6.96: lazy autoloads + fast-admit strict XML documents (#959); 0.6.95: teptris optional on JRuby (#957); 0.6.94: embedded diagnostics profile (#955); 0.6.93: HTML mint wrapper classes (#950); 0.6.92: leptris 1.10.31 C hot children contract (#947)
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
