# Homebrew cask template for openOrchestra. script/update-homebrew-cask.sh fills
# in the version and sha256 placeholders for a published release and commits the
# result to the omarpr/homebrew-tap repository. Never installed directly.
# Release tags are `v<version>` (see script/package-mac.sh).

cask "openorchestra" do
  version "1.10.0"
  sha256 "0e00414c55a41154ad9df1d5f0819837210d95355776685f5082f9918f1b80a5"

  url "https://github.com/omarpr/openorchestra/releases/download/v#{version}/openOrchestra-#{version}-universal.dmg"
  name "openOrchestra"
  desc "Native workspace for running coding agents in parallel git worktrees"
  homepage "https://github.com/omarpr/openorchestra"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Agents run inside tmux sessions; the app refuses to start without it.
  depends_on formula: "tmux"
  depends_on macos: :monterey

  app "openOrchestra.app"

  uninstall quit: "ai.openorchestra.app"

  zap trash: [
    "~/.openorchestra",
    "~/Library/Preferences/ai.openorchestra.app.plist",
    "~/Library/Saved Application State/ai.openorchestra.app.savedState",
  ]
end
