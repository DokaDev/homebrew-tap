class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.43.0/datarig-v0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "f89532637e3aa163b0462e05cfd13e3aec6eb7d5b6d8d2a6e41526a088414ee3"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.43.0/datarig-v0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "76c9dd87a590df1c979478d72da6c17d20e45e03910ff85674c2b3e1f0e06246"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.43.0/datarig-v0.43.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bf409b3155b8ebb9a718d5fa20989b0f56b7faf0e2cd31a94fb8c64b6ddfbe3"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.43.0/datarig-v0.43.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e126194fb094de68cb3f8a888f477b4ac49d5cfcdce942c5883ae026b6fa8169"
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
