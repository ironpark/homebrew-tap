# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.10.0/ggrep_v0.10.0_darwin_arm64.tar.gz"
      sha256 "a2e74473086cccb35d46550428cd31130e4ddb64a2bb687a9036e7e91abddd8b"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.10.0/ggrep_v0.10.0_darwin_amd64.tar.gz"
      sha256 "2f4d7f6f3f231b539cf9666a1bc669ab5a6c2c3ff451a9dae4dd4a0cf0048a9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.10.0/ggrep_v0.10.0_linux_arm64.tar.gz"
      sha256 "0f17396b1b33c054c82e586034eff088f63986b79d76f25f1e0790fedde93c4c"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.10.0/ggrep_v0.10.0_linux_amd64.tar.gz"
      sha256 "a1f2956c99998337ecabb7984eb15465a89531084947840e6a91cc564b60eece"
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
      To safely link `rg` -> `gg` in ~/.local/bin (survives `brew upgrade`):
        gg --link-rg
      (Also supports --link-fd, --link-grep, --link-find, --link-all, --link-status, --unlink-all.)
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/gg --version")
    (testpath/"sample.txt").write("hello ggrep\nworld\n")
    assert_equal "1:hello ggrep\n", shell_output("#{bin}/gg -n ggrep sample.txt")
  end
end
