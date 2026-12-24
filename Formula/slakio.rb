class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.52/slakio-v0.0.52-aarch64-apple-darwin.tar.gz"
      sha256 "a2e7247aec75ee2b1eec063ad353aaaf385a65468c7734ccc90701927c9dbf5f"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.52/slakio-v0.0.52-x86_64-apple-darwin.tar.gz"
      sha256 "e86ccbfe47fc93f771a2ad41be7da9190bbcc52a3e77c044fc1fbed697c92374"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.52/slakio-v0.0.52-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d8dbca094d3bc25be27cf16e9a4a5bb6a1427f4e8b5b2f03d40d21cb0d31ae4"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.52/slakio-v0.0.52-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a341d98b361679db90bdbb985110b441dbb8b047c0788b6ee9093b530f00ffa"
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
