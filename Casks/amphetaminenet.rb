cask "amphetaminenet" do
  version "1.1.0"
  sha256 arm: "3c42de909a6269e92af227e1e966ccc66cb2a2c2937dc34531ed8a75af08ec0d", intel: "11fc145dbaa3fbad4399a867470d0ee821bcab225262f3dd67175e20ea3d1fb3"

  on_arm do
    url "https://github.com/RASLK/AmphetamineNet/releases/download/v1.1.0/AmphetamineNet-1.1.0-macos-arm64.dmg"
  end

  on_intel do
    url "https://github.com/RASLK/AmphetamineNet/releases/download/v1.1.0/AmphetamineNet-1.1.0-macos-intel.dmg"
  end

  name "AmphetamineNet"
  desc "macOS menu bar utility that keeps your Mac awake"
  homepage "https://github.com/RASLK/AmphetamineNet"

  app "AmphetamineNet.app"

  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-cr", "#{appdir}/AmphetamineNet.app"],
                    sudo: false
  end
end
