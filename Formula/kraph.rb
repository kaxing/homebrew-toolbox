class Kraph < Formula
  desc "Minimal C11 terminal image viewer for the Kitty graphics protocol"
  homepage "https://github.com/kaxing/kraph"
  version "0.0.1"
  license "0BSD"

  on_macos do
    on_arm do
      url "https://github.com/kaxing/kraph/releases/download/v0.0.1/kraph-darwin-arm64.tar.gz"
      sha256 "580b9bae1de6524a146654d971325b32cdc4cc2af772b056ea98ab5f121d092a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kaxing/kraph/releases/download/v0.0.1/kraph-linux-amd64.tar.gz"
      sha256 "1444eecfb8424535b0bee5cef4c51bcacac811a207b940120d1a53fed9152390"
    end
  end

  def install
    bin.install "kraph"
  end

  test do
    assert_equal "kraph #{version}", shell_output("#{bin}/kraph -v").strip
  end
end
