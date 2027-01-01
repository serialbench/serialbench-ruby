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
gem 'teptris', '0.3.44.0'   # 0.3.44 (engine 0.3.44): small-doc perf — arena first block sized for small docs (#285), writer keeps first 8 frames inline (#286); ruby 0.3.44.0: bulk-insert hash pairs and stack-copy small inputs (#263); 0.3.43: teptris_parse_diagnostics cursor cache (#271)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.84'  # 0.12.84: kv partition keyed mappings with when_attribute (#2154), XML plan serialization for delegated model instances (#2156), LML v2 mappings.rdf exporter (#2153), native XML plan lane through the Magnus bridge (#2147)
gem 'moxml', '0.6.99'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); 0.6.99: strict JSON format faces, YAML 1.2 node model, TOML spans (#1007), CBOR format face (#1014), XSLT extension functions (#1011), streaming C14N/Ractor fixes (#1012); 0.6.98: XSD 1.1 facade validation gaps closed (#999/#1000)
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
