cask "icepick-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0-dev.23"
  sha256 arm:   "f87098d8c0974c15c4cdcc458e9dda411b594abcbdea6831a328f63ea8b46544",
         intel: "cec3c044d542720536e7f7911d62825c10775f7bbd8deded3c6c74fd0b3136e0"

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
