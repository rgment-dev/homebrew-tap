cask "tabear-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.25.0-rc2"
  sha256 arm:   "d7fff00874dbb958b02cdd8452d0c10a5662e500d0bf48c95d839f37c10aff12",
         intel: "bc791bdf5d2f5c8de811c25e82853f5d6341cc194b14e116bdc80a194ee93d15"

  url "https://github.com/rgment-dev/Tabear/releases/download/v2.25.0-rc2/tabear-installer-2.25.0-rc2-macos-#{arch}.dmg"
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
