class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.0/datarig-v0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "6670b101d9966cd91eb12935764699b7abd79645b338ae5ef3840fa0d1d5fffc"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.0/datarig-v0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "49f28bac2cbb2b35704803ddfebe8579b484418ed858c968ae5f61ded9fe5bdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.0/datarig-v0.52.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d9f4943c8459a4bd73367059030b268388019f16acb28c12f399dfcfa88556a"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.0/datarig-v0.52.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ac2d2531c5e94f9802dc3339233895f8fd2e5602b08f2f1bb31ff3ad568c45d"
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
