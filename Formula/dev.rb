class Dev < Formula
  desc "Manage tmux sessions, Git worktrees and a local agent dashboard"
  homepage "https://github.com/trogers1/homebrew-tap"
  version "0.3.1"
  license "MIT"

  depends_on "fzf"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.3.1/dev_darwin_arm64.tar.gz"
    sha256 "48eee3f7ce3028282dceaa703ad908d2d6b4a5e5761402b9a8e3ec9da1ec2f58"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.3.1/dev_linux_amd64.tar.gz"
    sha256 "1982b9c33f58ae0eabe090bc61ab7ffcbc894f80b7c066ce1158c3147cc69ee5"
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
