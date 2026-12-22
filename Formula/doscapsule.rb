# Homebrew formula for doscapsule.
#
# Two zips are published per release - macos-arm64 (Apple Silicon) and macos-x64 (Intel) -
# and the formula picks by host CPU, so both are native (no Rosetta).
#
# `dosbox-staging` is a HARD dependency: brew installs it automatically when
# absent, matching the host architecture.
#
# Users: brew tap bytecapsule/packages && brew install doscapsule
# Maintainers: the index is updated automatically on release; manual:
#   scripts/update-package.sh <product> <tag>
# to rewrite the tag and both sha256 values below.

class Doscapsule < Formula
  desc "Pure-local DOS game launcher (SolidJS UI embedded in a Go binary)"
  homepage "https://github.com/bytecapsule/doscapsule"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/bytecapsule/doscapsule/releases/download/20261222-1/doscapsule-macos-arm64-20261222-1.zip"
    sha256 "de1a26244da39ef54b5de2741182971a5c57eb0d66705a86ad30237a9e546353"
  else
    url "https://github.com/bytecapsule/doscapsule/releases/download/20261222-1/doscapsule-macos-x64-20261222-1.zip"
    sha256 "d26503f6d84a72584eaf04e275deeaa327a16d4be100f2ab50adddf182832133"
  end

  # Hard dependency: brew installs DOSBox Staging automatically if absent.
  depends_on "dosbox-staging"

  def install
    bin.install "doscapsule"
  end

  test do
    assert_match(/DOS Capsule/, shell_output("#{bin}/doscapsule -version"))
    assert_predicate Formula["dosbox-staging"].opt_bin/"dosbox-staging", :exist?
  end
end
