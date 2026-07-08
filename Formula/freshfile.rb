class Freshfile < Formula
  desc "Remove metadata from images, videos, audio, PDFs and documents"
  homepage "https://github.com/mastrchief05/FreshFile"
  url "https://registry.npmjs.org/freshfile/-/freshfile-1.0.0.tgz"
  sha256 "PLACEHOLDER_FILLED_ON_FIRST_PUBLISH"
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
