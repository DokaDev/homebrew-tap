class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.1/datarig-v0.47.1-aarch64-apple-darwin.tar.gz"
      sha256 "33d4d24dd79f2ed6f52361124e36a6fb781dc7d3c8fa76d5ef15d175c0f7d496"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.1/datarig-v0.47.1-x86_64-apple-darwin.tar.gz"
      sha256 "6e30187f50019425edc7d14d95db3ec0c785c921398bd6f1d7bf35910d382497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.1/datarig-v0.47.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "98012be78167ec02814834325e767e492751b198fa5f55f546a7ec9e9d3d8b74"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.1/datarig-v0.47.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ded992f115065ec5707c4d896cad7cf7b72d2a6b2422956e361676ef3d4d2c4f"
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
