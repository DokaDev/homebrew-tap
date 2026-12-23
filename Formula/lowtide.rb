class Lowtide < Formula
  desc "Memory pressure of your Mac, in a terminal pane a few rows high"
  homepage "https://github.com/DokaDev/lowtide"
  url "https://github.com/DokaDev/lowtide/releases/download/v0.2.0/lowtide-v0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "dcfc34b839cf6a99b67dfb8aa3cd9ee0d58ffe09646220b52468be7ae2874db2"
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
