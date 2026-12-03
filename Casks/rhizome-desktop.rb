cask "rhizome-desktop" do
  version "0.56.0"
  sha256 "d50ae82164e56755bbf06092ce04229792cf6bf19b3e053f227eb54fa21fe813"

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
