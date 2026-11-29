class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.32/slakio-v0.0.32-aarch64-apple-darwin.tar.gz"
      sha256 "57e93bb98923c2b6bbad6c5cc5ed9094970a5b07ec7de7b5eb43cc148ad804be"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.32/slakio-v0.0.32-x86_64-apple-darwin.tar.gz"
      sha256 "986cca3d7e34a2a6bba02d55f6e1a36f6fd6403cdebf3d7678b1c9358362892f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.32/slakio-v0.0.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f75e25e067718ce1e0abba24cc881fd09adb455255cf44984b14a91eebfb8f7"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.32/slakio-v0.0.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efae23398175fcf6d0df2768561ee2ffd4b6f79ceb34a4faa85fb70454f7d2d6"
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
