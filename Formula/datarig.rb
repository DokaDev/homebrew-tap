class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.1/datarig-v0.68.1-aarch64-apple-darwin.tar.gz"
      sha256 "9bff4aeaa39701e0c263bfd420b84f58b1ba3100e9b35e292188224332f1c3be"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.1/datarig-v0.68.1-x86_64-apple-darwin.tar.gz"
      sha256 "61d04567536642a3b69904d8aa1e01edaf802b63cbf6306bf755f20986635718"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.1/datarig-v0.68.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b59252e1cae4b72f975e4266523a262a21f364ea9acf9e559ecfade80bdc93d1"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.1/datarig-v0.68.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "722749748785d32a16ce2a7a8caf389b0c3629d7b6a2b21d19e76db774524726"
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
