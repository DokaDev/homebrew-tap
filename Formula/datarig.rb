class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.50.0/datarig-v0.50.0-aarch64-apple-darwin.tar.gz"
      sha256 "e77f5377c1136a7afe1820dc257bc6f72d2e63c7313a7e318d5d6d2bb44daeb0"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.50.0/datarig-v0.50.0-x86_64-apple-darwin.tar.gz"
      sha256 "4182d2362461bf4363c48137df4533eaeb405468c3672f88cece8088f65fc76c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.50.0/datarig-v0.50.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a0cadb85a399982fbf6e5c4a457f35f6b778e3cfedb6cac10cdd92a99c31f9e"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.50.0/datarig-v0.50.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0e0368a7dd1d2b2de949e44983464fae4fcc01bfbee42089dbfda2cecc03b9e"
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
