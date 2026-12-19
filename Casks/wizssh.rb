cask "wizssh" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "d4985e0e4c3e0c780c4d1ae0064526ac9f79df9171c60057c499d2721fa5abb4",
         intel: "0b3ed2b25585ae6c5179455f8c85240ae4deb3497249157c4c8fa40d2472df4d"

  url "https://github.com/matt-ava/WizSSH/releases/download/v#{version}/WizSSH_#{version}_#{arch}.dmg"
  name "WizSSH"
  desc "Native SSH/SFTP desktop client with a local Zero-Trust MCP firewall"
  homepage "https://github.com/matt-ava/WizSSH"

  app "WizSSH.app"

  zap trash: [
    "~/Library/Application Support/WizSSH",
    "~/Library/Caches/dev.wizssh.app",
    "~/Library/Preferences/dev.wizssh.app.plist",
  ]
end
