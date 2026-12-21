# Copyright 2026 Debi Kurnia
# SPDX-License-Identifier: GPL-3.0-only
# Additional terms under GPL section 7 apply: see https://github.com/Opustock/XSpace/blob/main/NOTICE.md.
# Written for each release by scripts/release.sh in https://github.com/Opustock/XSpace.

class Xspace < Formula
  desc "Terminal workspace for microstock contributors"
  homepage "https://github.com/Opustock/XSpace"
  url "https://github.com/Opustock/XSpace/releases/download/v0.1.0-rc.1/xspace-0.1.0-rc.1-aarch64-apple-darwin.tar.gz"
  sha256 "db3c8ba3749cac765a41d8c2dac3ccb4b1ad57f1d86b61dd47e3406c6b2c6551"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Opustock/XSpace/releases/download/v0.1.0-rc.1/xspace-0.1.0-rc.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26e642527c4cc4edf9b979e1a579a6d38d144e92c06956ea1b9285f043c3c3f3"
    end

    on_intel do
      url "https://github.com/Opustock/XSpace/releases/download/v0.1.0-rc.1/xspace-0.1.0-rc.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b765e8fe16f15877354a905e06b8567e6c129131a69cbc4cb6dd41b7f60ec20"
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
