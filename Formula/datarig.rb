class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.59.0/datarig-v0.59.0-aarch64-apple-darwin.tar.gz"
      sha256 "bd38bb25b81fd1333fe5151b3b0ae49cf5494a5cd0d6a6931efc200e2dc97b91"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.59.0/datarig-v0.59.0-x86_64-apple-darwin.tar.gz"
      sha256 "15755e66a08457b452db61d0dc86aaef91836453b582470277b2f67fdea2313c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.59.0/datarig-v0.59.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b03d60a578564c812714241f7428efd23d782b66fdeb77319f4a737875a4c39"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.59.0/datarig-v0.59.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8545b1d74253bff626d819c97a0d8902729184964ec8ad7c65164e2b919c0ee"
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
