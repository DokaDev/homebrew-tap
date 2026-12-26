class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.1/datarig-v0.64.1-aarch64-apple-darwin.tar.gz"
      sha256 "2ec9788bd5d52ebd9e3802dc257a8871c729fdcc4e9a58b30c6f9fa47aa4952b"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.1/datarig-v0.64.1-x86_64-apple-darwin.tar.gz"
      sha256 "410b567ec67bd14a05485041709bdc03e013c09036cb21937821008a376728fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.1/datarig-v0.64.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3f8b54401feb3f2022f974f64fc77bf26ed78ff6dadcebd7bdcb81383ee0eab"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.64.1/datarig-v0.64.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca15cbcaeb5771b31875764f30fe5df920892b8910ee3a4229862e2b587b9514"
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
