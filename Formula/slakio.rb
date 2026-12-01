class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.38/slakio-v0.0.38-aarch64-apple-darwin.tar.gz"
      sha256 "e2a4bf17cec6f1a6c2ba4a7a1f5a18b3a84524e796f295f8132b81cd004637b6"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.38/slakio-v0.0.38-x86_64-apple-darwin.tar.gz"
      sha256 "c30f9a79609b806cdf62a823f880bb421984a38d6023c1c920383fa391e46439"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.38/slakio-v0.0.38-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "358b71c257bf777f5e29aa4726cdafc318f583a9249952e301dee94d0fbb6453"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.38/slakio-v0.0.38-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1078ef9f4d273169273aae7b4d38fb49ef0699b363a401af353a1722f1fbb64"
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
