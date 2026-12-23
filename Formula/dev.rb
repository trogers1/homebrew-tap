class Dev < Formula
  desc "Manage tmux sessions, Git worktrees and a local agent dashboard"
  homepage "https://github.com/trogers1/homebrew-tap"
  version "0.5.1"
  license "MIT"

  depends_on "fzf"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.5.1/dev_darwin_arm64.tar.gz"
    sha256 "b69283a326d2395c4d694b5a27a6344827c7be6895a8128c5431e10b12f3c0be"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.5.1/dev_linux_amd64.tar.gz"
    sha256 "19d05e816e7496aaa0c213b889d7899b9923693e7692b482b141db1137b614c7"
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
