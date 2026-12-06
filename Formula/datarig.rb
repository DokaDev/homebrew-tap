class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.0/datarig-v0.48.0-aarch64-apple-darwin.tar.gz"
      sha256 "8f6174a15515ab622c107ae1d777e573f3e5efecc10b3a495d77bf0a7996740a"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.0/datarig-v0.48.0-x86_64-apple-darwin.tar.gz"
      sha256 "cae08af324dfb355e8a44c2466575574cb7927487447cd4212fb39c196ab5ddc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.0/datarig-v0.48.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9c9880d91fc666239d97a6e308d0bc76ffcd2ec0ebec4d8de378e730ccfcf42"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.0/datarig-v0.48.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d9e2d5bdb0272285998e04616cbb7ba3100b0489518639de23cfd945e99f684"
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
