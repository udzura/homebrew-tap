class Unspin < Formula
  desc "Start an Alpine Linux guest from a Ruby Unfile"
  homepage "https://github.com/udzura/unspin"
  url "https://github.com/udzura/unspin/releases/download/v0.3.2/unspin-v0.3.2-macos-arm64.tar.gz"
  version "0.3.2"
  sha256 "58acfaf719262e3bee0316d7719c4891581b87df7ed6a785c1ba38baf2f58caf"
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
