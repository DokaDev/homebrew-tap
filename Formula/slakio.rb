class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.53/slakio-v0.0.53-aarch64-apple-darwin.tar.gz"
      sha256 "6547f8572bb9dc61f3cc0f581a4cd7056d9313465330aaa9956c9a4198348427"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.53/slakio-v0.0.53-x86_64-apple-darwin.tar.gz"
      sha256 "637f0e0d074f2a1a10136888e7e9fd43a5aea284501495bb54c546747b609b36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.53/slakio-v0.0.53-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47d2d8636ca93147d100987d60cb218637bed05387cb3bfec1ac4066fb2dcdde"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.53/slakio-v0.0.53-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bcb19e135e165c526f50fdc2cc4be985dd0b77ab0159f02f2d330c192ec97d87"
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
