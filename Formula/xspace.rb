# Copyright 2026 Debi Kurnia
# SPDX-License-Identifier: GPL-3.0-only
# Additional terms under GPL section 7 apply: see https://github.com/Opustock/XSpace/blob/main/NOTICE.md.
# Written for each release by scripts/release.sh in https://github.com/Opustock/XSpace.

class Xspace < Formula
  desc "Terminal workspace for microstock contributors"
  homepage "https://github.com/Opustock/XSpace"
  url "https://github.com/Opustock/XSpace/releases/download/v0.3.1/xspace-0.3.1-aarch64-apple-darwin.tar.gz"
  sha256 "4fe829eb402c4ecec45c292a96ff805d9d2f70fd5a13e763af16141191d20793"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Opustock/XSpace/releases/download/v0.3.1/xspace-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3a25970d4ae175bed009b58c5d56683d4c80c74421d64851c52e42321cfdd5f"
    end

    on_intel do
      url "https://github.com/Opustock/XSpace/releases/download/v0.3.1/xspace-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "215f0d0e21e15a22d9ca25aef2ed126d0b2e2887a8e078317b1fa0bc132df97b"
    end
  end

  def install
    bin.install "xspace"
    # Homebrew keeps LICENSE, NOTICE.md and README.md by itself.
    prefix.install "TRADEMARKS.md", "THIRD_PARTY_LICENSES.html"
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      macOS asks before each new version of XSpace first reads a saved password:
      enter your login keychain password (usually your Mac's password) and choose Always Allow.
    EOS
  end

  test do
    assert_match "xspace #{version}", shell_output("#{bin}/xspace --version")
  end
end
