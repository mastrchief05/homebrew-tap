class Freshfile < Formula
  desc "Remove metadata from images, videos, audio, PDFs and documents"
  homepage "https://github.com/mastrchief05/FreshFile"
  url "https://registry.npmjs.org/freshfile/-/freshfile-1.0.1.tgz"
  sha256 "3ad73815b4bacf45f988e3e00461f80bb8a20742821f394a944be22ea0e83305"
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
