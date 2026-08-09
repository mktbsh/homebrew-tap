cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.0.6"
  sha256 arm: "14e7f68d10578f09d4db1347e86c6fc142769770be89ef07eee3d1f6d5f1d342",
         intel: "adfac8d2f7a76a57c1b969bae2e97c168941cc181275b38f24e073f5b973eb1a"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.gz"
  name "Launchd Studio"
  desc "Intent-based JSON management for macOS user LaunchAgents"
  homepage "https://github.com/mktbsh/launchd-studio"

  binary "launchd-studio-darwin-#{arch}", target: "launchd-studio"
end
