cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.19.0-rc3"
  sha256 arm:   "c9750c5282b601f2437ff4e097495b28a2c667c8a7a28618d5f1b0314d48fcd8",
         intel: "1bd3ddf6852e11f970e74f50f5b8bb5d426e5fa24206b7b7e2121eb9b72561eb"

  url "https://github.com/rgment-dev/CoPanda/releases/download/v3.19.0-rc3/copanda-installer-3.19.0-rc3-macos-#{arch}.dmg"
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
