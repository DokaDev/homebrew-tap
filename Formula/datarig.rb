class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.0/datarig-v0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "8d4babea4d46fd3743fb82a73d5e94e6d8cb0c425c7c2f2553e4ce0455de0f67"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.0/datarig-v0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "6f6c52bafca3f3fe766df964d4209e2fc1756f1a56f5f669cb38dfa808e084ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.0/datarig-v0.53.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8291b2224fd686f99f2c9b7d156442e9b8f0d54a0c801eb7fbec8e332c75a3ca"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.53.0/datarig-v0.53.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a9beab8d8fad321ce53679070505d8a121b92b20c0118beacafeb53835c5602"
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
