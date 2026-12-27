cask "icepick-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0-dev.25"
  sha256 arm:   "af972b74c23c52bf3d7fb60fbb8244801464ed66763b81a2ed66518f0394ef0b",
         intel: "a36991c16c753b6bd97fe898b86b14e2eebd8403039050a1528d3e4feb2a6924"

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
