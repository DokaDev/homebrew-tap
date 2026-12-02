class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.46.0/datarig-v0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "66a61f20083ca4732f031b57059efb36b996b6e2b4dfec87025507251493d715"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.46.0/datarig-v0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "0012e30bcd8acb230b37f8822e863efbc369375c49b690df65b009bcc7825441"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.46.0/datarig-v0.46.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d2ed2bb918dbb33a62d98c71a84761543f5374b78bcc146c76f3005c6818fc4"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.46.0/datarig-v0.46.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf5b090b5f160a2b48cbcd89fe0153100a74ca0f55365dd0927eca9a2b7cc5d6"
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
