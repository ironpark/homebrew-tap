# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.0/ggrep_v0.9.0_darwin_arm64.tar.gz"
      sha256 "31f78429850c0a633b5c051e5a8bc45589a3c964f350cf680de3ff8fe03ebda4"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.0/ggrep_v0.9.0_darwin_amd64.tar.gz"
      sha256 "829e326216e80c114978be52fb21a5b998c4759d5c906cabb57a4d37b8f3331d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.0/ggrep_v0.9.0_linux_arm64.tar.gz"
      sha256 "ce571f37b983510ce84b387ac9a855fbfdadc25742cb69f5f0f3321f958481ca"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.0/ggrep_v0.9.0_linux_amd64.tar.gz"
      sha256 "f426edfb13a2f846a4e43599aedf8d468aeb7f472a6401450b5e21eddf3d9261"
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
