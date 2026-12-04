class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.3/datarig-v0.47.3-aarch64-apple-darwin.tar.gz"
      sha256 "5868fe2550f28c962223dcc890f92d87027c62c4ab722035e1d4a662f6f6b307"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.3/datarig-v0.47.3-x86_64-apple-darwin.tar.gz"
      sha256 "c140663a6b2b91e9d3d3868a615983e2128c5dbda7e061b7d80aeefb72bd35ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.3/datarig-v0.47.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04d774c8c69162be77b50fbd48ae5acfa61c4810d0327b1a5ae3a89b221647b5"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.3/datarig-v0.47.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c886c8776bf24ad3260c0e6a944077ce0a9e27d0848c2c8a62694c8bf8fc8d8"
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
