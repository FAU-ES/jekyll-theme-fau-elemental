# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "jekyll-theme-fau-elemental"
  spec.version       = "0.1.0"
  spec.authors       = ["Adam Kocsis (FAU-GZN)"]
  spec.summary       = "Jekyll port of the FAU-Elemental WordPress Corporate Design theme (2025+)."
  spec.description   = "Implements the FAU-Elemental corporate design, layouts, components, RRZE elements, events, search, and GDPR/accessibility legal pages for Jekyll 4."
  spec.homepage      = "https://github.com"
  spec.license       = "GPL-3.0-only"

  spec.files         = `git ls-files -z`.split("\x0").select do |f|
    f.match(%r!^(assets|lib|_data|_layouts|_includes|LICENSE|README\.md)!i)
  end

  spec.require_paths = ["lib"]

  spec.required_ruby_version = ">= 3.1"
  spec.add_runtime_dependency "jekyll", "~> 4.3"
  spec.add_runtime_dependency "jekyll-seo-tag", "~> 2.8"

  spec.add_development_dependency "bundler"
end
