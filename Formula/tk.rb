class Tk < Formula
  desc "AI coding agent TUI — rx4 harness + crepuscularity-tui"
  homepage "https://github.com/softwarecorporation/telekinesis"
  license "MPL-2.0"
  version "0.6.27"
  head "https://github.com/softwarecorporation/telekinesis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.27/tk-aarch64-apple-darwin.tar.gz"
      sha256 "e9e3175ad61c96123f1b3a1bae9f5bf5351c6fddcf0f5b9aea3c7f04ecea2710"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.27/tk-x86_64-apple-darwin.tar.gz"
      sha256 "df135b9a97944e42b7097f25d24e5b130cb7f34b2f16fd00bc88543a3a18f02a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.27/tk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f12db08e1e8e176ce960b727c4f77e7c29a1a04e744e358cd3caa25157869fea"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.27/tk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1932e89732c58c8f805c871e8de2f7b7d4de02f1a7dc67908fbb535ad661598f"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    assert_match "tk", shell_output("#{bin}/tk --help")
  end
end
