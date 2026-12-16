class StandaloneChainCheckpoint < Formula
  desc "Scratch formula for the standalone release chain trial"
  homepage "https://github.com/mmenm/standalone-chain-checkpoint"
  url "https://github.com/mmenm/standalone-chain-checkpoint/releases/download/0.0.4/app-linux.tar.gz"
  sha256 "439070eb750e2f99fb8ddf146ad1ba9980cb497a93e76dc9c9645788d1aae611"
  version "0.0.4"

  def install
    bin.install "app"
  end

  test do
    assert_match "standalone-chain-checkpoint 0.0.4", shell_output("#{bin}/app")
  end
end
