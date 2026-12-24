cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.17.0-rc5"
  sha256 arm:   "5f0b370c99e20e1e7e1ebc67f5629e3b2c05a401c172bd21689a86b70709308d",
         intel: "1b9c48203a8ddd48f8ff1f41dbb5841790fbf76fdf3f0f894aaf72faef6d8bd3"

  url "https://github.com/rgment-dev/CopyPaste/releases/download/v3.17.0-rc5/copanda-installer-3.17.0-rc5-macos-#{arch}.dmg"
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
