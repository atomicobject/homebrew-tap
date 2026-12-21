# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.60.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.60.0/rhizome-darwin-arm64.tar.gz"
      sha256 "9d8bdc7c7411ace02fe7bba160913b805805c00bbad5c28d9a6630a4fc76dd07"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.60.0/rhizome-darwin-amd64.tar.gz"
      sha256 "47fb23f8c6c827b1a6f3953241e573b10bb71ebabaf2968b186c712693b20985"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.60.0/rhizome-linux-arm64.tar.gz"
      sha256 "ef5471314120d5ee9d9f90bb8898fe40ef2773f5d620dcc07978fae01dab49d5"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.60.0/rhizome-linux-amd64.tar.gz"
      sha256 "28032522cf3fe75779679eeb7bdcaae770ed87da88b44a2d0d9b2f6ce06ec908"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
