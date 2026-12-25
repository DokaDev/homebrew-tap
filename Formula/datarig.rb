class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.63.0/datarig-v0.63.0-aarch64-apple-darwin.tar.gz"
      sha256 "23aab807a2c73d64c75a63e71e37e5c903e7a12cb8708260dc9c50f6764272ed"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.63.0/datarig-v0.63.0-x86_64-apple-darwin.tar.gz"
      sha256 "313da215ae1029a0b1d438a597e21a9e9be3f7afe1baaaa5c2263ce3f002faf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.63.0/datarig-v0.63.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efca3e905c33291dc376121310abc2fc5c359f0fcd77eacad93e6743fe9ec48f"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.63.0/datarig-v0.63.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6af7199b5c10ec3c70dbc94978a0a2c7f6e4c6a15f1cec2cf6de9e3bc73f2f8e"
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
