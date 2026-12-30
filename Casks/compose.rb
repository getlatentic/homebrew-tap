cask "compose" do
  arch arm: "aarch64", intel: "universal"

  version "0.0.1-alpha.33"
  sha256 arm:   "be69a672823ccbf69fc526bf7f0d87cd9a4d792408ab2e405c80549edeb39ab0",
         intel: "a09bce07451ad3543caa1ef15b1ce4db71b761843806feff54f168eba37843a5"

  url "https://github.com/getlatentic/compose/releases/download/v#{version}/Compose_#{version}_#{arch}.dmg"
  name "Compose"
  desc "Local-first AI Markdown editor — agents edit your documents with review and undo"
  homepage "https://github.com/getlatentic/compose"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (Tauri updater); brew shouldn't flag it outdated.
  auto_updates true

  app "Compose.app"
  binary "#{appdir}/Compose.app/Contents/MacOS/compose"

  zap trash: [
    "~/Library/Application Support/ai.latentic.compose",
    "~/Library/Caches/ai.latentic.compose",
    "~/Library/WebKit/ai.latentic.compose",
    "~/Library/Preferences/ai.latentic.compose.plist",
    "~/Library/Saved Application State/ai.latentic.compose.savedState",
  ]
end
