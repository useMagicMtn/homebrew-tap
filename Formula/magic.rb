# Generated from the promoted MagicMtn CLI release.
class Magic < Formula
  desc "Command-line client for MagicMtn"
  homepage "https://magicmtn.ai"
  url "https://magicmtn-cli-993499103295.s3.us-east-2.amazonaws.com/releases/1.4.0/magic-darwin-arm64", using: :nounzip
  version "1.4.0"
  version_scheme 2
  sha256 "d2c84fafc17440b5b69b2d5234d4c5ce549f048669407281b8ab6d66c4df00e0"

  depends_on :macos
  depends_on arch: :arm64

  def install
    chmod 0755, "magic-darwin-arm64"
    bin.install "magic-darwin-arm64" => "magic"
  end

  test do
    system bin/"magic", "--version"
  end
end
