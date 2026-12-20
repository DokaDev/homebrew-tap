class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.57.0/datarig-v0.57.0-aarch64-apple-darwin.tar.gz"
      sha256 "c28bc0519cd6bb3b4ca49ee5e108c331f4ac937e03a974c5e3f47e9067020087"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.57.0/datarig-v0.57.0-x86_64-apple-darwin.tar.gz"
      sha256 "845ad56a97620ec701ae563105db512ec385b0e45e725e5040c9434f5e4d6d1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.57.0/datarig-v0.57.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "599e217a1aa2f005021bebaeb50f0104ad53850a1aea822919026318002dac3e"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.57.0/datarig-v0.57.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34854d1cc5d60c8306a2f2446ac7cbf7d4fe4829ea72328bc5d39004c488a614"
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
