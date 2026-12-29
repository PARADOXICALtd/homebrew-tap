class Doxai < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/doxai-0.0.1.tar.gz"
  sha256 "7812f07421e719a45876de1e5130f6b6520c48df24d5ab64339fc143005c0850"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "848cc486f2fc3dca95a53d9bc0917c57c0bbb4e37d6d2513837aaf55b1ea769a"
  end

  def install
    bin.install "doxai"
  end

  test do
    assert_match "doxai #{version}", shell_output("#{bin}/doxai")
  end
end
