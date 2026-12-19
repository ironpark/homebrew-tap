# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.5.0/ggrep_v0.5.0_darwin_arm64.tar.gz"
      sha256 "b2432575439120275fb1f45dfaef7f47a1aa92aa806f0b7781043621d5df3c41"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.5.0/ggrep_v0.5.0_darwin_amd64.tar.gz"
      sha256 "1088c38b9fdf47dd50a2995ef7df3bdcbdaa634cd2e804dd8428aa263f36de11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.5.0/ggrep_v0.5.0_linux_arm64.tar.gz"
      sha256 "00bef16a70642e84fdd6b8359cec2c98137121064882034b734edaeb9d1f0f04"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.5.0/ggrep_v0.5.0_linux_amd64.tar.gz"
      sha256 "8498ed7021d84711bc2b01475011df335f603eb624b88f3909ebbe35dce271c7"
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
