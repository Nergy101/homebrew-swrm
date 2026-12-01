# Homebrew formula for swrm (the swarmboard CLI).
#
# Lives in the tap repo `homebrew-swrm`; install with:
#   brew tap Nergy101/swrm https://github.com/Nergy101/homebrew-swrm
#   brew install swrm
#
# NOTE (release discipline): for every release, update `version`, `url` and
# `sha256` with the sdist link + checksum from the PyPI release page
# (https://pypi.org/project/swarmboard/#files), so a release can never ship
# silently unverified.
class Swrm < Formula
  include Language::Python::Virtualenv

  desc "CLI-first kanban board for agent swarms"
  homepage "https://github.com/Nergy101/swarmboard"
  url "https://files.pythonhosted.org/packages/2b/c4/ed6fa595d5a226214f4a9f3fd519e08ac9fe5cd4ab6bd2d2f9a2f8c3df65/swarmboard-0.1.0.tar.gz"
  sha256 "c81dda10306421d41a36745bde1b72d5884fab46484e52bc498d77364cbc1414"
  # TODO: pick an actual license for the repo and mirror it here.
  license :unknown

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_includes shell_output("#{bin}/swrm --version"), "swrm"
  end
end
