class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.1/datarig-v0.62.1-aarch64-apple-darwin.tar.gz"
      sha256 "33e3aaf1caadb3ce7e62352c31da63b2027edef653e4814300726cfddd13b4bd"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.1/datarig-v0.62.1-x86_64-apple-darwin.tar.gz"
      sha256 "f633122211508313caaa708945958755d3fb50ad4f1deae0772fb3662148339e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.1/datarig-v0.62.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c76dd648e9100ad970d87334ee72244b3bf037c3d23d09bdf972c837ba4d4074"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.62.1/datarig-v0.62.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c54268e3c5077a588ac8f1497de42b5d7ba4410e37913e3781179619ced291e"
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
