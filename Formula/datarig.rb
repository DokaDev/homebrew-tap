class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.0/datarig-v0.62.0-aarch64-apple-darwin.tar.gz"
      sha256 "ffd2facf0ac72b9bd624956623a9b77c654b27d643d0ff2c57583d60333784d9"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.0/datarig-v0.62.0-x86_64-apple-darwin.tar.gz"
      sha256 "922c7a2bab5985a217ae71918679125aeef3412ec2d35ea13b1eefc4708124c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.0/datarig-v0.62.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7673fb1ed6f91ab410fda68ac81d734080ea3a417d83c1c05f0fd3f5e2bce1dd"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.0/datarig-v0.62.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd38326f31f9fc79722258cc661f542de56c392bee9c1a2c3d9401936d69dd63"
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
