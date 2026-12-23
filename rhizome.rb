# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.61.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.61.0/rhizome-darwin-arm64.tar.gz"
      sha256 "11a1d53da87b62bb10359d542797fb7848d0be70cabd9da7a1f8c39abd570fb3"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.61.0/rhizome-darwin-amd64.tar.gz"
      sha256 "1d2b2d0307da475d8c312cec5bcf3afccf56ff30c37397a05bf97df73bfb8f34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.61.0/rhizome-linux-arm64.tar.gz"
      sha256 "b556f51325f764960e02852978acd5dd19a5b0c42dfb44d6f3ad63fbf3f94a88"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.61.0/rhizome-linux-amd64.tar.gz"
      sha256 "82dfcb4c06850db907a86472333a545f08b3fd4e7ca9a7f7cf8a7f238c9a4932"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
