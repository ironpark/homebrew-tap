# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.3/ggrep_v0.8.3_darwin_arm64.tar.gz"
      sha256 "a518407bf63794cdd34a0213a4ae4f1adaed51eb1bc3ec7e19e1200877c9f0d5"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.3/ggrep_v0.8.3_darwin_amd64.tar.gz"
      sha256 "e306c1e92c10afb52c12c68d2e6be58eb7f0c60ed0d0469350071c08d09cd571"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.3/ggrep_v0.8.3_linux_arm64.tar.gz"
      sha256 "3fb20e57012b54e405f6347739a9ec228bfd232d7f4df4f8378be90771c91e2f"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.8.3/ggrep_v0.8.3_linux_amd64.tar.gz"
      sha256 "6c549ec540f5b51f45828aa539e5363d0412017c5e42887d7194d3d4efe754ad"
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
