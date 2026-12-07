class Freshfile < Formula
  desc "Remove metadata from images, videos, audio, PDFs and documents"
  homepage "https://github.com/mastrchief05/FreshFile"
  url "https://registry.npmjs.org/freshfile/-/freshfile-1.3.1.tgz"
  sha256 "609b51a5b96dbf9aa962ffdcfad446e971b7dd6783340a61c925e664b9ed452f"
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
