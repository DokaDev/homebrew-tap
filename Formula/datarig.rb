class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.0/datarig-v0.67.0-aarch64-apple-darwin.tar.gz"
      sha256 "8545e0dfb7dddd88ba31c8704db19dc1823304a979bac2e3f6f3dc8f2faef794"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.0/datarig-v0.67.0-x86_64-apple-darwin.tar.gz"
      sha256 "cfb0ed0e34a2182df818544cc6e93d7c114f7f43cfa359a761b69e15b05e79fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.0/datarig-v0.67.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5338091a6351bb4a3a86da20d6bc9e5d91eceb5ee1e6d6dfd2595f35a2ff20e3"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.0/datarig-v0.67.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76fb66a9f281f8cba22e1ebc3bd54605d1e83344152cb2091c0837f5602f004b"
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
