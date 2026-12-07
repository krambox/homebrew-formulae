class Obscura < Formula
  desc "Headless browser engine for AI agents and web scraping"
  homepage "https://github.com/h4ckf0r0day/obscura"

  if Hardware::CPU.arm?
    url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.2.8/obscura-aarch64-macos.tar.gz"
    sha256 "399c1359e164a15818af3fc7b4d6831b2ad1ee9b43151e60f30881db96b03736"
  else
    url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.2.8/obscura-x86_64-macos.tar.gz"
    sha256 "f17d82c2f1389126e327f9eaf4b7952499fd28cf0e3000814eee025462323dbe"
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
