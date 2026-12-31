cask "copanda" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.19.0"
  sha256 arm:   "b77ab10b7c6c009ae02ba2cf1acd4e94622df94d6f1373138013231fb7693bf1",
         intel: "1253e193da57bab638542ae962eb341b08a22b92d3cffbda5838bcb4219c605c"

  url "https://github.com/rgment-dev/CoPanda/releases/download/v3.19.0/copanda-installer-3.19.0-macos-#{arch}.dmg"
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
