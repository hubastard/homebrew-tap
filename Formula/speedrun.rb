# Written by update.sh for speedrun v0.4.15: edits here are overwritten.
class Speedrun < Formula
  desc "Fast black-box UI tests for Android and iOS, in plain YAML"
  homepage "https://github.com/hubastard/speedrun"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/hubastard/speedrun/releases/download/v0.4.15/speedrun-v0.4.15-macos-arm64.tar.gz"
      sha256 "7d591f4fb645e0c3483ad533488cc33026ba1f04efafa19ed3f8533f5a85c2de"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hubastard/speedrun/releases/download/v0.4.15/speedrun-v0.4.15-linux-x86_64.tar.gz"
      sha256 "8e530cf0d1d5ffb0e26a395e5cc4f3f9192f328d4ce9c96893e76c09f2cf2018"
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
