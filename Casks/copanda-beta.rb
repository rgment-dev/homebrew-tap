cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.17.0-rc3"
  sha256 arm:   "2175e6f164acdcd4fe78fc9f7e2ce65d7ebb376390b6cc37c0887a46115fe7e3",
         intel: "daae1781c58b372a3205daea3b0e8723abdf9d0a2c4e93693b5d04343fac4d8c"

  url "https://github.com/rgment-dev/CopyPaste/releases/download/v3.17.0-rc3/copanda-installer-3.17.0-rc3-macos-#{arch}.dmg"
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
