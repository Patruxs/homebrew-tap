class Utils < Formula
  desc "Local developer utility hub for cleanup, infrastructure, and deployment workflows"
  homepage "https://github.com/Patruxs/utils"
  version "0.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Patruxs/utils/releases/download/v0.1.1/utils_v0.1.1_darwin_arm64.tar.gz"
      sha256 "3f167a361db0e498c0124f4bb976a17faab5d0099baabc65ea46a764770a62ed"
    else
      url "https://github.com/Patruxs/utils/releases/download/v0.1.1/utils_v0.1.1_darwin_amd64.tar.gz"
      sha256 "cdfe2bf8a75926e706fa8da7d4e1c17577cb662147e3e68498bd7d9d449c6c19"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Patruxs/utils/releases/download/v0.1.1/utils_v0.1.1_linux_arm64.tar.gz"
      sha256 "eb400a8fd74bb6be2dbeef5d57693f21239664bd2b0ae2c7ea7788258a1a96d3"
    else
      url "https://github.com/Patruxs/utils/releases/download/v0.1.1/utils_v0.1.1_linux_amd64.tar.gz"
      sha256 "9f434538805105e024e83185168f3c237dbaaed8624329d10e1471698f4dc275"
    end
  end

  def install
    bin.install "utils"
  end

  test do
    system "#{bin}/utils", "--version"
  end
end