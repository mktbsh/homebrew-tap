# frozen_string_literal: true

# gyazoctl is a command-line client for the Gyazo API.
class Gyazoctl < Formula
  desc "Command-line client for the Gyazo API"
  homepage "https://github.com/mktbsh/gyazo-api-sdk"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/mktbsh/gyazo-api-sdk/releases/download/v0.1.1/gyazoctl-darwin-arm64.tar.gz"
      sha256 "c58fda773036e209d715d7ca01034e944b3733c9ec37d6078f3ccd4baefc2ed1"
    end

    on_intel do
      url "https://github.com/mktbsh/gyazo-api-sdk/releases/download/v0.1.1/gyazoctl-darwin-amd64.tar.gz"
      sha256 "27e9e4c2a4baa266022add5061f64710da9a4e2df034bd59e29cd0d3355e6930"
    end
  end

  def install
    bin.install "gyazoctl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/gyazoctl --version").strip
  end
end
