cask "clipy-recorder" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.1.84"
  sha256 arm:   "6926129a2d0c8a2500bfc1d4103987e636ea9ed5d1bce6dde5f33e02c6e9c7cb",
         intel: "6472a4f623df88c8eec136736ce25f32f680d8a5d0d593fdbb14993d160a03b4"

  url "https://cdn.clipy.online/desktop/stable/#{version}/Clipy_#{arch}.dmg"
  name "Clipy"
  desc "Screen recorder with share links, transcripts and agent-readable context"
  homepage "https://clipy.online/"

  livecheck do
    url "https://clipy.online/api/releases/latest?channel=stable&platform=darwin-aarch64"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  conflicts_with cask: "clipy"
  depends_on :macos

  app "Clipy.app"

  uninstall quit: "online.clipy.desktop"

  zap trash: [
        "~/Library/Application Support/Clipy/agent-bridge.json",
        "~/Library/Application Support/online.clipy.desktop",
        "~/Library/Caches/online.clipy.desktop",
        "~/Library/HTTPStorages/online.clipy.desktop",
        "~/Library/Preferences/online.clipy.desktop.plist",
        "~/Library/Saved Application State/online.clipy.desktop.savedState",
        "~/Library/WebKit/online.clipy.desktop",
      ],
      rmdir: "~/Library/Application Support/Clipy"
end
