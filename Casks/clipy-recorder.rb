cask "clipy-recorder" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.1.95"
  sha256 arm:   "6f527607367711b726c8666aba0243fc6862c92ffd0271b4b2f143f270632d66",
         intel: "06ef1546eba4ce2327306d8bc613042f917b67d126999ce2ca21ff1e7b367c44"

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
