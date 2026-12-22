class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.45/slakio-v0.0.45-aarch64-apple-darwin.tar.gz"
      sha256 "c4bd1f1986ad7e99205464fb63d868a0c89fb7c4b0ca1d51c58151c32b3e14ec"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.45/slakio-v0.0.45-x86_64-apple-darwin.tar.gz"
      sha256 "fa6a29cab04a91e5f37358bab9508d09ff9b618aec594f6ab0f3e367e9e4d40c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.45/slakio-v0.0.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "507d89e349a1f1ad72b3d09ba5618f1e6dcc75831748c03a3f97971329be9873"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.45/slakio-v0.0.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a9674491ccc12c0e9bd51f4efa74e39dcc600da23bd2f582b9dac70ceccb1d1"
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
