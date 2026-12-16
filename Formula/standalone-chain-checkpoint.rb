class StandaloneChainCheckpoint < Formula
  desc "Scratch formula for the standalone release chain trial"
  homepage "https://github.com/mmenm/standalone-chain-checkpoint"
  url "https://github.com/mmenm/standalone-chain-checkpoint/releases/download/0.0.1/app-linux.tar.gz"
  sha256 "fb71382f94dd486484e6da148509cbf575a8118fd0d3f53c48a0ae957239e6ff"
  version "0.0.1"

  def install
    bin.install "app"
  end

  test do
    assert_match "standalone-chain-checkpoint 0.0.1", shell_output("#{bin}/app")
  end
end
