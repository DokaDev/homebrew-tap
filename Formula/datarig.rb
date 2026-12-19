class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.55.0/datarig-v0.55.0-aarch64-apple-darwin.tar.gz"
      sha256 "ab4465a9d82be41844fdc2df6a6aae29f231c79f0660153e0d50dd3e74d36dff"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.55.0/datarig-v0.55.0-x86_64-apple-darwin.tar.gz"
      sha256 "876ad090a15d06ca5a05bdd4b1eec3490d43070ffe83832d3ca704780ff3a1b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.55.0/datarig-v0.55.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ab0a93d8c7f09b1e802c22147762c1001cc6a5043c62220a35ebd07d176a4e2"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.55.0/datarig-v0.55.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "287084a6589da3e37031367ecebe7d92517b4665ab2363a7e1d8ab35342abca5"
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
