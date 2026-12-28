class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.31"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.30-mac-arm64.tar.gz"
      sha256 "71aa27313584b2d442e7ae6baba9207bd6d09d561cb27a8300d370f1af66cb4d"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.30-mac-x86_64.tar.gz"
      sha256 "d3ceb2239bdc0e644e4f2aa410b621b8161698eab747ed9df783619e24e6be6c"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.30-linux-x86_64.tar.gz"
      sha256 "39b95cbb65513f96644cf2fc0c6b820f2fc73cc674e7ad7bb4a6d3398067a956"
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
