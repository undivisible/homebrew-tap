class Rover < Formula
  desc "Fast launcher with Tinycast UI, SF Symbols, and Warp terminal"
  homepage "https://github.com/semitechnological/rover"
  license "MIT"
  version "0.0.1"
  head "https://github.com/semitechnological/rover.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/semitechnological/rover/releases/download/v0.0.1/rover-v0.0.1-darwin-arm64.tar.gz"
      sha256 "e1599903c7ba985a8c97589eb8391320b1afa01881d08f1e4e3969919361fc60"
    end
  end

  def install
    bin.install "rover"
  end

  test do
    assert_match "Rover", shell_output("#{bin}/rover --help")
  end
end
