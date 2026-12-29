class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.5.0-dev.33"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.5.0-dev.33-mac-arm64.tar.gz"
      sha256 "374660742ab0d6ca6c4d30a8b09981173e27fc73ca70e6606ce851fe1c2c5505"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.5.0-dev.33-mac-x86_64.tar.gz"
      sha256 "32914a631a76349ae84a8770c3e958847afcbbd34e4be0d5cb75358766c6d1ce"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.5.0-dev.33-linux-x86_64.tar.gz"
      sha256 "cc9dde96502a050ff03546250af7186c8e6408617e254a1adbff970c157af2de"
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
