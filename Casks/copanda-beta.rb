cask "copanda-beta" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.17.0-rc1"
  sha256 arm:   "dd565a142550f56c7a7a42d37999c83666e16d6931b4cfc627c84563250070f9",
         intel: "f74e2644b8ef00bca1e832b0a5f2f2b53bcb98b8ab2d7fc3a147e6e0d05ad649"

  url "https://github.com/rgdevment/CopyPaste/releases/download/v3.17.0-rc1/copanda-installer-3.17.0-rc1-macos-#{arch}.dmg"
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
