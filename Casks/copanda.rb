cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.16.0"
  sha256 arm:   "8ca8b7056c4d0d8e90728cdff0becce50abc7d5a43eb1c68d5106716c30c72cc",
         intel: "144aa74e16703ec22fceb62ac6a12b6aced8b752d5ad65fb9381b08f5ded191a"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.16.0/copanda-installer-3.16.0-macos-#{arch}.dmg"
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
