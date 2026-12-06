cask "xpaste" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "03a7073dec1e194243bb3fe6720c69eb75197cb818182481cd97ccc2c45fc885",
         intel: "9984e3a8b076bdc4c982329f2df2e6c47d54a1b35c3681c7408b63833ecff9bd"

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
