class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.28"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.28-mac-arm64.tar.gz"
      sha256 "68652a9d990bc199c687a297b1eb7f05726213db6cde9c65af4fa5ed813124b6"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.28-mac-x86_64.tar.gz"
      sha256 "8ca0b3db8b3b78c34738fc31c42c2b6300c6e4101e576bf9268a3a4b5fbea9c6"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.28-linux-x86_64.tar.gz"
      sha256 "105cd30952e31984de88cf0d50e358852b5a3b861691a84ed6c12f790e0c13f6"
    end
  end

  def install
    bin.install "icepick" => "icepick-dev"
    doc.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/icepick-dev --version")
  end
end
