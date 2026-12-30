---
layout: home
title: "FAU Elemental Jekyll Theme"
quick_links:
  - title: "Site Configuration"
    excerpt: "Configure _config.yml, faculty branding, navigation, search, and pagination."
    url: "/configuration/site-configuration/"
  - title: "Layouts"
    excerpt: "Pre preset page layouts. "
    url: "/layouts/"
  - title: "Incude Components"
    excerpt: "See a list of components that can be included"
    url: "/includes/"
hero:
  type: chair
  title: "FAU Elemental Jekyll"
  description: "Jekyll port of FAU-Elemental,and related plugins: RRZE Elements Blocks, RRZE Legal, RRZE Calendar — documentation and live visual debugging suite."
  button_text: "Explore Configuration"
  button_url: "/configuration/"
  image: "/images/tropical_reef1.png"
image_credits:
  - text: "Ignacio Palacios"
    url: "https://www.britannica.com/place/Great-Barrier-Reef#/media/1/242906/68647"
---
{% include components/meta-headline.html text="Documentation Portals" level="h2" %}
{% include components/big-button.html items=page.quick_links size="large" variant="filled" %}

{% include components/meta-headline.html text="Note" level="h2" %}

The project is meant to be used internally. A new website can be templated from [this starter site](https://github.com/FAU-ES/jekyll-starter-fau-elemental). The files of the theme itself are on [GitHub {% icon name="brands/github" %}](https://github.com/FAU-ES/jekyll-theme-fau-elemental) as well.

{% include elements/alert.html
   style="info"
   content="Note that this is not an official version of the theme, just a port to make the openly accessible stylesheets and Javascript usable with Jekyll. For the official WordPress theme, see this site of the [RRZE](https://www.wp.rrze.fau.de/themes/fau-elemental/)."
%}

**NOTE** that this docs site, the theme's files and the starter are all hosted on GitHub and not on the FAU's servers!

Also note that much of the content was machine-generated, so the theme can be assessed with properly-sized content. Everything was meant to be made up, **ANY RESEMBLANCE OF THE CONTENT'S SPECIFICS IS A RESULT OF PURE CHANCE**.



<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Why Jekyll?" level="h2" %}

#### It is simply a better CMS than WordPress. 

* **Static website**: Less compute, smaller attack surfaces - better for the environment, as fast as it gets. No dinosaur PHP.
* **Markdown editing**: Use text-only editing, no clicking around in a browser window. Better scaling, and easier integration with more complex pipelines.
* **Offline editing**: Build files are always accessible. Edit offline, rebuild and deploy in seconds.
* **Programmable templating**: Use Liquid for filling templates from .yaml/.csv files. Generate pages with plugins or directly with ruby.
{: .wp-block-list}

</div>


{% include components/meta-headline.html text="Architecture Overview" level="h2" %}

This site serves both as the **documentation manual** and the **visual regression test suite** for `jekyll-theme-fau-elemental`. Every layout, hero, core block, custom component, `rrze-elements-blocks` widget, and `rrze-legal` template is rendered with multiple variants (dark/light surfaces, with/without images, varying item counts, and edge-case lengths).


{% include components/meta-headline.html text="Example posts - mostly garbage content, but sometimes useful" level="h2" %}
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h3" %}

