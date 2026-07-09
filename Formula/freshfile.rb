class Freshfile < Formula
  desc "Remove metadata from images, videos, audio, PDFs and documents"
  homepage "https://github.com/mastrchief05/FreshFile"
  url "https://registry.npmjs.org/freshfile/-/freshfile-1.2.0.tgz"
  sha256 "371e392120f3274ba83377ae94e96cb3e4a3475cdbf8ee89fb24dbe69c419312"
  license "MIT"

  depends_on "node"
  depends_on "exiftool"
  depends_on "ffmpeg"
  depends_on "imagemagick"
  depends_on "qpdf"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "exiftool", shell_output("#{bin}/freshfile doctor")
  end
end
