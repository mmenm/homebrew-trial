class StandaloneChainCheckpoint < Formula
  desc "Scratch formula for the standalone release chain trial"
  homepage "https://github.com/mmenm/standalone-chain-checkpoint"
  url "https://github.com/mmenm/standalone-chain-checkpoint/releases/download/0.0.2/app-linux.tar.gz"
  sha256 "d50f58bab6831b3408c97fb5912c2817ebbfa623f8ec7d56bd49bb9e33031dbe"
  version "0.0.2"

  def install
    bin.install "app"
  end

  test do
    assert_match "standalone-chain-checkpoint 0.0.2", shell_output("#{bin}/app")
  end
end
