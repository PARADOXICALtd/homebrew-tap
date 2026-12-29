Gem::Specification.new do |s|
  s.name = "p555dox"
  s.version = "0.0.1"
  s.summary = "Command-line tool from PARADOXICA Ltd: p555dox"
  s.authors = ["PARADOXICA Ltd"]
  s.homepage = "https://paradoxica.co.uk"
  s.license = "Nonstandard"
  s.required_ruby_version = ">= 3.0"
  s.metadata = { "source_code_uri" => "https://github.com/PARADOXICALtd/homebrew-tap" }
  s.files = ["exe/p555dox", "exe/dox", "README.md", "LICENSE"]
  s.bindir = "exe"
  s.executables = ["p555dox", "dox"]
end
