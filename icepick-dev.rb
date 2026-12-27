class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.25"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.25-mac-arm64.tar.gz"
      sha256 "fb79952ce06f943938b003fd14a84d80189cb5e3a480ace840429667577e7a2b"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.25-mac-x86_64.tar.gz"
      sha256 "cd7fcfdbdba29e4a2b4b22fae1484db023cfc1e1c6ec7a63fb227f2d244d0841"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.25-linux-x86_64.tar.gz"
      sha256 "7c97705315ce39f9dc3a272b72dc63749a8232f6ae50217cfcf489fc686397fc"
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
