cask "compose" do
  arch arm: "aarch64", intel: "universal"

  version "0.0.1-alpha.29"
  sha256 arm:   "a652d865f8dca88a836354cfccdf0c1c3f5600e2f0651b18885e8e8d5acff71f",
         intel: "90c3e8f2555944bb994df83048de2ac1409e9a1e0eb22024d24e553a99fe1ab3"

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
