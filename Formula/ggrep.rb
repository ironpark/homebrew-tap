# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.6.0/ggrep_v0.6.0_darwin_arm64.tar.gz"
      sha256 "fec21de3a8565b0fa63d464c403291dee0848b2e11cdadcd98e67051ee1d1cfb"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.6.0/ggrep_v0.6.0_darwin_amd64.tar.gz"
      sha256 "8717e08e7027ec08cef2180133fe38f8416adfb175aa278b1d2c12df5dd46312"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.6.0/ggrep_v0.6.0_linux_arm64.tar.gz"
      sha256 "e285b4618001795833a9f731bc5dbe55029b48b29c9b5c77088cdd7f09272618"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.6.0/ggrep_v0.6.0_linux_amd64.tar.gz"
      sha256 "214c34ffdaf9d24563aea440e59d929366edbcf392ad20a144fcae0f3387686b"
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
