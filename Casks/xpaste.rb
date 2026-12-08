cask "xpaste" do
  arch arm: "aarch64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "c383761cee449feb1f32e43411e9a95bf4c4c9a9376ecb850ef896e54bad5749",
         intel: "745f87149e8e508a2cd25c713c49484049da08afb1cd0ed2c362f7eef5c6dc76"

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
