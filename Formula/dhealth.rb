# Homebrew formula for dhealth — the single source of truth for this tap.
# (dhealth's own source lives in github.com/DevXanderCode/docker-health-dashboard;
# this repo only carries the packaging metadata Homebrew needs to install it.)
#
# `url`/`sha256` are pinned to one exact release. On every new dhealth release,
# both need to be updated together:
#   1. curl -sL https://github.com/DevXanderCode/docker-health-dashboard/archive/refs/tags/<new-tag>.tar.gz \
#        | shasum -a 256
#   2. Update the version in `url` and paste the new hash into `sha256` below.

class Dhealth < Formula
  desc "Terminal dashboard for Docker container health and host resources"
  homepage "https://github.com/DevXanderCode/docker-health-dashboard"
  url "https://github.com/DevXanderCode/docker-health-dashboard/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7278ff468f7f7762c378d14824738a24d62cf6005122feb7ea7fa6d4a511a726"
  license "MIT"

  def install
    bin.install "dhealth"
  end

  def caveats
    <<~EOS
      dhealth requires Docker to be installed and its daemon reachable.

      On macOS, the host memory summary also needs a GNU-compatible `free`,
      which this formula does not pull in automatically:
        brew install inetutils
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/dhealth -v")
  end
end
