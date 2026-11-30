class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.44.0/datarig-v0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "45a855baca5af89306b9552e423b6aaa34caa0cb2ab33ea4b16a65b37e6d15ea"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.44.0/datarig-v0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "68ee374f74d3b4a0b2d269320f6ef44a3271dd0355649127127b0eb30b35880f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.44.0/datarig-v0.44.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10d2d35d7f82a66ee959b445a148a874eaab12c1af89b98030d4d63af6d8f3b3"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.44.0/datarig-v0.44.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d8f28dac2aa518cfa0b37a914563df09ccabf44daba316ea4fcd41527127e53"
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
