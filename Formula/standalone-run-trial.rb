class StandaloneRunTrial < Formula
  desc "Scratch formula for the standalone release chain trial"
  homepage "https://github.com/mmenm/standalone-run-trial"
  url "https://github.com/mmenm/standalone-run-trial/releases/download/0.1.1/app-linux.tar.gz"
  sha256 "9d2a835c700a06d421a9ca9eb8fceadcb5a6b95dd00ed9b02075b1cfa5f1f729"
  version "0.1.1"

  def install
    bin.install "app"
  end

  test do
    assert_match "standalone-run-trial 0.1.1", shell_output("#{bin}/app")
  end
end
