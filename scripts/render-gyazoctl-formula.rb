#!/usr/bin/env ruby
# frozen_string_literal: true

require "fileutils"

version, arm64_sha256, x64_sha256, output = ARGV
abort "Usage: render-gyazoctl-formula.rb VERSION ARM64_SHA256 X64_SHA256 OUTPUT" unless output
abort "invalid version: #{version}" unless version.match?(/\A\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?\z/)

[arm64_sha256, x64_sha256].each do |checksum|
  abort "invalid SHA-256: #{checksum}" unless checksum.match?(/\A[a-f0-9]{64}\z/)
end

formula = <<~RUBY
  # frozen_string_literal: true

  # gyazoctl is a command-line client for the Gyazo API.
  class Gyazoctl < Formula
    desc "Command-line client for the Gyazo API"
    homepage "https://github.com/mktbsh/gyazo-api-sdk"
    version "#{version}"
    license "MIT"

    on_macos do
      depends_on macos: :ventura

      on_arm do
        url "https://github.com/mktbsh/gyazo-api-sdk/releases/download/v#{version}/gyazoctl-darwin-arm64.tar.gz"
        sha256 "#{arm64_sha256}"
      end

      on_intel do
        url "https://github.com/mktbsh/gyazo-api-sdk/releases/download/v#{version}/gyazoctl-darwin-x64.tar.gz"
        sha256 "#{x64_sha256}"
      end
    end

    def install
      bin.install "gyazoctl"
    end

    test do
      assert_equal version.to_s, shell_output("\#{bin}/gyazoctl --version").strip
    end
  end
RUBY

FileUtils.mkdir_p(File.dirname(output))
File.write(output, formula)
