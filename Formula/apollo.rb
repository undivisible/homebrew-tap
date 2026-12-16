class Apollo < Formula
  desc "Openclaw for builders — lightweight AI agent runtime"
  homepage "https://github.com/softwarecorporation/apollo"
  license "MIT"
  version "0.8.1"

  on_macos do
    on_arm do
      url "https://github.com/softwarecorporation/apollo/releases/download/v0.8.1/apollo-macos-aarch64.tar.gz"
      sha256 "05d9675294cbeafc1dd7304e241f908c75fb0f7f03b5b02d829a9fe16df5f32e"
    end
    on_intel do
      url "https://github.com/softwarecorporation/apollo/releases/download/v0.8.1/apollo-macos-x86_64.tar.gz"
      sha256 "f8a047656c9f59125c7013927ba077690bfddd71da862f55a00c4ae969b22ab1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/softwarecorporation/apollo/releases/download/v0.8.1/apollo-linux-x86_64.tar.gz"
      sha256 "aacb73d1c3529d0b78aa70a917fd161ac6ebf874a9edd172aed22b03db469ddc"
    end
  end

  def install
    bin.install "apollo"
    bin.install "apollo-tui" if File.exist?("apollo-tui")
  end

  test do
    assert_match "apollo", shell_output("#{bin}/apollo --help")
  end
end
