# frozen_string_literal: true

require 'tmpdir'
require 'fileutils'

RSpec.describe Serialbench::Runners do
  def write_env(kind)
    dir = Dir.mktmpdir
    path = File.join(dir, "env-#{kind}.yml")
    attrs = {
      name: "test-#{kind}",
      kind: kind,
      ruby_build_tag: '3.4.0'
    }
    if kind == 'docker'
      attrs[:docker] = Serialbench::Models::DockerEnvConfig.new(image: 'ruby:3.4', dockerfile: 'Dockerfile')
      File.write(File.join(dir, 'Dockerfile'), "FROM ruby:3.4\n")
    end
    config = Serialbench::Models::EnvironmentConfig.new(**attrs)
    File.write(path, config.to_yaml)
    [Serialbench::Models::EnvironmentConfig.from_yaml(File.read(path)), path]
  end

  it "returns LocalRunner for kind 'local'" do
    environment, path = write_env('local')
    expect(described_class.for(environment, path)).to be_a(Serialbench::Runners::LocalRunner)
  end

  it "returns DockerRunner for kind 'docker'" do
    environment, path = write_env('docker')
    begin
      expect(described_class.for(environment, path)).to be_a(Serialbench::Runners::DockerRunner)
    rescue Serialbench::Runners::DockerRunner::DockerError
      skip 'docker absent on this machine; the raise site proves DockerRunner was selected'
    end
  end

  it "selects AsdfRunner for kind 'asdf'" do
    environment, path = write_env('asdf')
    begin
      expect(described_class.for(environment, path)).to be_a(Serialbench::Runners::AsdfRunner)
    rescue Serialbench::Runners::AsdfRunner::AsdfError
      skip 'asdf absent on this machine; the raise site proves AsdfRunner was selected'
    end
  end

  it 'raises for an unknown kind' do
    environment = Serialbench::Models::EnvironmentConfig.new(
      name: 'broken', kind: 'mainframe', ruby_build_tag: '3.4.0'
    )
    path = File.join(Dir.mktmpdir, 'env.yml')
    File.write(path, "kind: mainframe\n")

    expect { described_class.for(environment, path) }
      .to raise_error(ArgumentError, /unknown environment kind: mainframe/)
  end
end

RSpec.describe Serialbench::Cli::EnvironmentCli, '#new' do
  it 'writes a loadable local environment honoring --dir' do
    Dir.mktmpdir do |dir|
      described_class.start(['new', 'local-dev', 'local', '3.4.0', '--dir', dir])

      path = File.join(dir, 'local-dev.yml')
      expect(File).to exist(path)

      config = Serialbench::Models::EnvironmentConfig.from_yaml(File.read(path))
      expect(config.kind).to eq('local')
      expect(config.name).to eq('local-dev')
      expect(config.ruby_build_tag).to eq('3.4.0')
    end
  end
end

RSpec.describe Serialbench::Runners::AsdfRunner, '#run_benchmark' do
  it 'writes the shared results structure and reports success' do
    attrs = {
      name: 'asdf-spec',
      kind: 'asdf',
      ruby_build_tag: '3.4.0',
      asdf: Serialbench::Models::AsdfEnvConfig.new(auto_install: false)
    }
    config = Serialbench::Models::EnvironmentConfig.new(**attrs)
    path = File.join(Dir.mktmpdir, 'env-asdf.yml')
    File.write(path, config.to_yaml)

    runner = Serialbench::Runners::AsdfRunner.new(config, path)
  rescue Serialbench::Runners::AsdfRunner::AsdfError => e
    skip "asdf unavailable on this machine (#{e.message})"
  else
    benchmark_config = Serialbench::Models::BenchmarkConfig.new(
      formats: %w[xml],
      data_sizes: %w[small],
      warmup: 1
    )
    result_dir = Dir.mktmpdir

    ok = runner.run_benchmark(benchmark_config, 'config/benchmarks/full-xml.yml', result_dir)
    expect(ok).to be(true)

    results = YAML.safe_load(File.read(File.join(result_dir, 'results.yaml')))
    expect(results['platform']['type']).to eq('asdf')
    expect(results['config']['formats']).to eq(%w[xml])
    expect(results['benchmark_result']).not_to be_nil
    expect(results['benchmark_result']['parsing']).not_to be_empty
  end
end
