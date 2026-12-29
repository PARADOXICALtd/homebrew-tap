class ParadoxicaCli < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paradoxica-cli-0.0.1.tar.gz"
  sha256 "e13578a83eb8d90a6c26e914b54b3e3bc7947f7cca7d3e46c624d4aa613dd72b"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "c69943ea309152d9f2117cc10ffe855b0ace4f90d5fe4fbd767d5f9c437a85a3"
  end

  def install
    bin.install "paradoxica-cli"
  end

  test do
    assert_match "paradoxica-cli #{version}", shell_output("#{bin}/paradoxica-cli")
  end
end
