class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.0/datarig-v0.49.0-aarch64-apple-darwin.tar.gz"
      sha256 "8e3a8e19f6daf2bfe5b537ae3c68b4887e51960bd1d5d8e9b7e94e41b9039063"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.0/datarig-v0.49.0-x86_64-apple-darwin.tar.gz"
      sha256 "cbd2396e8c855410aab583ea61f5d147c69d6597aa7cd57d7b70359eef02a1ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.0/datarig-v0.49.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d81305299436f9571882d2b168f1d811dd3ecbe3c983f4714aa5672975842f0"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.49.0/datarig-v0.49.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c7d816433613f789de173643aae56a3cd9a26aefefc1a2688733a1103c19639"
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
