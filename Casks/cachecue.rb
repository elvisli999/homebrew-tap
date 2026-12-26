cask "cachecue" do
  version "1.2.1"
  sha256 "a603a8a01d78baba640091aa327ad1afc448c16dac555d00e4f3e69153abcb04"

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
