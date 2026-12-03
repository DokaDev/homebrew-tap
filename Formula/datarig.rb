class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.0/datarig-v0.47.0-aarch64-apple-darwin.tar.gz"
      sha256 "a5fe914ee42f9fafb501048e41072119620b114044b6343de18a02c197757a80"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.0/datarig-v0.47.0-x86_64-apple-darwin.tar.gz"
      sha256 "7e273b848a71bcc32444dd3ee4f29dbb4ed95c8455a16874f8f787fc2bf1c8b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.0/datarig-v0.47.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66e42ac858ace464d38a607df645fd7067c21904687b1dacfa9627fe8dcbc9a9"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.0/datarig-v0.47.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7e19d83a84ad405d8c025c799a5a3add540b4ed312c939b5555412e6bfec2c6"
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
