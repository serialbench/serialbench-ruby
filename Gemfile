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

gem 'leptris', '1.10.45.0'  # 1.10.45: engine 1.10.45 (sequence-valued external XPath variables #136/#2766; 1.10.44: public typed XPath result view + function-item introspection #136/#2763; 1.10.43: scoped XSLT RTF fragment ownership fix #2758; 1.10.42: Xalan compatibility xalan:evaluate/redirect:write #2612/#2756)
gem 'yeptris', '0.6.129.0'  # 0.6.129 line (lockstep with C v0.6.129): engine v0.6.129 (single-pass JSON generation face, allocation-free gate, SIMD kernels; CBOR fused-pair fixes); ruby 0.6.129.0: canonical CBOR map order + JSON dump/load hot paths (#557), GC-law annotation/Ruby 4.1 Ractor GC pause window/big-endian SWAR lanes (#558)
gem 'teptris', '0.3.45.0'   # 0.3.45 (engine 0.3.45): streaming writer RAW-NUMBER numeric passthrough + teptris_writer_drain incremental sinks (teptris-rs#127); 0.3.44: small-doc perf — arena first block sized for small docs (#285), writer keeps first 8 frames inline (#286); ruby 0.3.44.0: bulk-insert hash pairs and stack-copy small inputs (#263)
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
