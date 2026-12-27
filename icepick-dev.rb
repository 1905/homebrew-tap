class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.27"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.27-mac-arm64.tar.gz"
      sha256 "77b8f0360e8b97ecce74f399c2657010dc0bdb712ad0eceeb702800d6d887840"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.27-mac-x86_64.tar.gz"
      sha256 "dd3639f1fe213627627faf6eafe06f975160ac709fc6273b54fa8677968aa1b3"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.27-linux-x86_64.tar.gz"
      sha256 "e00fa375e96ff7abd5e7cc9bc00f70b0808174c06635190e1930b49039ad47e0"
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
