class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.61.0/datarig-v0.61.0-aarch64-apple-darwin.tar.gz"
      sha256 "01fe1433f7bee30eee0673c31dbc5a3fbed29c511d4edea9fe41a479e7081af7"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.61.0/datarig-v0.61.0-x86_64-apple-darwin.tar.gz"
      sha256 "516d807a65fb30edfda47fc3eb0df8d84fb473927603f75d3efc79aad1f9b72d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.61.0/datarig-v0.61.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74faac85c9e5f8968ca10fcd42819e94a44b8a09082fe37b7611c3b0ca915d85"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.61.0/datarig-v0.61.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d69108b7de09315655cbdbfdab2144ebd1b9a6dc19b3f7bc71b74289dd0f75d"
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
