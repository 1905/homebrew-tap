class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.30"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.30-mac-arm64.tar.gz"
      sha256 "15f1b9f65a7b17bc101f312d4d03312c57bbbd0e254a88018ffd0db4e8d30120"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.30-mac-x86_64.tar.gz"
      sha256 "e1dceb35c09bcdcaec669c216a7c4510d920f7d5f1942777be86d6165c0d07e6"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.30-linux-x86_64.tar.gz"
      sha256 "387b00a11d7cc6f9b0704f10ce642b1f1a942291bb2eec1e36153badc6025c60"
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
