# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.2/ggrep_v0.8.2_darwin_arm64.tar.gz"
      sha256 "b091a4dc1bb2dbb614e345efe970a4867e6c7e37e4bceb101568e54167b47f02"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.2/ggrep_v0.8.2_darwin_amd64.tar.gz"
      sha256 "99cd694a7eebdda44315f8fd0fd3c44d45657a6b7581cf590ab04c5b89092564"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.2/ggrep_v0.8.2_linux_arm64.tar.gz"
      sha256 "d9bf1808320786f3819d0cb4b71685a08456d66d865d40c8f2806c1887c9ec19"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.2/ggrep_v0.8.2_linux_amd64.tar.gz"
      sha256 "83644e2d20c3839bfddc208191a5c5aaff1238189c8b9f2a0d5961ac497416d4"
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
