# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.58.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.58.0/rhizome-darwin-arm64.tar.gz"
      sha256 "f53437d6b553f504cc66522574b61d28c0fb096c207f52a2fc7df4f2214b8367"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.58.0/rhizome-darwin-amd64.tar.gz"
      sha256 "08d3e8b7974339b8acccfc44083d8d5af5cfc6b022d59fe6947f05ab9f1ad134"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.58.0/rhizome-linux-arm64.tar.gz"
      sha256 "3dda57277a955bef985d398cdef6dafc82bb89796c9a165569d7cb40e9293e2b"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.58.0/rhizome-linux-amd64.tar.gz"
      sha256 "2f5bf86e41a404beca2a8847b04a0758bdc5376e1cab9a7b94a52f0a05e97791"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
