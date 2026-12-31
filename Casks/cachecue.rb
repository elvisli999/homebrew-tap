cask "cachecue" do
  version "1.5.0"
  sha256 "33655b84836624e1be895c0f47941e5d1ef5a4d0e3fb3e8df90b9c9ffd260098"

  url "https://github.com/elvisli999/CacheCue/releases/download/v#{version}/CacheCue_#{version}.dmg",
      verified: "github.com/elvisli999/CacheCue/"
  name "CacheCue"
  desc "Claude Code usage limits and prompt cache clock in the menu bar"
  homepage "https://elvisli.ca/cachecue"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "CacheCue.app"

  uninstall quit: "com.elvisli.CacheCue"

  zap trash: [
    "~/Library/Application Support/CacheCue",
    "~/Library/Caches/CacheCue",
    "~/Library/Preferences/com.elvisli.CacheCue.plist",
  ]
end
