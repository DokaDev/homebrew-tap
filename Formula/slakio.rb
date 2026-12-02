class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.40/slakio-v0.0.40-aarch64-apple-darwin.tar.gz"
      sha256 "b3cf40f60a372d18b24bf77eb9117df771e2819beb916bf6b7bd9a5574eefa99"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.40/slakio-v0.0.40-x86_64-apple-darwin.tar.gz"
      sha256 "ab1954f733551ad6a9d2bb8dde53cb13f5bceb4c7db7d8618274171be88ea121"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.40/slakio-v0.0.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "283e91447c9b33d91ad1df4cbf4e076d5c609682b7596d25ae5c32da67c2b434"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.40/slakio-v0.0.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a56e6befb6a259ff8bbb9bf4adfe348a191e55ed76b85d2d757ee8fed7af0e9e"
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
