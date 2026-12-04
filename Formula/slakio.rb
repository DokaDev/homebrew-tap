class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.41/slakio-v0.0.41-aarch64-apple-darwin.tar.gz"
      sha256 "542e5782dc168b3f809ea8f230c6b9e7a05c4c326a9d8cd10fcf9c28fa6d2142"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.41/slakio-v0.0.41-x86_64-apple-darwin.tar.gz"
      sha256 "e10826461e569a9138ea4695956df78eefe9dbb1a8930652d2e3db49cfeb094c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.41/slakio-v0.0.41-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "545fd572a0af3fbbac4a56795be3dbe0e0efb9df0c43288dcc6e529cedd9f5fc"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.41/slakio-v0.0.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71ff12c7052ce342893a88cf03c56b30b3c531560ef30b0dadf895fca3080c39"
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
