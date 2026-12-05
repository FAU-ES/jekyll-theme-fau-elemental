# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "jekyll-theme-fau-elemental"
  spec.version       = "0.1.0"
  spec.authors       = ["RRZE / FAU Jekyll Theme Maintainer"]
  spec.summary       = "Jekyll port of the FAU-Elemental WordPress Corporate Design theme (2025+)."
  spec.homepage      = "https://github.com"
  spec.license       = "GPL-3.0-only"

  spec.files         = `git ls-files -z`.split("\x0").select do |f|
    f.match(%r!^(assets|build|lib|_data|_layouts|_includes|_config\.yml|LICENSE|README\.md)!i)
  end

  spec.require_paths = ["lib"]

  spec.add_runtime_dependency "jekyll", "~> 4.3"
  spec.add_runtime_dependency "jekyll-seo-tag", "~> 2.8"

  spec.add_development_dependency "bundler"
end
