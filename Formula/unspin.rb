class Unspin < Formula
  desc "Start an Alpine Linux guest from a Ruby Unfile"
  homepage "https://github.com/udzura/unspin"
  url "https://github.com/udzura/unspin/releases/download/v0.2.0/unspin-v0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "4049a1a955f2fc0c82d4c5d0039f51b1406da9b42a07858391999e3c02761531"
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
