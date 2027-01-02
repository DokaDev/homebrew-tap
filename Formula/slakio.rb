class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.55/slakio-v0.0.55-aarch64-apple-darwin.tar.gz"
      sha256 "ecf6b3ed7ca98c1dec2aa3e2498e31f5c8b2292e88330ef1501a4c30002d4f16"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.55/slakio-v0.0.55-x86_64-apple-darwin.tar.gz"
      sha256 "01e97e75276e1543b536580441c0c54b8f34e31678053b4535a9c3f42a59ff49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.55/slakio-v0.0.55-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b6d65f6bd805c4378a1cae18c00b16fb9ca7e8688fc2b611d8d2bbc6e4e7b8d"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.55/slakio-v0.0.55-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2da49df6ab5c595e2f03c14c45e46ec6c8b4b4df6ada9c9c1c2c5afdfc47be70"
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
