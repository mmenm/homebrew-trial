class SeekCli < Formula
  desc "Agent-friendly CLI for web search, deep research, and scraping"
  homepage "https://github.com/mmenm/seek-cli"

  on_macos do
    on_arm do
      url "https://github.com/mmenm/seek-cli/releases/download/0.4.1/seek-macos-arm64.tar.gz"
      sha256 "65834eb00b774dfce21968d90c37fc8dde7f3ce33dcdb431172f7caaaf5ba7d4"
    end

    on_intel do
      url "https://github.com/mmenm/seek-cli/releases/download/0.4.1/seek-macos-x86_64.tar.gz"
      sha256 "5c7da0e1a595facbfa9d19b3cd219cda9e668283424fc8ed5322377e5b8283d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mmenm/seek-cli/releases/download/0.4.1/seek-linux-arm64.tar.gz"
      sha256 "1f223d5302b53cf3e6cb1f3e60c4c4847e5e144686e806edbd7ab9c8b1d46d7d"
    end

    on_intel do
      url "https://github.com/mmenm/seek-cli/releases/download/0.4.1/seek-linux-x86_64.tar.gz"
      sha256 "6485e946a5568b6b6fe099f9f562312d077d2a8add395f086e419f5921516f32"
    end
  end

  def install
    bin.install "seek"
    prefix.install_metafiles
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seek --version")
  end
end
