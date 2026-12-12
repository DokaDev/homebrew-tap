class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.43/slakio-v0.0.43-aarch64-apple-darwin.tar.gz"
      sha256 "add71c34fcc97e02dce9ed3dd6ef93d7d1cefdd6b1acd8e615267a9b30ff9646"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.43/slakio-v0.0.43-x86_64-apple-darwin.tar.gz"
      sha256 "a9ecf841a87c614795719bc3fc5cd35209f57ecdfbafcdcb84aafc178acb2d98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.43/slakio-v0.0.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a117452c3bd8956b009c90f1ab49e7ebe398a910e8dfd6162873cba60c7d4ab"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.43/slakio-v0.0.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e8150e75a9fe15835fb5fc2d3525c2f10492aa715647d66599a7dbafbc04cf2"
    end
  end

  def install
    bin.install "slakio"
    doc.install "README.md", "THIRD-PARTY-NOTICES.html"
  end

  test do
    assert_equal "slakio #{version}", shell_output("#{bin}/slakio --version").strip
  end
end
