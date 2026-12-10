cask "patchbay" do
  version "0.2.5"
  sha256 "61c6f2de1a3e1d79e505bc6ab4856e24db9ad88e68f9ee3800004d38ee86cdf9"

  url "https://github.com/chinjan2395/patchbay-releases/releases/download/v#{version}/Patchbay_#{version}_aarch64.dmg"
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
