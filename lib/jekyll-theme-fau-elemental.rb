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
