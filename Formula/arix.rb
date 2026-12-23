class Arix < Formula
  desc "Development and distribution tooling for ArixPHP"
  homepage "https://github.com/arixphp/cli"
  version "0.4.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/arixphp/cli/releases/download/0.4.8/arix-0.4.8-macos-arm64.tar.gz"
      sha256 "b5420f5057f1a1962e45d7679cd7ffe850f7dfc115b94b2960eac4e13624ebe7"
    else
      url "https://github.com/arixphp/cli/releases/download/0.4.8/arix-0.4.8-macos-x64.tar.gz"
      sha256 "de2a30d5a3c6ea38245f6018078a0a9de9c769ce2e45975011ea3c1346ae0c15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arixphp/cli/releases/download/0.4.8/arix-0.4.8-linux-arm64.tar.gz"
      sha256 "be2f72849d082f38683a4ee4ff26a7e4f9b62839053176da369364704511dadd"
    else
      url "https://github.com/arixphp/cli/releases/download/0.4.8/arix-0.4.8-linux-x64.tar.gz"
      sha256 "340def44997e3c3ea1752263d6be5d4f42db3d9063e05bb90b0ac51c2c92a2e8"
    end
  end

  def install
    bin.install "arix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arix --version")
  end
end
