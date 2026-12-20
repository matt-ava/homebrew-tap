cask "wizssh" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "3a82ae62735c609ad87ad79e0513a581193eb70654c934912d3bf57a304f8654",
         intel: "a5936ecfa1afb571af3baf7197da5f9fb82437b9c056df909351992e724537c2"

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
