cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.19.0-rc4"
  sha256 arm:   "ee36114b9be6f0477f8e2953e02ca3302456ec038294e78090dbae7094cc4c23",
         intel: "5dd5c656ef03f4fc7b2bb804305ba6a200ea62877da41d6e4ff5c319f809b80f"

  url "https://github.com/rgment-dev/CoPanda/releases/download/v3.19.0-rc4/copanda-installer-3.19.0-rc4-macos-#{arch}.dmg"
  name "CoPanda"
  name "CopyPaste"
  desc "Clipboard history that stays on your machine (beta)"
  homepage "https://www.copanda.app/"

  conflicts_with cask: ["copanda"]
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
