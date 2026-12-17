cask "toothpeek" do
  version "0.4.1"
  sha256 "597da1282882485a1b98cbbc44715254ca4370dfb93b7561aded42788bf4e260"

  url "https://github.com/loicbisiere/toothpeek/releases/download/v#{version}/Toothpeek-#{version}.zip"
  name "Toothpeek"
  desc "Menu bar camera and print status for Bambu Lab 3D printers"
  homepage "https://github.com/loicbisiere/toothpeek"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Toothpeek.app"

  uninstall quit: "com.loicbisiere.Toothpeek"

  zap trash: "~/Library/Preferences/com.loicbisiere.Toothpeek.plist"

  caveats <<~EOS
    Toothpeek is not notarized by Apple yet, so macOS blocks its first launch.
    Open it once, then go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
