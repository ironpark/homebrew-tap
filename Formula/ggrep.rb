# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.1/ggrep_v0.8.1_darwin_arm64.tar.gz"
      sha256 "949295165f7beaeb8e1c442773cca4eb1bd0395497ac730dea183ef67eed157f"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.1/ggrep_v0.8.1_darwin_amd64.tar.gz"
      sha256 "95397729d02682cd0372e2d8956e95b1809232ff4fb84c34b5938c124f8b8df7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.1/ggrep_v0.8.1_linux_arm64.tar.gz"
      sha256 "39143ef3281f89052297ab2f74bc93d2e9fcbad59f45fd881b38d7f889597827"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.1/ggrep_v0.8.1_linux_amd64.tar.gz"
      sha256 "81256637e688052fb197c4bd9660e0475d77a6dc9cef23994cb46ae0abfc57b5"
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
