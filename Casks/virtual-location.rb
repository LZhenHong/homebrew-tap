cask "virtual-location" do
  version "1.0.1,2612221749"
  sha256 "df030d42d76f6dfb259d80b2dfdf7005d4ec06588bfe0605ceac61affd6629bc"

  url "https://github.com/LZhenHong/homebrew-tap/releases/download/virtual-location-v#{version.csv.first}-#{version.csv.second}/VirtualLocation-#{version.csv.first}-#{version.csv.second}.dmg"
  name "VirtualLocation"
  desc "Set virtual locations on connected iPhones and iPads"
  homepage "https://edenapps.site/products/virtual-location/"

  livecheck do
    url "https://edenapps.site/apps/virtual-location/updates/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "VirtualLocation.app"

  caveats <<~EOS
    Restore the real location on all devices and quit VirtualLocation before installing, upgrading, or uninstalling. Before uninstalling, also disable the "This Mac" component in Settings.
  EOS
end
