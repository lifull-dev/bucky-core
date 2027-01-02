# frozen_string_literal: true

require 'open3'
require 'rbconfig'
require_relative '../../lib/bucky/version'

# color_echo overrides Kernel output methods globally, so run it in another process.
describe 'color_echo patch' do
  let(:lib) { File.expand_path('../../lib', __dir__) }
  let(:exe) { File.expand_path('../../exe/bucky', __dir__) }

  it 'colors the output of overridden methods' do
    script = "require 'bucky/utils/color_echo_patch'; CE.fg(:cyan); puts 'a'; print 'b'; p :c"
    stdout, stderr, status = Open3.capture3(RbConfig.ruby, '-I', lib, '-e', script)
    expect(status).to be_success, stderr
    expect(stdout).to include("\e[36ma", "\e[36mb", "\e[36m:c")
  end

  it 'allows the bucky command to print its version' do
    stdout, stderr, status = Open3.capture3(RbConfig.ruby, exe, '--version')
    expect(status).to be_success, stderr
    expect(stdout).to include("BuckyCore: #{Bucky::Version::VERSION}")
  end
end
