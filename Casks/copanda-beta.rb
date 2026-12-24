cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.17.0-rc4"
  sha256 arm:   "2f599b26a0242f263f7c2e060558f05758eecacfbaa6f1da55dcc7dbf3e057b1",
         intel: "a21b8f31688e1505974c26f82d3c10e83f7612c7ac75bbf912eb4dcbcfd790be"

  url "https://github.com/rgment-dev/CopyPaste/releases/download/v3.17.0-rc4/copanda-installer-3.17.0-rc4-macos-#{arch}.dmg"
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
