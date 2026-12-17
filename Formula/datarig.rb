class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.1/datarig-v0.53.1-aarch64-apple-darwin.tar.gz"
      sha256 "865e7a5873398fd04c139a020d6c34ceec01d528d4008f48a1aab5e2acaddfb0"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.1/datarig-v0.53.1-x86_64-apple-darwin.tar.gz"
      sha256 "d3703cc5b5ca8d1061e64b96b0cdaeb87ef0de3c0d16ef3df45893ee4dca87e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.1/datarig-v0.53.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e6e3ec9fb1f00b1a3b11683324d6a6e7ca911dbfcfdae5a6bda9de436f7abe6"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.1/datarig-v0.53.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05cf59f51ac8cfbba33da4d3becf16930cbab588f46019bf7bd037ae69f40501"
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
