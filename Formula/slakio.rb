class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.44/slakio-v0.0.44-aarch64-apple-darwin.tar.gz"
      sha256 "d2fd88f7cd11ade716215fdae4c91aa55a49f5dc671d6dffaea354d135347c55"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.44/slakio-v0.0.44-x86_64-apple-darwin.tar.gz"
      sha256 "a9a64d3cb6831cf078c08a21e9aa7f3da15129743b36008096433e679d5c7a32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.44/slakio-v0.0.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae39ccc3b5c0d4f0274b5e1481850ff5ac1ca9b6f9b1cf6c3abf3fa753c191c8"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.44/slakio-v0.0.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "084a43c3e96486bf3147b4fb6b7449e0b73504ef6b1639771a07e46705302746"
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
