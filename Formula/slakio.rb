class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.36/slakio-v0.0.36-aarch64-apple-darwin.tar.gz"
      sha256 "c73aa6f25a21ff599233a6e69f26bb18c6fda5353e1e18cb03798831773e2bfd"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.36/slakio-v0.0.36-x86_64-apple-darwin.tar.gz"
      sha256 "29198856cca2f4408292daa993a4179c9b38e9754e144f7f4f705421fe3f8bab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.36/slakio-v0.0.36-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0129b27c4cc2c3fc1d70f00b13c1c85feaafa67f3bdfebdabc3c4e33776bc4ee"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.36/slakio-v0.0.36-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "073afd912e7b85312e7eed37e9d026e894b1329ab80aaa43c93870ba59b8bbeb"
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
