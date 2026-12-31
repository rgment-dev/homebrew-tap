cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.19.0-rc2"
  sha256 arm:   "685ac1331e0cfc71b7ef403ff9719e594a4d75f67bc459381fd99334e30eeb97",
         intel: "f68d58f53f753b6bcf98df12fb2dd74e7d93c518a40cf944fba5961f0fc85487"

  url "https://github.com/rgment-dev/CoPanda/releases/download/v3.19.0-rc2/copanda-installer-3.19.0-rc2-macos-#{arch}.dmg"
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
