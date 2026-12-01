class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.37/slakio-v0.0.37-aarch64-apple-darwin.tar.gz"
      sha256 "67e5ed3b8aa6208cf395d5bbb22f1a9bb68291fdb4bf347d1bbd8ccbe064bfcb"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.37/slakio-v0.0.37-x86_64-apple-darwin.tar.gz"
      sha256 "f96ad2692bddf72d86c877a4d68edf0703046e0684215569ff7f3bd07e4522dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.37/slakio-v0.0.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8082466d488311e0d6a5c3f9820171dccb2bea06e99c55b9a6acff861c0f1124"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.37/slakio-v0.0.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3242656188ec59258b850e1ab84df6dd879f394445b4d369d066e6b3561c35b1"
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
