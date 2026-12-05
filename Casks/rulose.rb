# Homebrew cask for Rulose. The live copy is in github.com/kitariel/homebrew-tap (Casks/rulose.rb);
# after each release, update version and sha256 there (release.sh prints the sha256).
#   brew tap kitariel/tap && brew trust --cask kitariel/tap/rulose && brew install --cask rulose
cask "rulose" do
  version "0.1.3"
  sha256 "6cbcd57c3f70b81615db17ff490303df4969250c73d2b40025821bff525d5667"

  url "https://github.com/kitariel/rulose-releases/releases/download/v#{version}/Rulose-#{version}.dmg"
  name "Rulose"
  desc "Menu bar list of running localhost dev servers, with CPU and memory by app"
  homepage "https://rulose.app"

  auto_updates true
  depends_on macos: :sonoma

  app "Rulose.app"

  uninstall quit: "app.rulose.Rulose"

  zap trash: [
    "~/Library/Application Support/Rulose",
    "~/Library/Preferences/app.rulose.Rulose.plist",
  ]
end
