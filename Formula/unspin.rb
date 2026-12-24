class Unspin < Formula
  desc "Start an Alpine Linux guest from a Ruby Unfile"
  homepage "https://github.com/udzura/unspin"
  url "https://github.com/udzura/unspin/releases/download/v0.3.0/unspin-v0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "e81a9319b0684b351148f12f937efee7ae5389fb429820c9fa65ab454424371d"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on "libffi"
  depends_on "libslirp"
  depends_on macos: :sequoia
  depends_on "openssl@3"

  def install
    prefix.install "bin", "libexec"
    pkgshare.install "licenses", "README.md"
  end

  test do
    assert_equal "unspin #{version}", shell_output("#{bin}/unspin --version").strip
    assert_match "Wardite ", shell_output("#{libexec}/bin/unspin-vm --version")
    system bin/"unspin", "init"
    system bin/"unspin", "validate"
  end
end
