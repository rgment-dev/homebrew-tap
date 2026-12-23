cask "tabear-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.21.0-rc1"
  sha256 arm:   "2a9f1cf9224c5d4547bbff5df9c8ca9185dae1dc527b5b93acc6d72de0c250a0",
         intel: "0cc6394cc7d0163ecd6f556fcfd216caf1273596b77daecf97afffd920e15443"

  url "https://github.com/rgdevment/LinkUnbound/releases/download/v2.21.0-rc1/tabear-installer-2.21.0-rc1-macos-#{arch}.dmg"
  name "TaBear"
  name "LinkUnbound"
  desc "Browser picker that asks which browser opens each link (beta)"
  homepage "https://www.tabear.app"

  auto_updates true
  conflicts_with cask: ["tabear"]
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
      brew reinstall --cask tabear-beta
    The first upgrade from LinkUnbound may hand the default browser back to
    Safari; set TaBear as the default again and later upgrades keep it.
  EOS
end
