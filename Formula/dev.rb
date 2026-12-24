class Dev < Formula
  desc "Manage tmux sessions, Git worktrees and a local agent dashboard"
  homepage "https://github.com/trogers1/homebrew-tap"
  version "0.5.3"
  license "MIT"

  depends_on "fzf"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.5.3/dev_darwin_arm64.tar.gz"
    sha256 "0020824d8f9171dddc39542e1ad89b9d858856e2c7390e908c4c10a3d844ebab"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.5.3/dev_linux_amd64.tar.gz"
    sha256 "e4a38adec8aabc08ddd40c13d4cfc6d6f29f2073b79ce503df36120f949ebf1c"
  end

  def install
    bin.install "dev"
    doc.install "README.md", "THIRD_PARTY_NOTICES", "build-info.txt"
  end

  test do
    require "json"
    result = JSON.parse(shell_output("#{bin}/dev version --json"))
    assert_equal version.to_s, result.fetch("version")
  end
end
