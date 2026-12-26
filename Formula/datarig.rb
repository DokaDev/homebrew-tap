class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.0/datarig-v0.65.0-aarch64-apple-darwin.tar.gz"
      sha256 "1b5d71612235f1cd87ed9d11b203b1ee625f7a6ba0c8dc083f3dd9c7d8521e46"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.0/datarig-v0.65.0-x86_64-apple-darwin.tar.gz"
      sha256 "bc82629dd5da4879bca822d8d77c705a36f7f54f8b16292115eca7f672f764ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.0/datarig-v0.65.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f20761bd35bda8dedc3c7d9bf73b1a7b1c28f695abc9bb9f44cb8a7725395d28"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.65.0/datarig-v0.65.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf1a9cc3cd8d82e9a5fade3a37c1cb2fd6e829134197f4854a617b42669fb69b"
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
