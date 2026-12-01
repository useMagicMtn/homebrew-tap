# Generated from the promoted MagicMtn CLI release.
class Magic < Formula
  desc "Command-line client for MagicMtn"
  homepage "https://magicmtn.ai"
  url "https://magicmtn-cli-993499103295.s3.us-east-2.amazonaws.com/releases/1.3.0/magic-darwin-arm64", using: :nounzip
  version "1.3.0"
  version_scheme 2
  sha256 "9130ef40eabb7413ae28b0d2b0c40e1c1e418451d2812b45431a1ade0b37a639"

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
