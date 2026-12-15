class Arix < Formula
  desc "Development and distribution tooling for ArixPHP"
  homepage "https://github.com/arixphp/cli"
  version "0.4.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/arixphp/cli/releases/download/0.4.7/arix-0.4.7-macos-arm64.tar.gz"
      sha256 "764e4907fdb894932c491548d51e75863fae30f1abff271c96fe236653d20f38"
    else
      url "https://github.com/arixphp/cli/releases/download/0.4.7/arix-0.4.7-macos-x64.tar.gz"
      sha256 "7fa379d0fed9ce8458c5bd869645368a49b259a0410006306ebdbf3a6ef60ee6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arixphp/cli/releases/download/0.4.7/arix-0.4.7-linux-arm64.tar.gz"
      sha256 "c13d96974618a3eeb5862ea60eeeecd5d07d417fb11ffa5a0766c4f202cfe119"
    else
      url "https://github.com/arixphp/cli/releases/download/0.4.7/arix-0.4.7-linux-x64.tar.gz"
      sha256 "6696d63c7110fd965dd795434e9f44f457f37d4f114c4e2ea77e65e9e8b4f503"
    end
  end

  def install
    bin.install "arix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arix --version")
  end
end
