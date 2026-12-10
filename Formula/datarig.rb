class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.1/datarig-v0.49.1-aarch64-apple-darwin.tar.gz"
      sha256 "ac2abcd462439adfbb3cc18459e63c2131443d8e8456daf93cb689624b114f31"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.1/datarig-v0.49.1-x86_64-apple-darwin.tar.gz"
      sha256 "d398b177f53f60b182deed9a69e3a5e5382143b47b9665fa9fd9a02ebffa46ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.1/datarig-v0.49.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4122e29f8cb9be6e54306784f8a1a91d2d9779c21e01754a40b674007a3c3ce8"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.1/datarig-v0.49.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e2eaf2673665324b5052d2c86e6b5c6b9d405fd6912e40a1f5496e9784e985c"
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
