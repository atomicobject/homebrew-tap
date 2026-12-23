cask "rhizome-desktop" do
  version "0.61.0"
  sha256 "0e2f0827e391e1a3f9d1df5b9f45a8b2f5bc34fe7e173b7e7806cf8e55d8940a"

  url "https://github.com/atomicobject/rhizome/releases/download/v#{version}/Rhizome-macos-arm64.dmg"
  name "Rhizome"
  desc "Open repositories in Rhizome"
  homepage "https://github.com/atomicobject/rhizome"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Rhizome.app"
  binary "#{appdir}/Rhizome.app/Contents/MacOS/rzm"
end
