# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.7.0/ggrep_v0.7.0_darwin_arm64.tar.gz"
      sha256 "bb2b02c17049df2d692aed6bd4de444d17f5a635748c1a9e963391801d263572"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.7.0/ggrep_v0.7.0_darwin_amd64.tar.gz"
      sha256 "308582a9fda6fdab5451d3ac828346e74d0464c6c96c8babe3d0b350a0a38b8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.7.0/ggrep_v0.7.0_linux_arm64.tar.gz"
      sha256 "c68f7dfc1515fe7a542f33cafdfeb35dadae5de9a13c388c7a6bbaace199a5e1"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.7.0/ggrep_v0.7.0_linux_amd64.tar.gz"
      sha256 "4bfc08af271d73b623f758bddea79b86cf8e052595b5ac78bc1f9ad0a67d40bd"
    end
  end

  def install
    bin.install "gg"
    (man1/"gg.1").write Utils.safe_popen_read(bin/"gg", "--generate", "man")
    (bash_completion/"gg").write Utils.safe_popen_read(bin/"gg", "--generate", "complete-bash")
    (zsh_completion/"_gg").write Utils.safe_popen_read(bin/"gg", "--generate", "complete-zsh")
    (fish_completion/"gg.fish").write Utils.safe_popen_read(bin/"gg", "--generate", "complete-fish")
  end

  def caveats
    <<~EOS
      The CLI binary is installed as `gg`.
      To also symlink `rg` -> `gg` as a drop-in ripgrep replacement:
        gg --link-rg
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/gg --version")
    (testpath/"sample.txt").write("hello ggrep\nworld\n")
    assert_equal "1:hello ggrep\n", shell_output("#{bin}/gg -n ggrep sample.txt")
  end
end
