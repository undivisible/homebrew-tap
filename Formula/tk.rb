class Tk < Formula
  desc "AI coding agent TUI — rx4 harness + crepuscularity-tui"
  homepage "https://github.com/softwarecorporation/telekinesis"
  license "MPL-2.0"
  version "0.6.31"
  head "https://github.com/softwarecorporation/telekinesis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.31/tk-aarch64-apple-darwin.tar.gz"
      sha256 "247dc80ea369a6a9dfe2762b89f189941b1e4bcc26968cde8ed801dc55d7cf0c"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.31/tk-x86_64-apple-darwin.tar.gz"
      sha256 "16476e2e8400788aaf9712885eeda232a13abba06418cd952183e52291ba94b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.31/tk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e99cb85209f7d7a73de805156c2aae55d38c5faa9e5d8945991bdf694e35fce5"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.31/tk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c2e92a1f3a7b2fb9b680c3b6d7c6a440d47350f0a763a34517d464cc7e24402"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    assert_match "tk", shell_output("#{bin}/tk --help")
  end
end
