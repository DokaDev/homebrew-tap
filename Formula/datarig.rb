class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.66.0/datarig-v0.66.0-aarch64-apple-darwin.tar.gz"
      sha256 "08df586fa99b4f6ade6a3f7b50195e0f7d765eb5b1795d8c6b0ec2cd831ecd8b"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.66.0/datarig-v0.66.0-x86_64-apple-darwin.tar.gz"
      sha256 "df4473cbc065fa709db5514d1bcca63986592a9ce549ac57689bfd73972c8eb5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.66.0/datarig-v0.66.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17375dd8f9f4afae11d96884552936c446c0df16a1bd273557e1bd96d7d29fc0"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.66.0/datarig-v0.66.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68d46ee2b5218bf3a5d5964ca9c2f11936aed2eaa81319871a6864725260bdb6"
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
