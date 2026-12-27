cask "amphetaminenet" do
  version "1.3.0"
  sha256 arm: "0f406a19195845a7e70b32b974fc08a86ee647c869e2dc7bb5358c8d2fff6011", intel: "51dbf2c82a1e94da2d91f43ce50377554f95cc92b5e4dfda585e3be34e3204d4"

  on_arm do
    url "https://github.com/RASLK/AmphetamineNet/releases/download/v1.3.0/AmphetamineNet-1.3.0-macos-arm64.dmg"
  end

  on_intel do
    url "https://github.com/RASLK/AmphetamineNet/releases/download/v1.3.0/AmphetamineNet-1.3.0-macos-intel.dmg"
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
