class Anemo < Formula
  desc "Fans and temperatures of your Apple Silicon Mac, in the terminal"
  homepage "https://github.com/DokaDev/anemo"
  url "https://github.com/DokaDev/anemo/releases/download/v0.1.0/anemo-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "d2d7ff8684028dd6a8dbc026224b036de7ebc92eed4f6e5c6c0c21a1958238cb"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "anemo"
    doc.install "README.md", "THIRD-PARTY-NOTICES.html"
  end

  def caveats
    <<~EOS
      anemo reads fans and temperatures as you. To control the fans, run it as root:
        sudo anemo
      If anemo is ever killed while it holds a fan, hand the fans back with:
        sudo anemo --restore
    EOS
  end

  test do
    assert_equal "anemo #{version}", shell_output("#{bin}/anemo --version").strip
  end
end
