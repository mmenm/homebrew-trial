class StandaloneChainCheckpoint < Formula
  desc "Scratch formula for the standalone release chain trial"
  homepage "https://github.com/mmenm/standalone-chain-checkpoint"
  url "https://github.com/mmenm/standalone-chain-checkpoint/releases/download/0.0.5/app-linux.tar.gz"
  sha256 "ca5e46441abdc27e0446eafc2b1409b724ab25a53654931182d9cc5add76d33a"
  version "0.0.5"

  def install
    bin.install "app"
  end

  test do
    assert_match "standalone-chain-checkpoint 0.0.5", shell_output("#{bin}/app")
  end
end
