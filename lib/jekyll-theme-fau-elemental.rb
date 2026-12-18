# frozen_string_literal: true

require "jekyll"
require_relative "fau_category_generator"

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
    class IconTag < Liquid::Tag
      def initialize(tag_name, markup, tokens)
        super
        @markup = markup.strip
      end

      def render(context)
        site = context.registers[:site]
        args = {}
        @markup.scan(/(\w+)=(?:"([^"]*)"|'([^']*)'|([^\s]+))/) do |k, dq, sq, bare|
          args[k] = dq || sq || context[bare] || bare
        end

        raw_name = if args.key?('name')
                     args['name']
                   elsif @markup =~ /\A["'](.*)["']\z/
                     Regexp.last_match(1)
                   else
                     context[@markup] || @markup
                   end
        return '' if raw_name.nil? || raw_name.to_s.strip.empty?

        icon_path = raw_name.to_s.strip.tr('\\', '/')
        icon_path = icon_path.gsub(/\s+/, '/') unless icon_path.include?('/')
        symbol_id = icon_path.tr('/', '-')

        extra_class = args['class'] && !args['class'].to_s.empty? ? " #{args['class']}" : ''
        class_attr = "icon icon-#{symbol_id}#{extra_class}".strip

        size_rules = []
        if args['size'] && !args['size'].to_s.strip.empty?
          s = args['size'].to_s.strip
          s = "#{s}px" if s =~ /\A\d+(\.\d+)?\z/
          size_rules << "width:#{s}" << "height:#{s}"
        end

        custom_style = args['style'] && !args['style'].to_s.strip.empty? ? args['style'].to_s.strip.sub(/;\z/, '') : nil

        candidates = [
          File.join(site.source, 'assets', 'build', 'elements', 'assets', 'svg', "#{icon_path}.svg"),
          File.join(File.expand_path('..', __dir__), 'assets', 'build', 'elements', 'assets', 'svg', "#{icon_path}.svg")
        ]
        svg_file = candidates.find { |p| File.readable?(p) }

        if svg_file
          svg_content = File.read(svg_file)
          view_box = svg_content[/viewBox="([^"]+)"/, 1] || '0 0 24 24'
          inner = svg_content.sub(/\A.*?<svg[^>]*>/m, '').sub(/<\/svg>.*\z/m, '').strip

          styles = ['fill:currentColor', 'width:1em', 'height:1em', 'vertical-align:-0.125em'] + size_rules
          styles << custom_style if custom_style

          %(<svg class="#{class_attr}" viewBox="#{view_box}" style="#{styles.join(';')};" aria-hidden="true">#{inner}</svg>)
        else
          css_var = "--icon-#{symbol_id}"
          styles = [
            'display:inline-block',
            'width:1em',
            'height:1em',
            'vertical-align:-0.125em',
            'background-color:currentColor',
            "-webkit-mask:var(#{css_var}) no-repeat center/contain",
            "mask:var(#{css_var}) no-repeat center/contain"
          ] + size_rules
          styles << custom_style if custom_style

          %(<span class="#{class_attr}" style="#{styles.join(';')};" aria-hidden="true"></span>)
        end
      end
    end
  end
end

module Jekyll
  module LegalFilter
    NON_ACCESSIBLE_ALIASES = {
      'pdf_not_accessible' => '1',
      'third_party_documents' => '3',
      'videos_no_subtitles' => '4',
      'maps_no_description' => '5',
      'images_no_alt' => '6',
      'layout_tables' => '7',
      'multilingual_lang_missing' => '8',
      'logo_contrast' => '9'
    }.freeze

    def build_legal_context(site_drop = nil, lang = nil)
      jekyll_site = @context.registers[:site] || (site_drop.respond_to?(:site) ? site_drop.site : site_drop)
      config = jekyll_site.config || {}
      custom = config['legal'] || {}
      preset_key = custom['preset'] || 'fau'

      page_obj = @context.registers[:page] || {}
      resolved_lang = (lang || page_obj['lang'] || config['lang'] || (config['fau_theme'] && config['fau_theme']['language']) || 'de').to_s[0, 2].downcase
      lang_key = resolved_lang == 'en' ? 'en' : 'de'

      data = jekyll_site.data || {}
      all_defaults = data['legal_defaults']
      if all_defaults.nil? || all_defaults.empty?
        gem_defaults_path = File.expand_path('../_data/legal_defaults.yml', __dir__)
        all_defaults = YAML.safe_load_file(gem_defaults_path) if File.readable?(gem_defaults_path)
      end
      all_defaults ||= {}
      defaults = all_defaults[preset_key] || {}
      acc_meta = all_defaults['_accessibility_meta'] || {}

      site_fallbacks = {
        'imprint_scope_websites' => config['url'].to_s,
      }

      result = defaults.dup
      site_fallbacks.each do |k, v|
        result[k] = v if result[k].nil? || result[k].to_s.empty?
      end
      custom.each do |k, v|
        result[k] = v unless v.nil?
      end

      result.transform_values! { |v| v.is_a?(String) && v.strip.empty? ? nil : v }

      if resolved_lang == 'en'
        result.keys.each do |k|
          if k.end_with?('_en')
            base_key = k.sub(/_en\z/, '')
            result[base_key] = result[k] unless result[k].nil?
          end
        end
      end

      # Imprint derived flags
      result['imprint_supervisory_authority_data'] = %w[
        imprint_supervisory_authority_name
        imprint_supervisory_authority_postal_street
        imprint_supervisory_authority_postal_code
        imprint_supervisory_authority_postal_city
      ].any? { |k| !result[k].nil? } if result['imprint_supervisory_authority_data'].nil?

      result['imprint_id_numbers_bankdata'] = %w[
        imprint_id_numbers_kontoinhaber
        imprint_id_numbers_iban
        imprint_id_numbers_bic
      ].all? { |k| !result[k].nil? } if result['imprint_id_numbers_bankdata'].nil?

      result['imprint_id_numbers_exists'] = %w[
        imprint_id_numbers_ustg
        imprint_id_numbers_tax
        imprint_id_numbers_duns
        imprint_id_numbers_eori
        imprint_id_numbers_iban
        imprint_id_numbers_bic
      ].any? { |k| !result[k].nil? } if result['imprint_id_numbers_exists'].nil?

      result['imprint_it_security_address'] = %w[
        imprint_it_security_postal_co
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

      # Accessibility conformity status (driven by upstream _accessibility_meta)
      conformity_map = (acc_meta['conformity'] || {}).transform_keys(&:to_s)
      conformity_key = (result['accessibility_compliance_status_conformity'] || result['accessibility_conformity'] || '1').to_s
      conformity = conformity_map[conformity_key] || conformity_map['1'] || {}
      result['accessibility_conformity_label'] ||= conformity[lang_key]
      result['accessibility_conformity_alert_style'] ||= conformity['style'] || 'alert-info'
      result['accessibility_conformity_filled'] = conformity['filled'] if result['accessibility_conformity_filled'].nil?

      # Accessibility evaluation method (driven by upstream _accessibility_meta)
      methods_map = (acc_meta['methods'] || {}).transform_keys(&:to_s)
      method_key = (result['accessibility_compliance_status_method'] || result['accessibility_method'] || '1').to_s
      method_entry = methods_map[method_key]
      result['accessibility_compliance_method_label'] ||= method_entry[lang_key] if method_entry

      # Accessibility non-accessible content selection list (suppressed when conformity is '-1' or '2')
      non_acc_map = (acc_meta['non_accessible_items'] || {}).transform_keys(&:to_s)
      if result['accessibility_non_accessible_content_list'].nil? && !%w[-1 2].include?(conformity_key)
        raw_list = result['accessibility_statement_non_accessible_content_list']
        selected_ids = if raw_list.is_a?(Hash)
                         raw_list.select { |_, enabled| enabled }.keys.map { |k| NON_ACCESSIBLE_ALIASES[k.to_s] || k.to_s }
                       else
                         Array(raw_list).map { |k| NON_ACCESSIBLE_ALIASES[k.to_s] || k.to_s }
                       end
        items = non_acc_map.select { |id, _| selected_ids.include?(id) }.values.map { |entry| entry[lang_key] }
        result['accessibility_non_accessible_content_list'] = items.empty? ? nil : "<ul>#{items.map { |t| "<li>#{t}</li>" }.join}</ul>"
      end

      result
    end
  end
end


module Jekyll
  module FileMetadataFilter
    UNITS = %w[Bytes KB MB GB TB].freeze

    def file_metadata(url)
      return {} if url.nil? || url.to_s.strip.empty?

      clean_url = url.to_s.strip.split('?').first.split('#').first
      return {} if clean_url =~ /\Ahttps?:\/\//i

      rel_path = clean_url.sub(/\A\//, '')
      site = @context.registers[:site]

      candidates = [
        File.join(site.source, rel_path),
        File.join(File.expand_path('..', __dir__), rel_path)
      ]
      file_path = candidates.find { |p| File.file?(p) && File.readable?(p) }

      filename = File.basename(rel_path)
      ext = File.extname(filename).delete('.').upcase

      unless file_path
        return {
          'filename' => filename,
          'type' => ext
        }
      end

      bytes = File.size(file_path)
      formatted_size = if bytes <= 0
                         '0 Bytes'
                       else
                         exp = (Math.log(bytes) / Math.log(1024)).floor
                         exp = UNITS.length - 1 if exp >= UNITS.length
                         val = bytes.to_f / (1024**exp)
                         formatted_num = exp.zero? ? bytes.to_s : format('%.1f', val).sub(/\.0\z/, '')
                         "#{formatted_num} #{UNITS[exp]}"
                       end

      {
        'filename' => filename,
        'filesize' => formatted_size,
        'type' => ext
      }
    end
  end
end

Jekyll::Hooks.register :site, :after_init do |site|
  site.config['collections'] ||= {}
  unless site.config['collections'].key?('events')
    site.config['collections']['events'] = {
      'output' => true,
      'permalink' => '/events/:slug/'
    }
    site.collections['events'] = Jekyll::Collection.new(site, 'events')
  end

  site.config['defaults'] ||= []
  has_events_default = site.config['defaults'].any? do |d|
    d.dig('scope', 'type') == 'events'
  end
  unless has_events_default
    site.config['defaults'] << {
      'scope' => { 'path' => '', 'type' => 'events' },
      'values' => { 'layout' => 'single-event' }
    }
  end
end

Liquid::Template.register_filter(Jekyll::FileMetadataFilter)

Liquid::Template.register_filter(Jekyll::LegalFilter)

Liquid::Template.register_tag('icon', Jekyll::FauElemental::IconTag)
