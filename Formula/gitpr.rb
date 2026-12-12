class Gitpr < Formula
  desc "Review local git worktree branches as lightweight PRs"
  homepage "https://github.com/mmenm/gitpr"

  on_macos do
    on_arm do
      url "https://github.com/mmenm/gitpr/releases/download/0.4.3/gitpr_0.4.3_darwin_arm64.tar.gz"
      sha256 "388c9d3224331d96ce5cbf0f05674ad52457b7d0513db67c09af4b5cecca77d1"
    end
    on_intel do
      url "https://github.com/mmenm/gitpr/releases/download/0.4.3/gitpr_0.4.3_darwin_x86_64.tar.gz"
      sha256 "a10d5025d4f953823d78eb11b0136cad85c1c2313f70493e4ef48f3354457615"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mmenm/gitpr/releases/download/0.4.3/gitpr_0.4.3_linux_arm64.tar.gz"
      sha256 "5b4ad11176dcb73af4833d24da0bf642b5e864bc93d3ff7e44e4130f30e25f5a"
    end
    on_intel do
      url "https://github.com/mmenm/gitpr/releases/download/0.4.3/gitpr_0.4.3_linux_x86_64.tar.gz"
      sha256 "9062fb9ad8f63b1ca155a27682dc43650c8c4c1366a68b308bf98e24bb459c1e"
    end
  end

  def install
    bin.install "gitpr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitpr --version")
  end
end
