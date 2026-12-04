# Generated from the promoted MagicMtn CLI release.
class Magic < Formula
  desc "Command-line client for MagicMtn"
  homepage "https://magicmtn.ai"
  url "https://magicmtn-cli-993499103295.s3.us-east-2.amazonaws.com/releases/1.3.3/magic-darwin-arm64", using: :nounzip
  version "1.3.3"
  version_scheme 2
  sha256 "73621718806de9c4ec36af761b6e2a8a9eafd539d0bd8acf4910a64c0edfbe87"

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
