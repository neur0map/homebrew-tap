class Gpk < Formula
  desc "TUI dashboard that unifies 43 package managers into one searchable view"
  homepage "https://github.com/neur0map/glazepkg"
  version "0.7.1"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/neur0map/glazepkg/releases/download/v0.7.1/gpk-darwin-arm64"
      sha256 "2d8b645882b30ef352c31bd31e94e8480e28439b48efab2a7a2c61ccb43380b5"
    else
      url "https://github.com/neur0map/glazepkg/releases/download/v0.7.1/gpk-darwin-amd64"
      sha256 "75b733e4f0adf4672b24e79d208c7bcfeeb970b304c9fb396c347bc79bd990d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/neur0map/glazepkg/releases/download/v0.7.1/gpk-linux-arm64"
      sha256 "0522c791610fdab046fa6f8b142caaeccc9c6da72798941a7ba41d8c72a2a981"
    else
      url "https://github.com/neur0map/glazepkg/releases/download/v0.7.1/gpk-linux-amd64"
      sha256 "437da45f4b2ce5621ae1b24cb53bb6ef74482b5ffe4580154af831c72012cf9a"
    end
  end

  def install
    bin.install Dir["gpk-*"].first => "gpk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpk --version")
  end
end
