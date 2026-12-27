class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.29"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.29-mac-arm64.tar.gz"
      sha256 "d3d1beb4fc1e086d15db4ae47d723bb48334ebe837077b41039bb02c9e00eb4c"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.29-mac-x86_64.tar.gz"
      sha256 "0a0402f3f2a39f048a9fa047d51bf9b9834de390ad1684c3f0ce9bbc0eeb6fcc"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.29-linux-x86_64.tar.gz"
      sha256 "a60bd08ede396b48127686a8a79a6dff533567f631c73de812edf3ebd194a143"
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
