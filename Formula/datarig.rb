class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.0/datarig-v0.68.0-aarch64-apple-darwin.tar.gz"
      sha256 "080f229c5710339caca5d97819bf38a226895dba03adc0c70d5475bd1be2744f"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.0/datarig-v0.68.0-x86_64-apple-darwin.tar.gz"
      sha256 "6a45935d9f751c4b78048301a824adf25020429f8f9356bcb340fd77299c2d46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.0/datarig-v0.68.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16d7d0ca97d222c7e9c5d494f79ecad5db5b22e8b36ba80efa6cbe69f411d990"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.68.0/datarig-v0.68.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48b152f6ae867cf77cefd5e3c46dc5eb69bc1bdda0d0681b25c3a595675f0b72"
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
