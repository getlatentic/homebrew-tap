cask "compose" do
  arch arm: "aarch64", intel: "universal"

  version "0.0.1-alpha.27"
  sha256 arm:   "0d190262e9109680c3cafc7748dab443758a94e7cf3c8a807ff2faa5c832f1f9",
         intel: "b3c08f8d053a1a2e3e3f32079dd05cba1ae3a175ed56eaac10dfe3449702ef2c"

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
