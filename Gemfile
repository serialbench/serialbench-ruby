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

gem 'leptris', '1.10.31.0'  # 1.10.31: engine 1.10.31 (xml:space="preserve" under LEPTRIS_PARSE_DROP_WS_TEXT #2591); 1.10.30: emcc -Wincompatible-pointer-types fix for the wasm zero-warning gate #2590; 1.10.29: iconv-free test build + release PGO proof #2580; 1.10.28: GCC test build <cmath> fix #2563
gem 'yeptris', '0.6.124.0'  # 0.6.124 line (lockstep with C v0.6.124): AVX-512BW/VL text kernel slot (#1981/#1993); 0.6.123: TOML/JSONPath/CLI/CST/mutable DOM/grammar differential/trust gates (#1991), line-facts stop2 fix #1986; 0.6.122: MSan nightly + binding GC-law gate, energy-per-parse bench (#1955/#1957)
gem 'teptris', '0.3.41.0'   # 0.3.41 (engine 0.3.41): format-preserving CST edit face (Doc#set_value/table_set/table_remove/array_append, TOML.dump_preserving); 0.3.40.1: unix fat gems carry Ruby 3.0-4.1 (teptris-ruby#230); 0.3.40 strict TOML 1.0 mode, source maps, diagnostics (#249/#250)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.71'  # 0.12.71: profile.json read as UTF-8 regardless of locale (#2066); 0.12.70: native KV emission allocation parity (#2063); 0.12.69: KV emission frame pooling (#2060); 0.12.65: Ractor-shareable transform inner pairs (#2051)
gem 'moxml', '0.6.91'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); 0.6.91: YAML/JSON/TOML format faces over yeptris/teptris (#944), lazy entity marker keys; 0.6.90: Windows MSYS2 UCRT64 extension build + leptris 1.10.27 strict duplicate-attribute tracking (#907), XPath NodeSet perf; 0.6.89: bounded-memory streaming C14N/digest over the SAX lane (#894), XPath 2.0/3.1 lane
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
