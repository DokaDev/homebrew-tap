class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.42/slakio-v0.0.42-aarch64-apple-darwin.tar.gz"
      sha256 "f0b678207756ff7802de68c5aae739a79cc3bf068d34bdffbdeca20f4aa8583d"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.42/slakio-v0.0.42-x86_64-apple-darwin.tar.gz"
      sha256 "79065045725ad7fb80df8822038cde1d38fdb2c4518af992070591d3e4992756"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.42/slakio-v0.0.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1c35d34c5f771af98e1678f8fa7b22dc9aff133bbbc0b8dc97ca673112f4aa0"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.42/slakio-v0.0.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b259588a66dc8057728c7f1ef7c9aad883d89c6f2260b679e32694899892261c"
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
