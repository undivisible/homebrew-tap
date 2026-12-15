class Tk < Formula
  desc "AI coding agent TUI — rx4 harness + crepuscularity-tui"
  homepage "https://github.com/softwarecorporation/telekinesis"
  license "MPL-2.0"
  version "0.6.28"
  head "https://github.com/softwarecorporation/telekinesis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.28/tk-aarch64-apple-darwin.tar.gz"
      sha256 "64de82cff6c31cbc36b1d230e21745d58a716fd36331a018b86ef1850575c9f4"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.28/tk-x86_64-apple-darwin.tar.gz"
      sha256 "bd5406b5701ef916f40687489448402d1a977ff8ececc05b144c1b13f44ff71b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.28/tk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c2ef577ea0822fdcd777f800c4d64ef62ec2acd151501c8e49eb9dde62ffcc5"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.28/tk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "300678ab65c32b607f9a5f209284b44f655beaa5033c2efb6e85d21f31b62f64"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    assert_match "tk", shell_output("#{bin}/tk --help")
  end
end
