# typed: false
# frozen_string_literal: true

# Written by the release workflow of github.com/ironpark/ggrep; edits made
# here are overwritten by the next release.
class Ggrep < Formula
  desc "Fast, SIMD-accelerated drop-in replacement for ripgrep (gg CLI)"
  homepage "https://github.com/ironpark/ggrep"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.2/ggrep_v0.9.2_darwin_arm64.tar.gz"
      sha256 "f40c60e3ba96a40e1418d47fabf029df72530179fd39fe3bdf4462cff3fad8a2"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.2/ggrep_v0.9.2_darwin_amd64.tar.gz"
      sha256 "cf275d0041c5bdc475406d7be4468f72c071ebd9b91c53dd6a860ae274294fbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.2/ggrep_v0.9.2_linux_arm64.tar.gz"
      sha256 "40d9360a7045dde0760ea2e0188122ab0f03ad1eabfffe1e177b047fabbae461"
    end
    on_intel do
      url "https://github.com/ironpark/ggrep/releases/download/v0.9.2/ggrep_v0.9.2_linux_amd64.tar.gz"
      sha256 "05520b534e5687d9c9e97a53166db6bc2910f7845752c1b40b8eb3a8f1a8196d"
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
