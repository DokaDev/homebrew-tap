class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.51.0/datarig-v0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "b212cb740caa0903c8eec18a3312c5fc3e9dd7244505ed44e5ccd07b046d145a"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.51.0/datarig-v0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "3d55e8112a2c749600714d84774bb3d3143e5b25f6f672ee57fcc445e72355b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.51.0/datarig-v0.51.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef32735624eb0e9a37d7db3c377678c83f0d9dbd3717785baa733bfe9ec7dd8b"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.51.0/datarig-v0.51.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34bd2e27961c2da6f9fd23dd1d47580f25fe3207a9e19cbd4ac879e1897f9d82"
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
