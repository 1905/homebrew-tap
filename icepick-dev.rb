class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.23"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.23-mac-arm64.tar.gz"
      sha256 "cf53f6e542dde9640ff0d80903d4e357d4cd30dffb6d08f0343bad8747d5d37c"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.23-mac-x86_64.tar.gz"
      sha256 "f7dc6a11676d796f4559f7305e871f3c59929177f421f1a625a6309f1e155745"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.23-linux-x86_64.tar.gz"
      sha256 "e4cc4e459b41739b800464beb21bfb27247507bd9aa1d2110bbf39b124891eb7"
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
