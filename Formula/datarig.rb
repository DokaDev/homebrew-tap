class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.1/datarig-v0.60.1-aarch64-apple-darwin.tar.gz"
      sha256 "09bfaf346964d70a833d2820c6559453ef3237108967ce9b45db9225d9df02ef"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.1/datarig-v0.60.1-x86_64-apple-darwin.tar.gz"
      sha256 "77c591890141e9087a1ff5d77b230eb879016c9d7c72e7356539bd4b82f30bcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.1/datarig-v0.60.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2cd42a2fb1d8bb6549fd39d88d7a00dad32cd7a801e71995e64d86100a3e73a"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.60.1/datarig-v0.60.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15677d446100b83d26066dcc2bc89e9d4908ade85513260bf145e7a3e211b732"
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
