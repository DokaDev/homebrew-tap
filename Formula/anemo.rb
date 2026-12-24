class Anemo < Formula
  desc "Fans and temperatures of your Apple Silicon Mac, in the terminal"
  homepage "https://github.com/DokaDev/anemo"
  url "https://github.com/DokaDev/anemo/releases/download/v0.5.0/anemo-v0.5.0-aarch64-apple-darwin.tar.gz"
  sha256 "0d11ce700344ab9dd5c372c08a5225e8a2eb00694848b4dea6f7a35d26a601ba"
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
      To have fans follow their curves with no anemo open, install the daemon:
        anemo daemon install
      It keeps its own copy of anemo: after brew upgrade, run that again.
      Before brew uninstall anemo, take the daemon away:
        anemo daemon uninstall
    EOS
  end

  test do
    assert_equal "anemo #{version}", shell_output("#{bin}/anemo --version").strip
    assert_match "uninstall", shell_output("#{bin}/anemo daemon --help")
  end
end
