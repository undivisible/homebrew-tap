class Inauguration < Formula
  desc "Multi-language compiler with JIT, Core IR, and 40 frontends"
  homepage "https://github.com/softwarecorporation/inauguration"
  version "0.9.322"
  head "https://github.com/softwarecorporation/inauguration.git", branch: "master"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/inauguration/releases/download/v0.9.322/in-macos-aarch64.tar.gz"
      sha256 "3e38d4c2efd93fc9b6a9fa53b0c4d2ba00f5b42b9e68963eb463b8f153f2c8d3"
    end
  end

  on_linux do
    on_x86_64 do
      url "https://github.com/softwarecorporation/inauguration/releases/download/v0.9.322/in-linux-x86_64.tar.gz"
      sha256 "66ffb4b8a907bb8a0b21c7968600c941355e05aad2c83c990317327cba07d459"
    end
  end

  def install
    bin.install "in"
  end

  test do
    assert_match "inauguration", shell_output("#{bin}/in --help")
  end
end
