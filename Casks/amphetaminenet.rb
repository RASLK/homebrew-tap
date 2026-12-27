cask "amphetaminenet" do
  version "1.2.0"
  sha256 arm: "fb3025fec5a20cd9e7830343bf7aa2471ae4af7fdafd55956ceac14966edae63", intel: "d5168d5882b41805fb0e478c827ce95c9106ac0b0c702fd68ae50b42a001c2b6"

  on_arm do
    url "https://github.com/RASLK/AmphetamineNet/releases/download/v1.2.0/AmphetamineNet-1.2.0-macos-arm64.dmg"
  end

  on_intel do
    url "https://github.com/RASLK/AmphetamineNet/releases/download/v1.2.0/AmphetamineNet-1.2.0-macos-intel.dmg"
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
