cask "icepick-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1-dev.34"
  sha256 arm:   "f73cd594e0893ad14788abfdef8ebbf6e54b56e5dcf74f093eab3593d8e9e983",
         intel: "3b79041888145ec12d3b84a701fac8062ad8f891d366014ce3e05df099d84905"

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
