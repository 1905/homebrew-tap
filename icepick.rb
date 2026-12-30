class Icepick < Formula
  desc "Rent a private RTX 5090 and run an uncensored local-API LLM"
  homepage "https://github.com/1905/icepick"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1905/icepick/releases/download/v0.5.1/icepick-cli-0.5.1-mac-arm64.tar.gz"
      sha256 "1e1e2208e73c9f1da8f9113a73e6b0e742ba4decf7d9fc17fa2f407cf7a9a94f"
    end

    on_intel do
      url "https://github.com/1905/icepick/releases/download/v0.5.1/icepick-cli-0.5.1-mac-x86_64.tar.gz"
      sha256 "3ba422d169f4ffea0c0337cbd6ff61f2681396b0a1e86d5b19a34a1717870e8d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1905/icepick/releases/download/v0.5.1/icepick-cli-0.5.1-linux-x86_64.tar.gz"
      sha256 "690f6457e589d5aa3ac200cb531e6ac394ff2470354eb4bf21b7dd6cf9922581"
    end
  end

  def install
    bin.install "icepick"
    doc.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/icepick --version")
  end
end
