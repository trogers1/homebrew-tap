class Dev < Formula
  desc "Manage tmux sessions, Git worktrees and a local agent dashboard"
  homepage "https://github.com/trogers1/homebrew-tap"
  version "0.5.2"
  license "MIT"

  depends_on "fzf"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.5.2/dev_darwin_arm64.tar.gz"
    sha256 "b7e85fa4b6c138b60c00badd5c19d782cc5ff4bbc3162369a0d0bc4bb562d2bb"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.5.2/dev_linux_amd64.tar.gz"
    sha256 "3a9dd41a681c05f5a696af97ebde07497970b852e670bc9425cda4810ddbc8cb"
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
