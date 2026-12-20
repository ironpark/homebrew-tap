# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.1/ggrep_v0.9.1_darwin_arm64.tar.gz"
      sha256 "472d40db159160876976ac9d3ac4a1ae915c13f18fb5c78730c6c6db68693caa"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.1/ggrep_v0.9.1_darwin_amd64.tar.gz"
      sha256 "dd85e742eefec8462f03575468aabfbb0c76a35939286b312edc04a43d1f6f8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.1/ggrep_v0.9.1_linux_arm64.tar.gz"
      sha256 "ec7f9953e4be9bde28ab02459d6805e1aced12cc1d919c7660318fb0e49a259f"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.1/ggrep_v0.9.1_linux_amd64.tar.gz"
      sha256 "d1e734fdd94a2fb191fdee6a0378c858b170179ac9d413566cfd7ff043a45e63"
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
