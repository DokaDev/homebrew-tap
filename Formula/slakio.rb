class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.49/slakio-v0.0.49-aarch64-apple-darwin.tar.gz"
      sha256 "add3950d659af183c23b161cc4d91d9a94c2dd7cc657ebd3607a697b22a6ea3c"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.49/slakio-v0.0.49-x86_64-apple-darwin.tar.gz"
      sha256 "696c7b277953446c9321a7afaf53e15b5d17201ab6ff46518fc6d99a60019cbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.49/slakio-v0.0.49-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "856ec7566f3f50ac9de9f1cde8d21d7879e1754b8b583febda6e14ba45653b4e"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.49/slakio-v0.0.49-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62e3134c381304b0718e712ab8097694dc3ca455086389d4b0010e1e04195236"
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
