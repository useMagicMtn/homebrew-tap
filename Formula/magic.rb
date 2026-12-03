# Generated from the promoted MagicMtn CLI release.
class Magic < Formula
  desc "Command-line client for MagicMtn"
  homepage "https://magicmtn.ai"
  url "https://magicmtn-cli-993499103295.s3.us-east-2.amazonaws.com/releases/1.3.2/magic-darwin-arm64", using: :nounzip
  version "1.3.2"
  version_scheme 2
  sha256 "4ae003bc93d42ba8964989af78f660e8455667f9b355fb14ceb6e987132e7ce2"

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
