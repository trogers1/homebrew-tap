class Dev < Formula
  desc "Manage tmux sessions, Git worktrees and a local agent dashboard"
  homepage "https://github.com/trogers1/homebrew-tap"
  version "0.3.0"
  license "MIT"

  depends_on "fzf"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.3.0/dev_darwin_arm64.tar.gz"
    sha256 "bcc3c3ff2ff6a9a78d858952774db914fe9557abbc66b7d24f12fea4ad18c176"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.3.0/dev_linux_amd64.tar.gz"
    sha256 "96ffa590c6c0da9e1f22139da0a5790a5370b464da073a1443a6afbf3422d172"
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
