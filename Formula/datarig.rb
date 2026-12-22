class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.0/datarig-v0.58.0-aarch64-apple-darwin.tar.gz"
      sha256 "5eeb2f5a840b527af150f272734e43eeaae36758d2627ae684a2cb1d103ad437"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.0/datarig-v0.58.0-x86_64-apple-darwin.tar.gz"
      sha256 "e9b2d670dcb953bc846498d37d8d29dc403ad862be42c0bf13a6dd259888e28c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.0/datarig-v0.58.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ae357fd0fbfbe6320061022368b25509d8321caf7d3f1093180240de4c89a72"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.58.0/datarig-v0.58.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8180fb107ac0a4f0cf52beff95c33961a9f4a6fac1740e34a9758d7d20bbbc39"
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
