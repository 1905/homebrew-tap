cask "icepick-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0-dev.33"
  sha256 arm:   "9ed1775c0d52026216204f88b1a470cba825cb7bc795596b4e9fff0fed662531",
         intel: "653826a5e3f9b740965f901a30ca47419d34069044d67e150e6cbe0a39b593f6"

  url "https://icepick.mos6581.cc/dev/Icepick-Dev-#{version}-mac-#{arch}.dmg"
  name "Icepick Dev"
  desc "Pre-release app for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"

  depends_on macos: ">= :sonoma"

  app "Icepick Dev.app"
  binary "#{appdir}/Icepick Dev.app/Contents/MacOS/icepick", target: "icepick-dev"

  zap trash: [
    "~/Library/Application Support/Icepick Dev",
    "~/Library/Caches/sh.icepick.app.dev",
    "~/Library/Preferences/sh.icepick.app.dev.plist",
    "~/Library/Saved Application State/sh.icepick.app.dev.savedState",
  ]
end
