cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm: "20823bc8a00a8760ec85a61829c4ba3f8140d445fcd5128ce835f78ee2cb4088",
         intel: "9dc88b1584dc9bf5859f38e6b6167bdeaeb378705bdb0ef1a35b3a63f09b4dea"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.tar.gz"
  name "Launchd Studio"
  desc "Intent-based JSON management for macOS user LaunchAgents"
  homepage "https://github.com/mktbsh/launchd-studio"

  app "Launchd Studio.app"
  binary "launchd-studio"
end
