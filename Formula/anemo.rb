class Anemo < Formula
  desc "Fans and temperatures of your Apple Silicon Mac, in the terminal"
  homepage "https://github.com/DokaDev/anemo"
  url "https://github.com/DokaDev/anemo/releases/download/v0.3.0/anemo-v0.3.0-aarch64-apple-darwin.tar.gz"
  sha256 "778dbebf98faeb9562b802a4a05dca42f0fa3e1089ecc4ac41cb4fa0dfaf2bbf"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "anemo"
    doc.install "README.md", "THIRD-PARTY-NOTICES.html"
  end

  def caveats
    <<~EOS
      anemo controls the fans as root: it asks for your password, through sudo.
      To only read fans and temperatures, with no password:
        anemo --view
      If anemo is ever killed while it holds a fan, hand the fans back with:
        anemo --restore
    EOS
  end

  test do
    assert_equal "anemo #{version}", shell_output("#{bin}/anemo --version").strip
  end
end
