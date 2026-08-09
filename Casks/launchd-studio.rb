cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm: "71f50691d68b52ef12db8e5bf113495c895f6d34a9959c1d1f8a61b08f605dbc",
         intel: "077fa74a4e4c60059b03f21350b671a3b0bca137ddc20d401b4f29e8b9ed6946"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.tar.gz"
  name "Launchd Studio"
  desc "Intent-based JSON management for macOS user LaunchAgents"
  homepage "https://github.com/mktbsh/launchd-studio"

  app "Launchd Studio.app"
  binary "launchd-studio"
end
