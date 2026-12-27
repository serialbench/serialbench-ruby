# frozen_string_literal: true

require 'spec_helper'

# Adapter operations must not pay a per-call library load. `require` on an
# already-loaded feature still resolves through the feature index and
# RubyGems (0.7-1 us + 2 objects per call under this bundle on ruby 4.0;
# far more on some runner/version pairs) and the adapters called it on every
# parse/generate/stream — the leptris xml adapter paid two per operation,
# a fixed cost that showed up as the measured row instead of the
# serializer's own work.
#
# The gates are allocation counts per adapter operation with the collector
# paused — deterministic: a loaded `require` allocates 2 objects, so the
# leptris adapter's per-call cost went 12 -> 4 (parse/stream) and 9 -> 1
# (generate) when its per-operation requires became the memoized
# BaseSerializer#require_library.
SMALL_XML = <<~XML
  <?xml version="1.0" encoding="UTF-8"?>
  <config>
    <database>
      <host>localhost</host>
      <port>5432</port>
      <name>myapp</name>
      <user>admin</user>
      <password>secret</password>
    </database>
    <cache>
      <enabled>true</enabled>
      <ttl>3600</ttl>
    </cache>
  </config>
XML

RSpec.describe 'adapter operation fixed cost' do
  def allocations_per_call(operation, iterations = 50)
    GC.start
    GC.disable
    before = GC.stat(:total_allocated_objects)
    iterations.times { operation.call }
    (GC.stat(:total_allocated_objects) - before).fdiv(iterations)
  ensure
    GC.enable
  end

  it 'leptris parse, generate and streaming allocate no library-load objects per call' do
    adapter = Serialbench::Serializers::Xml::LeptrisSerializer.instance
    skip 'leptris unavailable' unless adapter.available?
    parsed = adapter.parse(SMALL_XML)
    adapter.generate(parsed)
    adapter.stream_parse(SMALL_XML) { |_e, _d| }

    parse = allocations_per_call(-> { adapter.parse(SMALL_XML) })
    generate = allocations_per_call(-> { adapter.generate(parsed) })
    stream = allocations_per_call(-> { adapter.stream_parse(SMALL_XML) { |_e, _d| } })

    # Two requires per operation cost 8 objects: 12 / 9 / 12 pre-fix.
    expect(parse).to be < 8
    expect(generate).to be < 5
    expect(stream).to be < 8
  end

  it 'ox generate allocates no library-load objects per call' do
    adapter = Serialbench::Serializers::Xml::OxSerializer.instance
    skip 'ox unavailable' unless adapter.available?
    parsed = adapter.parse(SMALL_XML)
    adapter.generate(parsed)

    generate = allocations_per_call(-> { adapter.generate(parsed) })

    # One require per operation cost 2 objects: 4 pre-fix; the post-fix
    # path reads 2 on <= 4.0 and 3 on 4.1 (ox's write allocates one more
    # there), so the bound stays < 4 — pre-fix (4.0) still fails it.
    expect(generate).to be < 4
  end

  it 'require_library memoizes a successful load and does not memoize a failure' do
    adapter = Serialbench::Serializers::Xml::LeptrisSerializer.instance
    expect(adapter.require_library('json')).to be(true)
    expect(adapter.require_library('json')).to be(true)
    expect(adapter.require_library('definitely_no_such_library_xyz')).to be(false)
    expect(adapter.require_library('definitely_no_such_library_xyz')).to be(false)
  end
end
