cask "icepick" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "6a37429a8f50b4357aad2ec9a151da318e3930b4721039eeb84795219a90b92e",
         intel: "12348d61d281492758ceb9cd2421cfca8438525c0858ce2eaf17e9bcd3acf5cd"

  url "https://icepick.mos6581.cc/app/Icepick-#{version}-mac-#{arch}.dmg"
  name "Icepick"
  desc "Rent a private RTX 5090 and run an uncensored local-API LLM"
  homepage "https://icepick.mos6581.cc"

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
