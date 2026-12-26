class Unspin < Formula
  desc "Start an Alpine Linux guest from a Ruby Unfile"
  homepage "https://github.com/udzura/unspin"
  url "https://github.com/udzura/unspin/releases/download/v0.3.1/unspin-v0.3.1-macos-arm64.tar.gz"
  version "0.3.1"
  sha256 "a46c987a7ec5d0d2aaa490b9d631a9935703bbb0da2d1c15648bc84828f395f2"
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
