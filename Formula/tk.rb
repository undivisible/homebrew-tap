class Tk < Formula
  desc "AI coding agent TUI — rx4 harness + crepuscularity-tui"
  homepage "https://github.com/softwarecorporation/telekinesis"
  license "MPL-2.0"
  version "0.6.33"
  head "https://github.com/softwarecorporation/telekinesis.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.33/tk-aarch64-apple-darwin.tar.gz"
      sha256 "08d5ec36e5b69f90ba5a2ae17818c1ad5c23d79883be5ee51f42f500e2dea79f"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.33/tk-x86_64-apple-darwin.tar.gz"
      sha256 "14a04529c27bca3825f8c7e0efba1abf78c25418bc66dd5b5552664dee5d000a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.33/tk-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f1d387a0dad61f28bed46023be642b73ab67d2aa059e01926dad38236ec9fde"
    end
    on_intel do
      url "https://github.com/softwarecorporation/telekinesis/releases/download/v0.6.33/tk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c070bb9cb75787300553c0e1a3235b9b6a5778804ab00c3a6063d33a98a5f2f7"
    end
  end

  def install
    bin.install "tk"
  end

  test do
    assert_match "tk", shell_output("#{bin}/tk --help")
  end
end
