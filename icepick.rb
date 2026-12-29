class Icepick < Formula
  desc "Rent a private RTX 5090 and run an uncensored local-API LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.5.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/app/icepick-cli-0.5.0-mac-arm64.tar.gz"
      sha256 "2ac747d3257b1cb63842f9a109e171008560208d7bf39753d1a06cd56829feb5"
    end

    on_intel do
      url "https://icepick.mos6581.cc/app/icepick-cli-0.5.0-mac-x86_64.tar.gz"
      sha256 "3e331db754e2c2d055c5c36b7be8458c55131a779a5a9533a840ddfb4e239637"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/app/icepick-cli-0.5.0-linux-x86_64.tar.gz"
      sha256 "0b479f89dcc8a41bd85f7a846c771880457cc6ef9f5132e07961cebfaf7f35c3"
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
