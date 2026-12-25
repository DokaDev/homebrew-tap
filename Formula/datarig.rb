class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.0/datarig-v0.64.0-aarch64-apple-darwin.tar.gz"
      sha256 "5420424d660dd58f3aef61272d0aee29a88333058bdf9b96b00dbfdcaa9f388d"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.0/datarig-v0.64.0-x86_64-apple-darwin.tar.gz"
      sha256 "a618eb0e833216029225ebdf6417348d0d058804acd43ac47ab8c632c5ca7daf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.0/datarig-v0.64.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1dfde390a952020243cabb685fd16a8b232821f89434998fc01d526746490e4"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.0/datarig-v0.64.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb6b29efa2cfa82e2593926c76166b1739a5c46426028607184a4b1f7ab25459"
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
