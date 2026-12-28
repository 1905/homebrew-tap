cask "icepick-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0-dev.32"
  sha256 arm:   "03cf9bb163a89401237e88b689292d85158ef3b8131c4d930faa1bccddf08898",
         intel: "04e9aa9a2f9bbff99d7b76ddada1116c46c592b2d0826e7c02bf9ddcd395bd62"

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
