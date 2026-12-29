class Icepick < Formula
  desc "Rent a private RTX 5090 and run an uncensored local-API LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/app/icepick-cli-0.5.1-mac-arm64.tar.gz"
      sha256 "9fe340a39a4122331360d8be38f399efa1eb375c7b3f9ab969e2a846757a369c"
    end

    on_intel do
      url "https://icepick.mos6581.cc/app/icepick-cli-0.5.1-mac-x86_64.tar.gz"
      sha256 "7cd45dade9aeddb999740ff1c889769a713355ddd9ec303daa61336ba6e88ebe"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/app/icepick-cli-0.5.1-linux-x86_64.tar.gz"
      sha256 "86f113d0023789035f32eb212968c38fd5ec71c555cc1101e93273e6301567f1"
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
