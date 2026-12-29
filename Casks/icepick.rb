cask "icepick" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "e273ade238da5e86d93f2f75857102078f4ee2d7ceeb0561aa08905578623ba1",
         intel: "205cb6a41f7b8a69d65e2b2c76e31e1fe3ab06c61971b3c8e5ef3b86fa5dc0f2"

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
