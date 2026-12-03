class Datarig < Formula
  desc "Full-featured database client for the terminal: light, fast, safe"
  homepage "https://github.com/DokaDev/datarig"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.2/datarig-v0.47.2-aarch64-apple-darwin.tar.gz"
      sha256 "ad40073ef481912f0fc76f4b8e6f48c6e1d4e65929981d725dd9d9384197b576"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.2/datarig-v0.47.2-x86_64-apple-darwin.tar.gz"
      sha256 "d9864be705b857d0bffdb8ec03189ad4ae72862db3a3650e5a8517b1474e10c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.2/datarig-v0.47.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca1a7a857b486a393e7118e486e4fa83ada7a05006663c2328651c9f760e2533"
    end
    on_intel do
      url "https://github.com/DokaDev/datarig/releases/download/v0.47.2/datarig-v0.47.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f31e73e3bcece6a1bd8505e94511bac3168506a1f142c203d94ab55c59c14c67"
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
