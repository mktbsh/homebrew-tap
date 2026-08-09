cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm: "bb151db41d7c97bb309a632b50b0947c0ba74861f3e7e67bdee35b92eca11aca",
         intel: "ff0b75aef0a7c6ad8c82a78e5f1d8ff1453a7c4cffff08affb68cd93d77f23e2"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.tar.gz"
  name "Launchd Studio"
  desc "Intent-based JSON management for macOS user LaunchAgents"
  homepage "https://github.com/mktbsh/launchd-studio"

  app "Launchd Studio.app"
  binary "launchd-studio"
end
