cask "rhizome-desktop" do
  version "0.58.0"
  sha256 "a35e50c5ef2a9de3a83ffcca3784c949d8dfe4bb2649c1e3c7fa545e594727e7"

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
