class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.26"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.26-mac-arm64.tar.gz"
      sha256 "6010c8414131e62b5eabf404a762b64bf50e239a4a6827c681d22164248a1ac8"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.26-mac-x86_64.tar.gz"
      sha256 "278c96e166880a79b3e60cb9f59a1284ebea3aa9ada7ab1f0831dc90d03b7582"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.26-linux-x86_64.tar.gz"
      sha256 "678a1e49f1ca5b4ce769ada4ffa2161315c1a6b44508be668f673bdadf18b118"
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
