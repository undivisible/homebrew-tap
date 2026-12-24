class Tk < Formula
  desc "AI coding agent TUI — rx4 harness + crepuscularity-tui"
  homepage "https://github.com/softwarecorporation/telekinesis"
  license "MPL-2.0"
  version "0.6.32"
  head "https://github.com/softwarecorporation/telekinesis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.32/tk-aarch64-apple-darwin.tar.gz"
      sha256 "b729525a4c60d93cab0a2b266f943a76d0dde98e576be989e28694a27b783f79"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.32/tk-x86_64-apple-darwin.tar.gz"
      sha256 "ca730ef04fa18deaa27e769a10b045e5d7b15c83e1b0f5940a9f3038c69109c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.32/tk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55905f28163b1a9a811f549387cc6a78b9d698e732d261220bf410961e1a1999"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.32/tk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ae68112f158121dbffc941f506a2235c9556d752866197346a6d325e3bafb7f"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    assert_match "tk", shell_output("#{bin}/tk --help")
  end
end
