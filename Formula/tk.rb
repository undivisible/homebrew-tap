class Tk < Formula
  desc "AI coding agent TUI — rx4 harness + crepuscularity-tui"
  homepage "https://github.com/softwarecorporation/telekinesis"
  license "MPL-2.0"
  version "0.6.30"
  head "https://github.com/softwarecorporation/telekinesis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.30/tk-aarch64-apple-darwin.tar.gz"
      sha256 "b7a48e3f3bd31d9c67c9b03b9151a3c270e406053dccea039560a5d8425082ec"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.30/tk-x86_64-apple-darwin.tar.gz"
      sha256 "4c48416f951d653dc212b1a95d8ca6b28f830ad5c0a3a282126d85179d2ec36a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.30/tk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f17ccd8b32e745c15d870853d714f0d9df66dbb03665fb21abc63fbe0b25bf2"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.30/tk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "905cbcedbbd67f8cac5ceb1aa130a489a1cfe2971d2192ced5d55e86919a7254"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    assert_match "tk", shell_output("#{bin}/tk --help")
  end
end
