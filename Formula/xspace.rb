# Copyright 2026 Debi Kurnia
# SPDX-License-Identifier: GPL-3.0-only
# Additional terms under GPL section 7 apply: see https://github.com/Opustock/XSpace/blob/main/NOTICE.md.
# Written for each release by scripts/release.sh in https://github.com/Opustock/XSpace.

class Xspace < Formula
  desc "Terminal workspace for microstock contributors"
  homepage "https://github.com/Opustock/XSpace"
  url "https://github.com/Opustock/XSpace/releases/download/v0.1.1/xspace-0.1.1-aarch64-apple-darwin.tar.gz"
  sha256 "63f7e8378aa43780b8c2d919a0e92fbb30e8fc14ec9b844f6933d901cd0d7eb8"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Opustock/XSpace/releases/download/v0.1.1/xspace-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "672eaf66aa23c69dd2ce75c55a4e755a69f9a5c0035e486a359f402d7241054b"
    end

    on_intel do
      url "https://github.com/Opustock/XSpace/releases/download/v0.1.1/xspace-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c23db210aaf62149a114aa72e87aa54982ba36d6a0fbb66692d1a01769c880ab"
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
