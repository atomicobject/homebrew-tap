# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.59.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.59.0/rhizome-darwin-arm64.tar.gz"
      sha256 "ee815f7c775797d6ef9549cc5406024b46b769576288a8a5b7434cc34a936bc4"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.59.0/rhizome-darwin-amd64.tar.gz"
      sha256 "d6c7bd8d3c9b651e106602726e1074637c4c07aad5f1b5cd578b3808b5bb4aba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.59.0/rhizome-linux-arm64.tar.gz"
      sha256 "b07f6f3325530349724130bb6625cf7f3ddbd62739c8c62739c1665fb4a84f8c"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.59.0/rhizome-linux-amd64.tar.gz"
      sha256 "5709fab984a5c9c31d9f34ecf3f323f9d2284d5f2fefb86b7be44b1ab4780712"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
