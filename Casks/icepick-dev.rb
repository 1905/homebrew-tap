cask "icepick-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0-dev.31"
  sha256 arm:   "105cc7d0a135cde352f57da972cc4cc3473826e137896ceb15cbd719ecce0b6c",
         intel: "d22945a9f20d49d73bc0f4a23bb1acb3c68b5c28abb38985a8abe43c62545530"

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
