class Obscura < Formula
  desc "Headless browser engine for AI agents and web scraping"
  homepage "https://github.com/h4ckf0r0day/obscura"

  if Hardware::CPU.arm?
    url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.2.9/obscura-aarch64-macos.tar.gz"
    sha256 "4b3dbc9326c935954c6e7f7f119d5e0919b7e9c8647e713f415b87bd036813ca"
  else
    url "https://github.com/h4ckf0r0day/obscura/releases/download/v0.2.9/obscura-x86_64-macos.tar.gz"
    sha256 "0d5a69b6a6cdecb3632df354962fe539f51640b8e0b8f79476a9134ceab817ef"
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
