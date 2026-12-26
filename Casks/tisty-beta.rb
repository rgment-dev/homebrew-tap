cask "tisty-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.61.0-rc.1"
  sha256 arm:   "e4dc55aa60c3f3e16dfe2e746a9200e692855551045d9cb4527768d85e236cad",
         intel: "18aac7a61e552cca639fa292e9d85a02631454f3bc9611c5946f361676e16220"

  url "https://github.com/rgment-dev/Tisty/releases/download/v#{version}/tisty-installer-#{version}-macos-#{arch}.dmg"
  name "Tisty"
  desc "Shared working memory for you and your AI agent, in local Markdown (beta)"
  homepage "https://www.tisty.app/"

  auto_updates true
  conflicts_with cask: "tisty"
  depends_on macos: :ventura

  app "Tisty.app"

  uninstall quit:   "dev.rgdevment.tisty",
            signal: ["TERM", "dev.rgdevment.tisty"]

  # The command line travels inside the app, as the assistant's door.
  # Upgrades run uninstall too, so only zap takes the login item back.
  zap launchctl: "dev.rgdevment.tisty",
      trash:     [
        "~/Library/Application Support/tisty",
        "~/Library/Caches/dev.rgdevment.tisty",
        "~/Library/Caches/tisty",
        "~/Library/HTTPStorages/dev.rgdevment.tisty",
        "~/Library/Preferences/dev.rgdevment.tisty.plist",
        "~/Library/Saved Application State/dev.rgdevment.tisty.savedState",
        "~/Library/WebKit/dev.rgdevment.tisty",
      ]

  caveats do
    next if MacOS.full_version >= "13.3"

    <<~TEXT
      Tisty needs macOS 13.3 or newer, and this Mac has #{MacOS.full_version}.
      Update macOS from System Settings before opening Tisty.
    TEXT
  end
end
