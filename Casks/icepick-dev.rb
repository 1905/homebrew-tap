cask "icepick-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0-dev.30"
  sha256 arm:   "5b5aecd0c7a301f30508362f34ec5e777a2c02207ba6513a59f7750061003bc3",
         intel: "a2c31799b4d6344ca30652c96c114e47a8dce3555f3028260143287fd5e4b0c3"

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
