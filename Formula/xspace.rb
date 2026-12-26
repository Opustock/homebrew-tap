# Copyright 2026 Debi Kurnia
# SPDX-License-Identifier: GPL-3.0-only
# Additional terms under GPL section 7 apply: see https://github.com/Opustock/XSpace/blob/main/NOTICE.md.
# Written for each release by scripts/release.sh in https://github.com/Opustock/XSpace.

class Xspace < Formula
  desc "Terminal workspace for microstock contributors"
  homepage "https://github.com/Opustock/XSpace"
  url "https://github.com/Opustock/XSpace/releases/download/v0.2.0/xspace-0.2.0-aarch64-apple-darwin.tar.gz"
  sha256 "140ab63e4e71d1d2780b0b86bfccdca204d0ba90adf1710b820177803f188927"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Opustock/XSpace/releases/download/v0.2.0/xspace-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0121f5c6851ef36329fb32b936698df7f5415945cde50281c9e52699a5184e94"
    end

    on_intel do
      url "https://github.com/Opustock/XSpace/releases/download/v0.2.0/xspace-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "630c369315467e46e85dd28f1ecddf8d185069ca2ca12749e2511926ec7f3e25"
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
