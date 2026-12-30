cask "icepick" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "8861c4599eeaf8129aed40e7c1c4d7c55a79577657e6562776f98c4a3e089362",
         intel: "baab15ed1f1c0e009123820328e6f752feb55071b317c91d1e401b0fb7953c44"

  url "https://github.com/1905/icepick/releases/download/v#{version}/Icepick-#{version}-mac-#{arch}.dmg"
  name "Icepick"
  desc "Rent a private RTX 5090 and run an uncensored local-API LLM"
  homepage "https://github.com/1905/icepick"

  depends_on macos: ">= :sonoma"

  app "Icepick.app"
  binary "#{appdir}/Icepick.app/Contents/MacOS/icepick"

  zap trash: [
    "~/Library/Application Support/Icepick",
    "~/Library/Caches/sh.icepick.app",
    "~/Library/Preferences/sh.icepick.app.plist",
    "~/Library/Saved Application State/sh.icepick.app.savedState",
  ]
end
