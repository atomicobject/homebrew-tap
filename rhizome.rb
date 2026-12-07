# frozen_string_literal: true
class Rhizome < Formula
  desc "Repository knowledge graph for agents"
  homepage "https://github.com/atomicobject/rhizome"
  version "0.57.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.57.0/rhizome-darwin-arm64.tar.gz"
      sha256 "34c6404e8da7fd44bc91a295df9b796395677c535ccf94a326213f6ed211c874"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.57.0/rhizome-darwin-amd64.tar.gz"
      sha256 "89797a0f647f0abd40aca99ea814d716c1a1b74867bff02ed2f513d1cdf0a844"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/atomicobject/rhizome/releases/download/v0.57.0/rhizome-linux-arm64.tar.gz"
      sha256 "7f251d70c3e64c0c7bfc7f1bfa0644a6c0304668570cb7eb04a69cf0ac7e56db"
    else
      url "https://github.com/atomicobject/rhizome/releases/download/v0.57.0/rhizome-linux-amd64.tar.gz"
      sha256 "15624cfe164cbb5b5e244b6c0bd61c8d6f0abe1c394ec11a25e04cecaf39ece0"
    end
  end

  def install
    bin.install "rzm"
  end

  test do
    system "#{bin}/rzm", "--version"
  end
end
