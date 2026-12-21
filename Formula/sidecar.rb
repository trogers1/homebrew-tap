class Sidecar < Formula
  desc "Code review comments alongside your source"
  homepage "https://github.com/trogers1/sidecar-comments"
  version "0.2.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/trogers1/sidecar-comments/releases/download/v0.2.2/sidecar_darwin_arm64.tar.gz"
    sha256 "0096ce420e7ed92bde7ca3eb71c37cceec02b3ebcda84a80a9ff7e4080ed4446"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/trogers1/sidecar-comments/releases/download/v0.2.2/sidecar_linux_amd64.tar.gz"
    sha256 "2e8578b7c6d00ae6d1c61f687225f48906d2731a38639935808a687313dceab7"
  end

  def install
    bin.install "sidecar"
    doc.install "README.md", "THIRD_PARTY_NOTICES", "build-info.txt"
  end

  test do
    require "json"
    result = JSON.parse(shell_output("#{bin}/sidecar --output json version"))
    assert_equal version.to_s, result.fetch("result").fetch("cli_version")
  end
end
