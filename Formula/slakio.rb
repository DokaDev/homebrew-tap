class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.31/slakio-v0.0.31-aarch64-apple-darwin.tar.gz"
      sha256 "ca6459322bdad2f4d4ddea7a56d8ca248e467a836b0566d1bf60a82d9d348810"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.31/slakio-v0.0.31-x86_64-apple-darwin.tar.gz"
      sha256 "24f5e7d4da3d0a0b4a0bd3a7bcb5da1d66c77f4557a64021523a3cbaf16e69bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.31/slakio-v0.0.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf37ba9e0cd8721b20bf0cc3e0bf7234aaa5a2c164f1dfb4e45b6c3f0bd30d0d"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.31/slakio-v0.0.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5505002343b1d4baf68ab7fff5a3cd046168cdf753baadde52e9e7e0f6a25aa"
    end
  end

  def install
    bin.install "slakio"
    doc.install "README.md", "THIRD-PARTY-NOTICES.html"
  end

  test do
    assert_equal "slakio #{version}", shell_output("#{bin}/slakio --version").strip
  end
end
