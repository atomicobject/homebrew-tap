# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.62.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.62.0/rhizome-darwin-arm64.tar.gz"
      sha256 "b5c14477136d6a81db78cceca1895158cf02028a5fcfc18491ddd21acdfd6521"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.62.0/rhizome-darwin-amd64.tar.gz"
      sha256 "869e3604f30300ce89cdefbf260af235c48e011fbfe6a73f2a7c72514dbda385"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.62.0/rhizome-linux-arm64.tar.gz"
      sha256 "667b95463d6a835c44d7c7670f9ee59a59faaf980e67a2ee31a39d09756cb137"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.62.0/rhizome-linux-amd64.tar.gz"
      sha256 "d543ce9197f958b97d8904ab410c2ddc9d907741988fe46f3e5801f002efb4a3"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
