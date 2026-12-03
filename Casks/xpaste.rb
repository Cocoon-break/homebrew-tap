cask "xpaste" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "def9b24fa09f6701a9f2a4a381d3b39777de54ea355f56460c7aa71ba872b9a0",
         intel: "bd8649a4ca0e1f40311a359566aa0971c8131e1f6b3bba4d64b6f492bd8f8b44"

  url "https://github.com/Cocoon-break/xpaste/releases/download/v#{version}/xPaste_#{version}_#{arch}.dmg"
  name "xPaste"
  desc "Clipboard history with OCR search, screenshots and translation"
  homepage "https://cocoon-break.github.io/xpaste/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "xPaste.app"

  uninstall quit: "com.xpaste.app"

  zap trash: [
    "~/Library/Application Support/xPaste",
    "~/Library/Caches/com.xpaste.app",
    "~/Library/LaunchAgents/xPaste.plist",
    "~/Library/WebKit/com.xpaste.app",
  ]
end
