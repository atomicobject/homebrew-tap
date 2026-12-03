# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.56.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.56.0/rhizome-darwin-arm64.tar.gz"
      sha256 "2ea04f84b4acca36d0445d2c0bb20f8000e6cf5075ba56e9869b11375411c04e"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.56.0/rhizome-darwin-amd64.tar.gz"
      sha256 "0c09196e8055d6298e2a192bdd8434b6a9b3fa48e8c189716738e1b37023f976"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.56.0/rhizome-linux-arm64.tar.gz"
      sha256 "80a8256da41ff83d7b275342ec70ad40b3e052bde38e6bcdecc5d1ec73f29d87"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.56.0/rhizome-linux-amd64.tar.gz"
      sha256 "c95c1f12b08a822d7c60dc4ec46a8b48f7ea68251fa747a2dbf702cef1b14757"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
