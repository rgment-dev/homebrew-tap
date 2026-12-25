cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.17.0"
  sha256 arm:   "57730d3ae0d110344bcf17245d420f69f828fa97969c401864d7d39c137c25c8",
         intel: "bd9f5744614283f5d07bee8f08a9e8a97607be3befa47001af59df2ac0c9efff"

  url "https://github.com/rgment-dev/CopyPaste/releases/download/v3.17.0/copanda-installer-3.17.0-macos-#{arch}.dmg"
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
