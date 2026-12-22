class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.46/slakio-v0.0.46-aarch64-apple-darwin.tar.gz"
      sha256 "e1e286af4c4b12adb723b9dfa01ecbb548eb378b5eb87f691e38fe77eb385f85"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.46/slakio-v0.0.46-x86_64-apple-darwin.tar.gz"
      sha256 "53bb610590ab2de49bd46fd9c42b184095f3d8e4416a563517e61ab207f06494"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.46/slakio-v0.0.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04ef280ef3164f2a217ae127a3f2c395a27cd5baf368deaf54fdf1b05401c396"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.46/slakio-v0.0.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f3a6b6b6248c476679a379d1ca2f93efc2066c62bc303f994c2e6bf1ff233ad1"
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
