class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.56.0/datarig-v0.56.0-aarch64-apple-darwin.tar.gz"
      sha256 "e6be563df50195881f253299295356ad5219a92b1cc9dc4e29fdb56a8766e5c2"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.56.0/datarig-v0.56.0-x86_64-apple-darwin.tar.gz"
      sha256 "088c9da3a271b9caec0b487991bb0c7a5a835205202f19343bc069f293ec07ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.56.0/datarig-v0.56.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9ac55ce1544b6406dab365e984027721cba51b252592bb5388fa7932ee089e2"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.56.0/datarig-v0.56.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59bcff39b60bbbe81b52ec8dceddfe5a57d2921cd1e0ea23570e1a7dbdffd3b9"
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
