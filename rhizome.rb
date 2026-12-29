# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.63.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.63.0/rhizome-darwin-arm64.tar.gz"
      sha256 "3113c8cddd27c79bb1ffaa599367eb1522592317945c9ca543b2151bd3fb4636"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.63.0/rhizome-darwin-amd64.tar.gz"
      sha256 "c9dd82c67d9acf7ea1b50428d1d5e81f260d09aa22c6ae2dc44d17beb3da1ae8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.63.0/rhizome-linux-arm64.tar.gz"
      sha256 "e4d871e8d110614d22d301f421593fb39f6019c428f067b1a266954f0c090de9"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.63.0/rhizome-linux-amd64.tar.gz"
      sha256 "cee6bc526af1064cd3eed14945156b0868d18d4708cf9ff5bb59fd4e3464efeb"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
