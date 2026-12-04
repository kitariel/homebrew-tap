# Homebrew cask for Rulose. The live copy is in github.com/kitariel/homebrew-tap (Casks/rulose.rb);
# after each release, update version and sha256 there (release.sh prints the sha256).
#   brew tap kitariel/tap && brew trust --cask kitariel/tap/rulose && brew install --cask rulose
cask "rulose" do
  version "0.1.0"
  sha256 "b22e75b63c429c4b0e3d675e0b0a81796dc6831ef1403e0a8c36aca27aeead06"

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

  caveats <<~EOS
    Rulose is not notarized by Apple yet. The first time you open it, macOS will
    say it can't verify the developer: open System Settings → Privacy & Security
    and click "Open Anyway" next to Rulose.
  EOS
end
