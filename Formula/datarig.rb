class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.1/datarig-v0.58.1-aarch64-apple-darwin.tar.gz"
      sha256 "74ad9a511e63a79c09b76c5dee59a40cc89323ad362d370abeaca49cfb70710b"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.1/datarig-v0.58.1-x86_64-apple-darwin.tar.gz"
      sha256 "8029bf0f38a6703546ce02dcfb78afa7a564a2285433b651ebe24dfdad9f9f5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.1/datarig-v0.58.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68ad97df63e9b441b71503d63661e745bd3952c6ddb34afa98af858932094da9"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.1/datarig-v0.58.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "598cd2e7509da7f73d57f1e3185b3ef68db49a5083afa42476c245c196b9aff2"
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
