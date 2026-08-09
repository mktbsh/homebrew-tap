cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm: "3e2d7c22285d54c6d1278b17076cda7de4c14cb187536530af5a40fe82cff95f",
         intel: "31c1f4df0c5db76fce6e9697a3baf48aae6d4fb59f0ca5c85a02d1ecca0f9f7c"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.tar.gz"
  name "Launchd Studio"
  desc "Intent-based JSON management for macOS user LaunchAgents"
  homepage "https://github.com/mktbsh/launchd-studio"

  app "Launchd Studio.app"
  binary "launchd-studio"
end
