class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.30/slakio-v0.0.30-aarch64-apple-darwin.tar.gz"
      sha256 "090959b5f1ffe29d27cd4535f7db4a30994ebf11f707d94e10eb0ef3cd329881"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.30/slakio-v0.0.30-x86_64-apple-darwin.tar.gz"
      sha256 "8a6db2da89733bab49682566ec75be782837231527c51e78bad8b541e1714643"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.30/slakio-v0.0.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37076a71bc30a339cbd0aad3c3346dda5e677bed7461392ce65c7d44440126a3"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.30/slakio-v0.0.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57dfc0229c3b297f08349701b845637fca2fbd72e42cad5c7de247ec32857fb3"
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
