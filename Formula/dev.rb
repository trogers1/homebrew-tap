class Dev < Formula
  desc "Manage tmux sessions, Git worktrees and a local agent dashboard"
  homepage "https://github.com/trogers1/homebrew-tap"
  version "0.4.0"
  license "MIT"

  depends_on "fzf"
  depends_on "git"
  depends_on "tmux"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.4.0/dev_darwin_arm64.tar.gz"
    sha256 "6e13934e21dab36e13618b092ad135ea29e8bcc969560df1234f8cb269c2847b"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/trogers1/homebrew-tap/releases/download/dev-v0.4.0/dev_linux_amd64.tar.gz"
    sha256 "247ce089bda8dad71f275bc74318bd20c92be153204a1b76d494bf10dc127110"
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
