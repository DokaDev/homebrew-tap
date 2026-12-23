class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.48/slakio-v0.0.48-aarch64-apple-darwin.tar.gz"
      sha256 "7204641287dbda077329ee7362f4e48f9928c359d9625e3223f39a6c301c6f86"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.48/slakio-v0.0.48-x86_64-apple-darwin.tar.gz"
      sha256 "7123773af43444a53b7ea17ac16f01aa111aa80a23575f64c684e50d169cd50c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.48/slakio-v0.0.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "617d7d8cd9c65c8152e9161ee2a2cdeb8c56619bd4f8b16f9bdd63b6167b6147"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.48/slakio-v0.0.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81cc6fa0a1298fa05c255cfd64a34bb74377b558d1e2906405228dd48c19c389"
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
