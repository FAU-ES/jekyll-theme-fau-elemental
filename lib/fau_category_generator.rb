# frozen_string_literal: true

module JekyllThemeFauElemental
  class CategoryArchivePage < Jekyll::Page
    def initialize(site, base, dir, category, posts, page_num, total_pages, category_slug)
      @site = site
      @base = base
      @dir  = dir
      @name = "index.html"

      process(@name)

      total_posts = site.posts.docs.count { |p| Array(p.data["categories"]).include?(category) }

      self.content = ""
      self.data = {
        "layout" => "archive",
        "title" => category,
        "category" => category,
        "category_slug" => category_slug,
        "paginated_posts" => posts,
        "total_posts" => total_posts,
        "pagination" => {
          "page" => page_num,
          "per_page" => CategoryArchiveGenerator::PER_PAGE,
          "total_pages" => total_pages,
          "total_posts" => total_posts,
          "base_path" => "/#{category_slug}/",
          "prev_path" => prev_page_path(category_slug, page_num),
          "next_path" => next_page_path(category_slug, page_num, total_pages)
        }
      }
    end

    private

    def prev_page_path(slug, page_num)
      return nil if page_num <= 1
      page_num == 2 ? "/#{slug}/" : "/#{slug}/page/#{page_num - 1}/"
    end

    def next_page_path(slug, page_num, total_pages)
      return nil if page_num >= total_pages
      "/#{slug}/page/#{page_num + 1}/"
    end
  end

  class CategoryArchiveGenerator < Jekyll::Generator
    safe true
    priority :low

    PER_PAGE = 6

    def generate(site)
      existing_urls = site.pages.map(&:url).to_set
      posts_by_category = Hash.new { |h, k| h[k] = [] }

      site.posts.docs.sort_by(&:date).reverse.each do |post|
        Array(post.data["categories"]).each do |cat|
          next if cat.to_s.strip.empty?
          posts_by_category[cat.to_s.strip] << post
        end
      end

      posts_by_category.each do |category, posts|
        slug = Jekyll::Utils.slugify(category)
        next if slug.empty?

        base_url = "/#{slug}/"
        if existing_urls.include?(base_url)
          Jekyll.logger.warn "CategoryArchive:", "Skipping category '#{category}' (#{base_url}) because a page already exists at that URL."
          next
        end

        total_pages = (posts.size.to_f / PER_PAGE).ceil
        total_pages = 1 if total_pages < 1

        (1..total_pages).each do |page_num|
          start_idx = (page_num - 1) * PER_PAGE
          slice = posts.slice(start_idx, PER_PAGE) || []
          dir = page_num == 1 ? slug : File.join(slug, "page", page_num.to_s)

          site.pages << CategoryArchivePage.new(
            site,
            site.source,
            dir,
            category,
            slice,
            page_num,
            total_pages,
            slug
          )
        end
      end
    end
  end
end
