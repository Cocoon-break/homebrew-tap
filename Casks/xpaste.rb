cask "xpaste" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "4ac8196887d7ae2f1ad255b9ea72b8594be9dff3800826773f5dcc05cec71f75",
         intel: "2ef8f832c7322ab613372f68bf70bc16ce5ce24820025e055caf80e80382d8b9"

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
