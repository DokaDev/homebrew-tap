class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.45.0/datarig-v0.45.0-aarch64-apple-darwin.tar.gz"
      sha256 "13b416ceccf030c7329dd67b62f20e60119fb5af9e63e98288c6d2dc77c6bbb9"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.45.0/datarig-v0.45.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d47ad2e51a0e4c93491d3eff769da11c591d8b4c9ed1aec5ab387955813980f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.45.0/datarig-v0.45.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8d01f1f1b4b896819072517706e12f3784ce2ceb38e2093be028af65f86a8eb"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.45.0/datarig-v0.45.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f676c1c341ef9a3226cbbd862509c2466a0c442544ae27dfe8a9829d00a46fd"
    end
  end

  def install
    bin.install "datarig"
    doc.install "README.md", "THIRD-PARTY-NOTICES.html", "licenses"
  end

  test do
    assert_equal "datarig #{version}", shell_output("#{bin}/datarig --version").strip
  end
end
