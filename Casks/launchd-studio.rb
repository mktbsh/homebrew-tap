cask "launchd-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "a11bad225d91d7cfd53ca54a5216685027d350caeb606e9f7fc7939e51916e7a",
         intel: "ade38c24d1198a6baf4732fa6dc4d586cd06b39138ff58fd178650b6f8de5297"

  url "https://github.com/mktbsh/launchd-studio/releases/download/v#{version}/launchd-studio-darwin-#{arch}.tar.gz"
  name "Launchd Studio"
  desc "Manage user LaunchAgents with intent-based JSON"
  homepage "https://github.com/mktbsh/launchd-studio"

  depends_on :macos

  app "Launchd Studio.app"
  binary "launchd-studio"
end
