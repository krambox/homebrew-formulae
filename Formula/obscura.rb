class Obscura < Formula
  desc "Headless browser engine for AI agents and web scraping"
  homepage "https://github.com/h4ckf0r0day/obscura"

  if Hardware::CPU.arm?
    url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.3.0/obscura-aarch64-macos.tar.gz"
    sha256 "74a613f48712f0d2668599d71819db5087e86e23617b4f4c4fbb498d71d606c8"
  else
    url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.3.0/obscura-x86_64-macos.tar.gz"
    sha256 "5f3f756a7c8f576179527db4f748bc995a9e1239851e52d192dde985e17b35ec"
  end

  license "Apache-2.0"

  def install
    bin.install "obscura"
    bin.install "obscura-worker"
  end

  test do
    system bin/"obscura", "--version"
  end
end
