class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.33/slakio-v0.0.33-aarch64-apple-darwin.tar.gz"
      sha256 "4e49ec0a533faf590608371a1c30c7625a93b63053837de7c6a30065f629f059"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.33/slakio-v0.0.33-x86_64-apple-darwin.tar.gz"
      sha256 "4f5a9a3ae7b620fa1baaf0ed63425f04f773ceafab7c81dd6e94d0e24900f493"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.33/slakio-v0.0.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82ee0329a73c1d1418ac965301d9bef566f901d75e37f0d9ec361fc14c4e9ef2"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.33/slakio-v0.0.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e0f9be301ba4838c87c179d5640da2dc9cbe5ec06bd69738fd3365a92402d2a"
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
