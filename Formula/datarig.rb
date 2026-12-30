class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.1/datarig-v0.67.1-aarch64-apple-darwin.tar.gz"
      sha256 "4032c3bb8bd1d483703ff7060316c888af53d470441fa7eeee62d3e940faf48e"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.1/datarig-v0.67.1-x86_64-apple-darwin.tar.gz"
      sha256 "56fb25ec513cfae3ed13990daab46e3edf55e6fe303339fc3eb59b5c773d003a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.1/datarig-v0.67.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14a11c24abdc90ce8d239cba1a44acf012e7d9185c0f10d49b01145e0972ac66"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.67.1/datarig-v0.67.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb2ba65faaefc3deb6a0755d66c159f58bca271eb4c2fce7a156862255ef1499"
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
