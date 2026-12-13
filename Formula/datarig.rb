class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.1/datarig-v0.52.1-aarch64-apple-darwin.tar.gz"
      sha256 "146b4ec4d4858b2e9bb1f1b55104c1eb805a48621c0518eb9cb5002271801809"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.1/datarig-v0.52.1-x86_64-apple-darwin.tar.gz"
      sha256 "8c09b07f6ca073cae9b4973a362dcf15d78dc48995d7da44d8c0098a6079ec5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.1/datarig-v0.52.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9720d348cc6e7d154e71c383b940acc0c3e900291f8faa577e2f736004e7189e"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.52.1/datarig-v0.52.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ab4213bb5023e4045f53e0ce694dea8d8305a480950432e7a27b3247592bf72"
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
