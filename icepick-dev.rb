class IcepickDev < Formula
  desc "Pre-release CLI for renting a private RTX 5090 and running an uncensored LLM"
  homepage "https://icepick.mos6581.cc"
  version "0.4.0-dev.32"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.32-mac-arm64.tar.gz"
      sha256 "e881d46985ffe777ebc1404f8881d6e58ea632e93a04ea12113b4b7dbad648a4"
    end

    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.32-mac-x86_64.tar.gz"
      sha256 "d68833749b46b73e56c2b199077d8b218cdb04c313c32d67156ee63be251f4ed"
    end
  end

  on_linux do
    on_intel do
      url "https://icepick.mos6581.cc/dev/icepick-dev-cli-0.4.0-dev.32-linux-x86_64.tar.gz"
      sha256 "624379aa3e06bd4d7e3749bfe5ba5e1d338fa4af6d95c9da8d301281a1105936"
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
