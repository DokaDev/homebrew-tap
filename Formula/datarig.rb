class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.54.0/datarig-v0.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "8c9c918bf0c8132b3f0420a87010818a9ad2c41f3384c98ccce847b90bdaa913"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.54.0/datarig-v0.54.0-x86_64-apple-darwin.tar.gz"
      sha256 "dc6aae20821d052a868eda3956edf9c3e208fe4dc0de8f25882a30b611dd4077"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.54.0/datarig-v0.54.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aaeecd417926ee155d5e62327bbc2befa79b0d42d0c86da35cbfb34edbb67714"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.54.0/datarig-v0.54.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f93837dfef6d9ec58177ece559c4adb7884cf104039089b31720cb6237d5861d"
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
