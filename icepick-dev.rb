class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.22"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.22-mac-arm64.tar.gz"
      sha256 "0c9d50f14a5d789b1ab06a8e48890739c395ce825deb072b318732912178ba1b"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.22-mac-x86_64.tar.gz"
      sha256 "900e4fa0d5c9720f419f3fe6aadfd422a9f9ed22ca331286912755cba33c1c15"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.22-linux-x86_64.tar.gz"
      sha256 "7fb3c66d5fd9d90bc27a66e634311be0c7ff3e9edf7d8ef8802855127cb8ffae"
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
