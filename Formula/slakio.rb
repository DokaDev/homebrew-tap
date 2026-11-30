class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.34/slakio-v0.0.34-aarch64-apple-darwin.tar.gz"
      sha256 "542f1060f359308794498294b844d8275c30c76586f8adb16f951d4e4f2b99b8"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.34/slakio-v0.0.34-x86_64-apple-darwin.tar.gz"
      sha256 "b8cba39d81058348dc1a1aab66f058bee6aefe56de11ec6eca6a858f159ae3ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.34/slakio-v0.0.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3301dc7ba88f18a10073af175dd6a0e47b9c5823b1a5dac18dd90a92e04328e1"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.34/slakio-v0.0.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "819db5cba4699f0221102cfe947f9c927a3adcb116cbc47b5145854847aa1453"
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
