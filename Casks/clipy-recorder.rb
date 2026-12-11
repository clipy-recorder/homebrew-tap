cask "clipy-recorder" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.1.104"
  sha256 arm:   "fb9ffcba273bbae231bdc84776fa95a8f808ef91ae45820116318d67319d0cdc",
         intel: "b23d1167400cf43169f23eafe02281b3e08ce32ecd2cc056085557d01fc223fb"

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
