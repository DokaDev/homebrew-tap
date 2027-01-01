class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.2/datarig-v0.68.2-aarch64-apple-darwin.tar.gz"
      sha256 "edd682045f13a1f40660cafe71ad6a7aa98323173e36d5e2862455794f0d55f7"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.2/datarig-v0.68.2-x86_64-apple-darwin.tar.gz"
      sha256 "8e0e4fa244fc0770e6a8f30b16794bc8cf8fab4bef7bc70a5886ab7cf23456c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.2/datarig-v0.68.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "12695d16ef5bbef0b413488b938202b7f310ffb5cf9e289ba1e59bb14bd3adca"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.2/datarig-v0.68.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "022fca5ebbdabce5c01d856e9e189ba3e118c3bbe32aeb8b9b86ffae29747c53"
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
