# Copyright 2026 Debi Kurnia
# SPDX-License-Identifier: GPL-3.0-only
# Additional terms under GPL section 7 apply: see https://github.com/Opustock/XSpace/blob/main/NOTICE.md.
# Written for each release by scripts/release.sh in https://github.com/Opustock/XSpace.

class Xspace < Formula
  desc "Terminal workspace for microstock contributors"
  homepage "https://github.com/Opustock/XSpace"
  url "https://github.com/Opustock/XSpace/releases/download/v0.4.0/xspace-0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "526a490d5370dadcef75e0b1f827d7d8fff89a24829bf90b96aa0080fb3471c0"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Opustock/XSpace/releases/download/v0.4.0/xspace-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ce431cdf13bab33057ca5dd689d980cac01e80b981f34678db7260fcb8877c7"
    end

    on_intel do
      url "https://github.com/Opustock/XSpace/releases/download/v0.4.0/xspace-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c76fded8e20056594220e902062f7a52fb5b94f4540dd00b8e7578f9506d83c4"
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
