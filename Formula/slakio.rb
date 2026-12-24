class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.51/slakio-v0.0.51-aarch64-apple-darwin.tar.gz"
      sha256 "7d57aec224c3197059da1505b9ffc457dd5770c3652e4201e4bb4bf32c3d6b25"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.51/slakio-v0.0.51-x86_64-apple-darwin.tar.gz"
      sha256 "e21bf363d5764d212ecdae223055fe0493baa761e5b88a9fa35f695ce585b15f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.51/slakio-v0.0.51-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66a84e0932c76916143c634c0f31657aed645854ccef9fcff94c4b6db1c35804"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.51/slakio-v0.0.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "daf0695e306330468e370b16f752fed6ba0d0b472ec45df9513396e210279ee2"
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
