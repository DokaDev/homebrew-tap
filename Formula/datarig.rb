class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.0/datarig-v0.60.0-aarch64-apple-darwin.tar.gz"
      sha256 "9d565faa9bb9c94dac3ddfbae64b656e15c648b70c9acc209bf809eb23663715"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.0/datarig-v0.60.0-x86_64-apple-darwin.tar.gz"
      sha256 "464d6b2519c72fdadffabdf855989990cd354d5579e1072b6c0a0c7d20104016"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.0/datarig-v0.60.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ebd1a3840dab711e9fca68410624c62d70018a0b67493d408834a19735dc6a3b"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.0/datarig-v0.60.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d745c64bbe76a3c214cf409abd65a99c854cd3f9f230cbe877e3914f4e107493"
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
