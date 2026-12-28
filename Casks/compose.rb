cask "compose" do
  arch arm: "aarch64", intel: "universal"

  version "0.0.1-alpha.31"
  sha256 arm:   "8b6df9bc358cb9f300f8474de4df94d677a3845ec4c24833e252ba3eeb41bc18",
         intel: "92ed8033a9cfeadb53da497adebaf64f8bb760e2c88fe08ddd2efe8e43f6690d"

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
