class Vro < Formula
  desc "Minimal terminal text editor (micro-inspired)"
  homepage "https://github.com/undivisible/vro"
  license "MPL-2.0"
  version "1.3.0"
  head "https://github.com/undivisible/vro.git", branch: "main"

  # macOS – Apple Silicon (ARM64)
  on_macos do
    on_arm do
      url "https://github.com/undivisible/vro/releases/download/v1.3.0/vro-macos-aarch64.tar.gz"
      sha256 "e7b081f13117d3991f1315a8687f8645422432a70e4af208383ae39c55ecb7fe"
    end
  end

  # Linux – x86_64 (amd64)
  on_linux do
    on_x86_64 do
      url "https://github.com/undivisible/vro/releases/download/v1.3.0/vro-linux-x86_64.tar.gz"
      sha256 "3a7983fb68e9830b3022f8df5e51aacfa13fe4d153c80883bc1e4bc29ce3eb95"
    end
    on_arm do
      url "https://github.com/undivisible/vro/releases/download/v1.3.0/vro-linux-aarch64.tar.gz"
      sha256 "006672e7b263d028c205513c289d6419c934ac2cea15fff1164eb7e803044c5c"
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
