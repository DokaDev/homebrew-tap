class Slakio < Formula
  desc "Unofficial terminal client for Slack"
  homepage "https://github.com/DokaDev/slakio"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.39/slakio-v0.0.39-aarch64-apple-darwin.tar.gz"
      sha256 "7829a39c41e7a8a769564a067c587197612b720c67399278cb0fc1ab2efbf4ca"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.39/slakio-v0.0.39-x86_64-apple-darwin.tar.gz"
      sha256 "3160d4bc1dce16316c8000695cce0d03916e8b6fc6c9ca47d81ded74a1267098"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.39/slakio-v0.0.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39eb89f45dc2b3c48fc5e7fb0f6fec3d8196e39c53a6234355ad27ddc455eeed"
    end
    on_intel do
      url "https://github.com/DokaDev/slakio/releases/download/v0.0.39/slakio-v0.0.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26f14685a04d23fe856bf83335ace0c6f9c630f90d7f6dc7369dc780306b41de"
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
