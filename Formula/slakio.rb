class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.35/slakio-v0.0.35-aarch64-apple-darwin.tar.gz"
      sha256 "9350739c312ea9f3d27e7a2da4b71fd7beee2a854b73ad0347375d4083b9fcdf"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.35/slakio-v0.0.35-x86_64-apple-darwin.tar.gz"
      sha256 "95bea4118ba48ff0bd447559c91829a00ef962bb89c53672fae54ba727edf567"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.35/slakio-v0.0.35-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f58dbfc6390dfbb7a8538c797d2563af48d2c911fcb87e39e6cb399663f0cf37"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.35/slakio-v0.0.35-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6747db537822456811b1fa5159f4f94d7e57de35c77e2588c41b23c0d9d0d56f"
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
