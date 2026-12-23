class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.47/slakio-v0.0.47-aarch64-apple-darwin.tar.gz"
      sha256 "d304aeb034f8f6d2448f7f5ebc2ff4ee3763e86e5848d208b10f8202ff26836b"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.47/slakio-v0.0.47-x86_64-apple-darwin.tar.gz"
      sha256 "ba9044a2554333e1213a0c795c72ba0c6fed6a72bef24be3af75494390134c7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.47/slakio-v0.0.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32835453458d78b06950465ddc70e3ddaadf5f6670b880d846df4732f8d58c4d"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.47/slakio-v0.0.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd3a112531fcfe3aa998e1af7690eea2124851dff3f65ff937d8f4c542403c73"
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
