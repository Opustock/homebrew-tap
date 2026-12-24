# Copyright 2026 Debi Kurnia
# SPDX-License-Identifier: GPL-3.0-only
# Additional terms under GPL section 7 apply: see https://github.com/Opustock/XSpace/blob/main/NOTICE.md.
# Written for each release by scripts/release.sh in https://github.com/Opustock/XSpace.

class Xspace < Formula
  desc "Terminal workspace for microstock contributors"
  homepage "https://github.com/Opustock/XSpace"
  url "https://github.com/Opustock/XSpace/releases/download/v0.1.0/xspace-0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "056e25b1c402cd9ed77fb28fe178a4f932393030a531f26f595838467e9d12e1"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Opustock/XSpace/releases/download/v0.1.0/xspace-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c9a1254f35c97d4cefbf6c5fbcbc51af252487e10905bb79b1aeae9c081a108d"
    end

    on_intel do
      url "https://github.com/Opustock/XSpace/releases/download/v0.1.0/xspace-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ec091d491cd4a6b3fe4fc3beb5d5a0e1b34be45a67cc9ff69d2379557d159ff"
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
