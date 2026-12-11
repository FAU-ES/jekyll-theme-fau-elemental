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
    def build_legal_context(site_drop = nil, lang = nil)
      jekyll_site = @context.registers[:site] || (site_drop.respond_to?(:site) ? site_drop.site : site_drop)
      config = jekyll_site.config || {}
      custom = config['legal'] || {}
      preset_key = custom['preset'] || 'fau'

      page_obj = @context.registers[:page] || {}
      resolved_lang = (lang || page_obj['lang'] || config['lang'] || (config['fau_theme'] && config['fau_theme']['language']) || 'de').to_s[0, 2].downcase

      data = jekyll_site.data || {}
      all_defaults = data['legal_defaults']
      if all_defaults.nil? || all_defaults.empty?
        gem_defaults_path = File.expand_path('../_data/legal_defaults.yml', __dir__)
        all_defaults = YAML.safe_load_file(gem_defaults_path) if File.readable?(gem_defaults_path)
      end
      defaults = (all_defaults || {})[preset_key] || {}

      site_fallbacks = {
        'imprint_scope_websites' => config['url'].to_s,
        'websites' => config['url'].to_s
      }

      # Merge order: institutional preset -> site URL fallback -> explicit site.legal values
      result = defaults.dup
      site_fallbacks.each do |k, v|
        result[k] = v if result[k].nil? || result[k].to_s.empty?
      end
      custom.each do |k, v|
        result[k] = v unless v.nil?
      end

      # Normalize blank strings to nil so Liquid {% if legal.key %} evaluates false
      result.transform_values! { |v| v.is_a?(String) && v.strip.empty? ? nil : v }

      # Resolve language-specific keys (e.g. key_en when resolved_lang == 'en')
      if resolved_lang == 'en'
        result.keys.each do |k|
          if k.end_with?('_en')
            base_key = k.sub(/_en\z/, '')
            result[base_key] = result[k] unless result[k].nil?
          end
        end
      end

      # Compute rrze-legal derived section flags
      result['imprint_supervisory_authority_data'] = !result['imprint_supervisory_authority_name'].nil? if result['imprint_supervisory_authority_data'].nil?

      result['imprint_id_numbers_bankdata'] = %w[
        imprint_id_numbers_kontoinhaber
        imprint_id_numbers_iban
        imprint_id_numbers_bankname
        imprint_id_numbers_bic
      ].any? { |k| !result[k].nil? } if result['imprint_id_numbers_bankdata'].nil?

      result['imprint_id_numbers_exists'] = (
        %w[
          imprint_id_numbers_ustg
          imprint_id_numbers_tax
          imprint_id_numbers_duns
          imprint_id_numbers_eori
        ].any? { |k| !result[k].nil? } || result['imprint_id_numbers_bankdata']
      ) if result['imprint_id_numbers_exists'].nil?

      result['imprint_it_security_address'] = %w[
        imprint_it_security_postal_street
        imprint_it_security_postal_city
      ].any? { |k| !result[k].nil? } if result['imprint_it_security_address'].nil?

      result['imprint_it_security_data'] = (
        %w[
          imprint_it_security_name
          imprint_it_security_email
          imprint_it_security_url
          imprint_it_security_phone
        ].any? { |k| !result[k].nil? } || result['imprint_it_security_address']
      ) if result['imprint_it_security_data'].nil?

      result['accessibility_conformity_filled'] = %w[
        accessibility_compliance_method_label
        accessibility_compliance_status_creation_date
        accessibility_compliance_status_last_review_date
        accessibility_compliance_status_report_url
      ].any? { |k| !result[k].nil? } if result['accessibility_conformity_filled'].nil?

      result['accessibility_conformity_alert_style'] ||= 'alert-info'

      result
    end
  end
end

Liquid::Template.register_filter(Jekyll::LegalFilter)

Liquid::Template.register_tag('rrze_icon', Jekyll::FauElemental::RrzeIconTag)
