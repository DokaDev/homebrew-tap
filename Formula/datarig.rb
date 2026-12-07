class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.1/datarig-v0.48.1-aarch64-apple-darwin.tar.gz"
      sha256 "5a261afc931d74a5448099347bd77d729404354174e013dda5bf05ef5201a956"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.1/datarig-v0.48.1-x86_64-apple-darwin.tar.gz"
      sha256 "5703c7180ee67ab3554f27e747914afc3f176b76a4acb2e93182926037b8a83c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.1/datarig-v0.48.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "702c8b65612eabfd43b35129204cfb6c0feedaeb236dbaec8c624e4f15e1259b"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.48.1/datarig-v0.48.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c930451e4e4fe63e4a5bd68f97fd0e469dab8d1ad5904ac854abbce40fd40c7"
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
