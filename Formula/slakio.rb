class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.54/slakio-v0.0.54-aarch64-apple-darwin.tar.gz"
      sha256 "25ff59c9255b63af01b1f82b01ab0d54763fc1f1e9888a229d4687e716e5b474"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.54/slakio-v0.0.54-x86_64-apple-darwin.tar.gz"
      sha256 "5d724e6d614ace253060a4f3978b23225fcf4fcbc96c0172caebe4100c07d9f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.54/slakio-v0.0.54-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb451b43e7b0075e70570872e7484a13baef61ae2d78be80a27287176977863f"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.54/slakio-v0.0.54-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "def771296ab18d6513656bc67da64e918122d18c183841085887fbd163bf0d7d"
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
