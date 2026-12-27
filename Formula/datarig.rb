class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.1/datarig-v0.65.1-aarch64-apple-darwin.tar.gz"
      sha256 "4fb8a27969bd86de19f2dcabe1ecd51181c83e0db6e4c72745c90d98a5176bb7"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.1/datarig-v0.65.1-x86_64-apple-darwin.tar.gz"
      sha256 "3ade72b89028fc8c2a88c834b4b1462ea2b7cbcc416f6fe4a43c019deed87c36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.1/datarig-v0.65.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f482969ebc0c5c48155bf5d828f0c4b4c575cecc0ccbf17fecbe9e4e1bed35fb"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.1/datarig-v0.65.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d5437f1cd9562658e145695f9b59a24d741715c79e05cf9bd34dfc3daa83fa0"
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
