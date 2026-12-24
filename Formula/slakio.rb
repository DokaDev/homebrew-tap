class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.50/slakio-v0.0.50-aarch64-apple-darwin.tar.gz"
      sha256 "4730e3b7e851fc45b2e920f9eff8aedc8648ad57b48e79acc10d1399ebcfa9fd"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.50/slakio-v0.0.50-x86_64-apple-darwin.tar.gz"
      sha256 "f11dba4986d3f2c9c6c9dc39a956dbdf47bf61f0fc7cad24e464928ae9e55c94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.50/slakio-v0.0.50-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fd71c1a3ead8071bf7170e6e90aad02cd046642395a44cfaaa33172afbb3bca"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.50/slakio-v0.0.50-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb6de5916fa69c92940d174771dedfe5c83516fcfbef557b699485e2d91baa08"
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
