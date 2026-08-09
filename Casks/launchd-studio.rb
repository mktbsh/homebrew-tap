cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.0.8"
  sha256 arm: "e99369bbfcb4cac92f59b6e5232e719587c2ea69d1817279e34b092d1a3205b2",
         intel: "0df0227dfd1b4c58457dcf002eb17b8f144370fb771f70b661e3df6185bd8866"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.tar.gz"
  name "Launchd Studio"
  desc "Intent-based JSON management for macOS user LaunchAgents"
  homepage "https://github.com/mktbsh/launchd-studio"

  binary "launchd-studio"
end
