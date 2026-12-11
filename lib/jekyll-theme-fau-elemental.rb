# frozen_string_literal: true

require "jekyll"

Jekyll::Hooks.register :site, :after_reset do |site|
  if site.permalink_style == :date
    site.config["permalink"] = "/:year/:month/:day/:title/"
    site.instance_variable_set(:@permalink_style, nil)

    if site.posts
      site.posts.metadata["permalink"] = "/:year/:month/:day/:title/"
      site.posts.instance_variable_set(:@url_template, nil)
    end
  end
end

module Jekyll
  module FauElemental
    class RrzeIconTag < Liquid::Tag
      def initialize(tag_name, markup, tokens)
        super
        @markup = markup.strip
      end

      def render(context)
        site = context.registers[:site]
        args = {}
        @markup.scan(/(\w+)=([^\s]+)/) { |k, v| args[k] = v }

        raw_token = args['name'] || @markup
        if raw_token =~ /\A["'](.*)["']\z/
          raw_name = Regexp.last_match(1)
        else
          raw_name = context[raw_token] || raw_token
        end
        return '' if raw_name.nil? || raw_name.to_s.strip.empty?

        icon_path = raw_name.to_s.strip.tr('\\', '/')
        icon_path = icon_path.gsub(/\s+/, '/') unless icon_path.include?('/')
        symbol_id = icon_path.tr('/', '-')

        extra_class = args['class'] ? " #{args['class'].gsub(/\A["']|["']\z/, '')}" : ''
        class_attr = "icon icon-#{symbol_id}#{extra_class}".strip

        candidates = [
          File.join(site.source, 'assets', 'build', 'elements', 'assets', 'svg', "#{icon_path}.svg"),
          File.join(File.expand_path('..', __dir__), 'assets', 'build', 'elements', 'assets', 'svg', "#{icon_path}.svg")
        ]
        svg_file = candidates.find { |p| File.readable?(p) }
        return '' unless svg_file

        svg_content = File.read(svg_file)
        view_box = svg_content[/viewBox="([^"]+)"/, 1] || '0 0 24 24'
        inner = svg_content.sub(/\A.*?<svg[^>]*>/m, '').sub(/<\/svg>.*\z/m, '').strip

        %(<svg class="#{class_attr}" viewBox="#{view_box}" style="fill:currentColor" aria-hidden="true">#{inner}</svg>)
      end
    end
  end
end

module Jekyll
  module LegalFilter
    def build_legal_context(site_drop = nil)
      jekyll_site = @context.registers[:site] || (site_drop.respond_to?(:site) ? site_drop.site : site_drop)
      config = jekyll_site.config || {}
      custom = config['legal'] || {}
      preset_key = custom['preset'] || 'fau'

      data = jekyll_site.data || {}
      defaults = (data['legal_defaults'] || {})[preset_key] || {}

      site_fallbacks = {
        'imprint_scope_websites' => config['url'].to_s,
        'websites' => config['url'].to_s
      }

      # Merge order: institutional preset -> site URL fallback -> explicit site.legal values
      result = defaults.dup
      site_fallbacks.each { |k, v| result[k] = v unless v.nil? || v.empty? }
      custom.each { |k, v| result[k] = v unless v.nil? }
      result
    end
  end
end

Liquid::Template.register_filter(Jekyll::LegalFilter)

Liquid::Template.register_tag('rrze_icon', Jekyll::FauElemental::RrzeIconTag)
