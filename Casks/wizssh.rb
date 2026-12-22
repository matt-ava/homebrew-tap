cask "wizssh" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "0e03e29a281ed5b3fb826ccdd64bcbbdfeadf53680071b6d1b5642f590b2a9a3",
         intel: "042d5eb7a2097e6740f234dfcf50fde9c8181c0d3aecaacfb1231ad190c85fe5"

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
