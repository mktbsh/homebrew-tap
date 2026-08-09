cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.0.7"
  sha256 arm: "10ff5fc04e7e5c8ac595019374b5d11f0ee48330d4b9ef57da874f3219cd7899",
         intel: "076e4b79a1c59a9cade6e3d70fbc553cdad0f240d2d410275e2f62877e5c02b8"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.tar.gz"
  name "Launchd Studio"
  desc "Intent-based JSON management for macOS user LaunchAgents"
  homepage "https://github.com/mktbsh/launchd-studio"

  binary "launchd-studio"
end
