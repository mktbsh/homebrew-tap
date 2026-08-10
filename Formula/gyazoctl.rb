# frozen_string_literal: true

# gyazoctl is a command-line client for the Gyazo API.
class Gyazoctl < Formula
  desc "Command-line client for the Gyazo API"
  homepage "https://github.com/mktbsh/gyazo-api-sdk"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/mktbsh/gyazo-api-sdk/releases/download/v0.1.0/gyazoctl-darwin-arm64.tar.gz"
      sha256 "69b0d258be1a5d8523c630efcabf503cc35966356bd8cd9591e5b00ffb4b8a1c"
    end

    on_intel do
      url "https://github.com/mktbsh/gyazo-api-sdk/releases/download/v0.1.0/gyazoctl-darwin-x64.tar.gz"
      sha256 "790de89e2b6cd1e22d6e8950ebdf302cb75a59ad987534a3ef0a854cc5d7ba6b"
    end
  end

  def install
    bin.install "gyazoctl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/gyazoctl --version").strip
  end
end
