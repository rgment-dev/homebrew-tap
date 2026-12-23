cask "tabear" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.21.0"
  sha256 arm:   "cb5c97a81f9630a3f6ee3b95f3c9b2268a84a5f59010989232266ebe3b06a897",
         intel: "e831a7d2e22aeaaf037dd86e9406c8d96decac0628a65a7afd874f2ddda752da"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.21.0/tabear-installer-2.21.0-macos-#{arch}.dmg"
  name "TaBear"
  name "LinkUnbound"
  desc "Browser picker that asks which browser opens each link"
  homepage "https://www.tabear.app"

  auto_updates true
  conflicts_with cask: ["tabear-beta"]
  depends_on macos: :ventura

  app "tabear.app"

  uninstall quit: "dev.rgdevment.linkunbound"

  zap script: {
        executable:   "#{appdir}/tabear.app/Contents/MacOS/linkunbound-settings",
        args:         ["--unregister"],
        must_succeed: false,
      },
      trash:  [
        "~/Library/Application Support/LinkUnbound",
        "~/Library/Preferences/com.rgdevment.linkunbound.plist",
        "~/Library/Preferences/dev.rgdevment.linkunbound.plist",
        "~/Library/Saved Application State/com.rgdevment.linkunbound.savedState",
        "~/Library/Saved Application State/dev.rgdevment.linkunbound.savedState",
      ]

  caveats <<~EOS
    TaBear was previously called LinkUnbound. Your browsers, rules and settings
    carry over.
    If Applications still shows LinkUnbound.app, replace it with:
      brew reinstall --cask tabear
    The first upgrade from LinkUnbound may hand the default browser back to
    Safari; set TaBear as the default again and later upgrades keep it.
  EOS
end
