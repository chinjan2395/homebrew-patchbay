cask "patchbay" do
  version "0.2.3"
  sha256 "101e3cd7502842bfc5940c56806f4495140d31b86f9a11ef82ae8adb29c21eca"

  url "https://github.com/chinjan2395/patchbay-releases/releases/download/v#{version}/Patchbay_#{version}_aarch64.dmg",
      verified: "github.com/chinjan2395/patchbay-releases/"
  name "Patchbay"
  desc "Run Claude Code, Codex and Gemini CLI sessions as panes in one window"
  homepage "https://patchbay.build/"

  livecheck do
    url "https://github.com/chinjan2395/patchbay-releases/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Patchbay.app"

  zap trash: [
    "~/Library/Application Support/build.patchbay.desktop",
    "~/Library/Application Support/dev.chinjan.patchbay",
    "~/Library/Caches/build.patchbay.desktop",
    "~/Library/Caches/dev.chinjan.patchbay",
    "~/Library/Logs/build.patchbay.desktop",
    "~/Library/Logs/dev.chinjan.patchbay",
    "~/Library/Preferences/build.patchbay.desktop.plist",
    "~/Library/Preferences/dev.chinjan.patchbay.plist",
    "~/Library/Saved Application State/build.patchbay.desktop.savedState",
    "~/Library/Saved Application State/dev.chinjan.patchbay.savedState",
    "~/Library/WebKit/build.patchbay.desktop",
    "~/Library/WebKit/dev.chinjan.patchbay",
  ]
end
