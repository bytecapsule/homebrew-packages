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
    url "https://github.com/bytecapsule/doscapsule/releases/download/20261222-2/doscapsule-macos-arm64-20261222-2.zip"
    sha256 "df49b675a0b7e91d93d558396b90603dd16d669c134a5f9b38b673820c936be8"
  else
    url "https://github.com/bytecapsule/doscapsule/releases/download/20261222-2/doscapsule-macos-x64-20261222-2.zip"
    sha256 "38c5914c1b32c79c01026c1ced6523d7a497bfe9a1c602a4844820b62e856d84"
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
