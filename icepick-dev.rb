class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.5.1-dev.34"
  license "MIT"

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.5.1-dev.34-mac-arm64.tar.gz"
      sha256 "368e8bef3908c62620b583b84712f807e6e788869a5a15278dfac640d6fdecee"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.5.1-dev.34-mac-x86_64.tar.gz"
      sha256 "4f74569b5a9fe84363a391b82da6659a0c8b01b94080bfec65c559c5c692007c"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.5.1-dev.34-linux-x86_64.tar.gz"
      sha256 "abe320a4f4fd0109220743a166a83349ab2ee16fa7c9a9e5709c52d0477d4b16"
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
