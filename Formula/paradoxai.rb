class Paradoxai < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paradoxai-0.0.1.tar.gz"
  sha256 "a184ee938cddc47878e277180bfb2132220f74ecad37949755fe820b61875ad8"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "b58ca7873a8ef94f180f5af6e00f77eda37e6d3f229ed28b64b44e22b10a6204"
  end

  def install
    bin.install "paradoxai"
  end

  test do
    assert_match "paradoxai #{version}", shell_output("#{bin}/paradoxai")
  end
end
