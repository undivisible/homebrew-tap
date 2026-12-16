class Tk < Formula
  desc "AI coding agent TUI — rx4 harness + crepuscularity-tui"
  homepage "https://github.com/softwarecorporation/telekinesis"
  license "MPL-2.0"
  version "0.6.29"
  head "https://github.com/softwarecorporation/telekinesis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.29/tk-aarch64-apple-darwin.tar.gz"
      sha256 "e147935acccc5477f708ec5c43b45b47d616f28b83fd92d1e06414250f1d6c4c"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.29/tk-x86_64-apple-darwin.tar.gz"
      sha256 "996a4242f5d8315b6f2ea1e650d770b5b60b30b90dd2ff072631a77b7fa0c122"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.29/tk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36ecc46636e823084cee9b9d1da59409272d62592a987c51cc445fd040515a13"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.29/tk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6feb9e3cda704715fdc170a2e9632b7652e4016eb7873f7662ce044df86abee"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    assert_match "tk", shell_output("#{bin}/tk --help")
  end
end
