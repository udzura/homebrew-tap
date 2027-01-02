class Unspin < Formula
  desc "Start an Alpine Linux guest from a Ruby Unfile"
  homepage "https://github.com/udzura/unspin"
  url "https://github.com/udzura/unspin/releases/download/v0.4.0/unspin-v0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "07214ace376b0aed62d1374d52412ba638a2a5c250a58740e58c84bbe2ea4ec8"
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
