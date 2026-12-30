class Vro < Formula
  desc "Minimal terminal text editor (micro-inspired)"
  homepage "https://github.com/undivisible/vro"
  license "MPL-2.0"
  version "1.3.1"
  head "https://github.com/undivisible/vro.git", branch: "main"

  # macOS – Apple Silicon (ARM64)
  on_macos do
    on_arm do
      url "https://github.com/undivisible/vro/releases/download/v1.3.1/vro-macos-aarch64.tar.gz"
      sha256 "504055727a5260db49d705dba3206651ef1f3de04bf91a062a910c512abe4ef7"
    end
  end

  # Linux – x86_64 (amd64)
  on_linux do
    on_x86_64 do
      url "https://github.com/undivisible/vro/releases/download/v1.3.1/vro-linux-x86_64.tar.gz"
      sha256 "d032f34cb13beccc737758a6d89a1bcca21b87eb7a37df2690639c165a586689"
    end
    on_arm do
      url "https://github.com/undivisible/vro/releases/download/v1.3.1/vro-linux-aarch64.tar.gz"
      sha256 "234dca6ba4b57561ecad6b70a5aaf09aed0f674cdd7b7cdb88dfa48e59091fee"
    end
  end

  def install
    bin.install "vro"
    (share/"vro/syntax").install Dir["syntax/*"]
  end

  test do
    assert_predicate bin/"vro", :executable?
  end
end
