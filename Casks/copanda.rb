cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.18.0"
  sha256 arm:   "53665a64b87ac1e6851400bc75234723eb6acbd64b3aca26430eb63f466984df",
         intel: "4382bc5f95dc1812408a76f25014dc1bf7cb427a57aea2184d97fcd930714c67"

  url "https://github.com/rgment-dev/CoPanda/releases/download/v3.18.0/copanda-installer-3.18.0-macos-#{arch}.dmg"
  name "CoPanda"
  name "CopyPaste"
  desc "Clipboard history that stays on your machine"
  homepage "https://www.copanda.app/"

  conflicts_with cask: ["copanda-beta"]
  depends_on macos: :ventura

  app "CoPanda.app"

  uninstall quit: "com.rgdevment.copypaste"

  zap trash: [
    "~/Library/Application Support/CopyPaste",
    "~/Library/Preferences/com.rgdevment.copypaste.plist",
    "~/Library/Saved Application State/com.rgdevment.copypaste.savedState",
  ]

  caveats <<~EOS
    CoPanda was called CopyPaste until 3.2. Coming from it, your history,
    settings and shortcut carry over, and the app is CoPanda in Applications.
  EOS
end
