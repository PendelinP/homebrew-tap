cask "notfinder" do
  version "0.1.21"
  sha256 "ae0275f60d58bd3222e88943da11ab42fc94381ec91b9c36d3e2394bfaeadbda"

  url "https://github.com/PendelinP/NotFinder/releases/download/v#{version}/NotFinder-#{version}.dmg"
  name "NotFinder"
  desc "File manager for people who miss Windows Explorer"
  homepage "https://notfinder.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "NotFinder.app"

  uninstall quit: "io.github.pendelinp.notfinder"

  zap trash: [
    "~/Library/Application Support/NotFinder",
    "~/Library/Preferences/io.github.pendelinp.notfinder.plist",
  ]
end
