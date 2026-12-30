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

gem 'leptris', '1.10.27.0'  # 1.10.27: engine 1.10.27 (recover partial-tree salvage #2548, libxml2-oracle diff fuzzer + conformance, attr-heavy parse perf #2533, DTD entity markup + strict DOCTYPE/WFC gates); 1.10.26: RNG name classes, XInclude base/catalog, serialize/mutation/memory perf, XSD error component copy #2541; binding: direct-ABI hot-path crossings (#821), C bulk NodeSet#each (#813)
gem 'yeptris', '0.6.121.0'  # 0.6.121 line (lockstep with C v0.6.121): JSON Pointer (RFC 6901) + JSON Patch/Merge Patch, strict-JSON pull face, UTF-16 emit encodings, NativeNode direct-ABI face (yeptris-ruby#522); native CBOR dump walk + stack-built load sink (yeptris-ruby#514)
gem 'teptris', '0.3.41.0'   # 0.3.41 (engine 0.3.41): format-preserving CST edit face (Doc#set_value/table_set/table_remove/array_append, TOML.dump_preserving); 0.3.40.1: unix fat gems carry Ruby 3.0-4.1 (teptris-ruby#230); 0.3.40 strict TOML 1.0 mode, source maps, diagnostics (#249/#250)
gem 'cbor'                  # RFC 7049 CBOR codec
gem 'benchmark'  # Removed from stdlib in Ruby 4.0
gem 'base64'  # Required for Ruby 3.4+
gem 'lutaml', '~> 0.12.0', '>= 0.12.63'  # 0.12.63: per-call allocations cut on serialize and to_hash hot paths (#2038), second HTML-stage parse round (Ractor.main?, mapping/records memos, leaf-only inner_text #2032), Precono adoption; 0.12.59: Ruby 4.1 mswin source build fix — the <intrin.h> bindgen shim and the cl route (#2028/#2029)
gem 'moxml', '0.6.88'       # lutaml unified XML API; prices the abstraction layer over its default leptris backend (pinned like the tris pins); byte-scan pre-scan loops (#870), deferred-copy bare-ampersand escape + forward-scan dispatch (#868), sibling identity via same_node? (#863), node_set native identity on document-order sort
gem 'octokit'
gem 'rake'
gem 'rspec'
gem 'rubocop'
gem 'rubocop-performance'
gem 'rubocop-rspec'
