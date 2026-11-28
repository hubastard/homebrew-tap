# Written by update.sh for speedrun v0.4.16: edits here are overwritten.
class Speedrun < Formula
  desc "Fast black-box UI tests for Android and iOS, in plain YAML"
  homepage "https://github.com/hubastard/speedrun"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/hubastard/speedrun/releases/download/v0.4.16/speedrun-v0.4.16-macos-arm64.tar.gz"
      sha256 "cf3b6c24a43f4c3aded847eb43aa579bcd84caa0b3d6b8d581ac10735cea7207"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hubastard/speedrun/releases/download/v0.4.16/speedrun-v0.4.16-linux-x86_64.tar.gz"
      sha256 "3fe141265e20f0f0f9164671d2847218b0ee10a85b56ac9fec3a254ec3ff6779"
    end
  end

  def install
    bin.install "speedrun"
  end

  def caveats
    <<~TEXT
      Android: adb on your PATH and an emulator or device.
      iOS (macOS): Xcode and a booted simulator.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/speedrun --version")
  end
end
