class Silbercuechrome < Formula
  desc "Fast MCP server for Chrome browser automation via CDP"
  homepage "https://github.com/Silbercue/silbercuechrome"
  url "https://github.com/Silbercue/silbercuechrome/releases/download/v1.3.0/silbercuechrome-pro-v1.3.0-macos-arm64.tar.gz"
  version "1.3.0"
  sha256 "e6772d61086998b1fbcdf225a6ca852d5ba7090dbf52eb7008240b66ab7098a3"
  license "MIT"

  disable! date: "2026-12-25", because: "was renamed to Public Browser, which is free: https://github.com/Silbercue/public-browser"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "silbercuechrome-pro" => "silbercuechrome"
  end

  test do
    assert_match "@silbercue/chrome-pro", shell_output("#{bin}/silbercuechrome version")
  end
end
