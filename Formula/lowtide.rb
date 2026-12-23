class Lowtide < Formula
  desc "Memory pressure of your Mac, in a terminal pane a few rows high"
  homepage "https://github.com/DokaDev/lowtide"
  url "https://github.com/DokaDev/lowtide/releases/download/v0.1.0/lowtide-v0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "97480a4a114c11f8444de23540c3a0780a9dbb35d28006fb70be7aaddd4370f9"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "lowtide"
    doc.install "README.md", "THIRD-PARTY-NOTICES.html"
  end

  test do
    assert_equal "lowtide #{version}", shell_output("#{bin}/lowtide --version").strip
  end
end
