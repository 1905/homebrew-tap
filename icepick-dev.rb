class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.24"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.24-mac-arm64.tar.gz"
      sha256 "f2dadc7e5dc300e7248e5302144b7d86c71ed9028eba49cd110ac3df64c82a9c"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.24-mac-x86_64.tar.gz"
      sha256 "7a0823039781b0fb7295409a1f6240e40d7471dbc64876baecb2a32c8319e0f6"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.24-linux-x86_64.tar.gz"
      sha256 "1bfbf5d334943925d1ae25b84f6968e596cda1add4743d2d4dd9ecce3265bd1c"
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
