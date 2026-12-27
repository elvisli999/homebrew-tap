cask "cachecue" do
  version "1.4.0"
  sha256 "a5d35a8d34aa47f7a27273d12ceef04efa808c881fcae612b63b152f2cd19e7b"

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
