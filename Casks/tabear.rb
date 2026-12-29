cask "tabear" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.22.0"
  sha256 arm:   "7718e514eba29e5330ac00389e7451b8f25dab71db3030b8f585035270ae919d",
         intel: "0d357616a8cc37ba0ae1a9843ef172c6bd72a1e67587e9de987e15a4b513c238"

  url "https://github.com/rgment-dev/Tabear/releases/download/v2.22.0/tabear-installer-2.22.0-macos-#{arch}.dmg"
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
