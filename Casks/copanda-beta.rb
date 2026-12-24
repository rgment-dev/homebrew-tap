cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.17.0-rc2"
  sha256 arm:   "e6a86ccc0ddf82d2946e98b76ef2b19208368e2e21aa5fdf5cf734cd6d443176",
         intel: "a6a5ad4c6079d09ac10b4275d215cd42def91d2fe04be6f956a3b008c6e53c54"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.17.0-rc2/copanda-installer-3.17.0-rc2-macos-#{arch}.dmg"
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
