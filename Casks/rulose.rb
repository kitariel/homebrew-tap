# Homebrew cask for Rulose. The live copy is in github.com/kitariel/homebrew-tap (Casks/rulose.rb);
# after each release, update version and sha256 there (release.sh prints the sha256).
#   brew tap kitariel/tap && brew trust --cask kitariel/tap/rulose && brew install --cask rulose
cask "rulose" do
  version "0.1.1"
  sha256 "402210800c919b0e87a4df55fea41b2f9c0c9a8261696cb1557b9e76c077ec63"

  url "https://github.com/kitariel/rulose/releases/download/v#{version}/Rulose-#{version}.dmg"
  name "Rulose"
  desc "Menu bar list of running localhost dev servers, with CPU and memory by app"
  homepage "https://github.com/kitariel/rulose"

  depends_on macos: :sonoma

  app "Rulose.app"

  uninstall quit: "app.rulose.Rulose"

  zap trash: [
    "~/Library/Application Support/Rulose",
    "~/Library/Preferences/app.rulose.Rulose.plist",
  ]
end
