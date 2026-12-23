class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.2/datarig-v0.60.2-aarch64-apple-darwin.tar.gz"
      sha256 "0fd0376648759b527a97feb25e37cd12fed40bb06a23e07b3727d88823dc678b"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.2/datarig-v0.60.2-x86_64-apple-darwin.tar.gz"
      sha256 "fd0406b0b0ab58321c94f58c6db3c1578bba867f2bdd2aa7f0b0c52cee127c61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.2/datarig-v0.60.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b92c90e30bcaa3f7e44499204f2265d7d9a3b4e1dec6107ada6daaa0f2da1d8"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.2/datarig-v0.60.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abaa4d2370f691df62f7d05e811a2e416826ff9a477df93201853ad466701c03"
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
