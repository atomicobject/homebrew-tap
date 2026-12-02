# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.55.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.55.0/rhizome-darwin-arm64.tar.gz"
      sha256 "76ce49ed684c2038d859477b75bc7a52c11f1112dcd49466b9821a8cb3728ce4"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.55.0/rhizome-darwin-amd64.tar.gz"
      sha256 "3d5c762c82f5e38e94f2dd47df6ba2975642500b233f40d0b50cfaf65b56cd26"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.55.0/rhizome-linux-arm64.tar.gz"
      sha256 "170106994a1939187a8a02942ff2eb9e9ceccc347f19f9b2bd0397ed7ac2a755"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.55.0/rhizome-linux-amd64.tar.gz"
      sha256 "923c2f8dbd6147527e3a7e5f45a4204caaee55b62c56d42f1ee59773e5fd986a"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
