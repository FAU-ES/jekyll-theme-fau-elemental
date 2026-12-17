---
layout: portal
title: "Heroes"
permalink: /heroes/
hero:
  title: "Hero Components"
  description: "Compare all six FAU-Elemental hero layouts across university, faculty, chair, portal, standard page, and post contexts."
portal_items:
  - title: "FAU Hero (hero-fau)"
    description: "Full-bleed university cover hero with dark overlay and tertiary CTA button (website_type: fau)."
    url: "/heroes/hero-fau/"
    image: "images/heroes/fau_hero_thumb.png"
  - title: "Faculty Hero (hero-faculty)"
    description: "Split faculty hero with faculty accent panel and cover image (website_type: faculty)."
    url: "/heroes/hero-faculty/"
    image: "images/heroes/faculty_hero_thumb.png"
  - title: "Chair Hero (hero-chair)"
    description: "Split chair/institute hero with secondary CTA button and faculty-tinted background."
    url: "/heroes/hero-chair/"
    image: "images/heroes/chair_hero_thumb.png"
  - title: "Portal Hero (hero-portal)"
    description: "Two-column portal landing hero paired with portal-menu navigation cards."
    url: "/heroes/hero-portal/"
    image: "images/heroes/portal_hero_thumb.png"
  - title: "Page Hero (hero-page)"
    description: "Standard content page header with optional featured image and hide_hero toggle."
    url: "/heroes/hero-page/"
    image: "images/heroes/page_hero_thumb.png"
  - title: "Post Hero (hero-post)"
    description: "Editorial article header displaying publication/update date, category pills, and alignfull featured image."
    url: "/heroes/hero-post/"
    image: "images/heroes/post_hero_thumb.png"
---

{% include components/meta-headline.html text="This layout" level="h2" %}


<div class="wp-block-columns">
<div class="wp-block-column" markdown="1">

##### Entries in `portal_items`

- **`title`**: The main title  
- **`description`**: Description of the entry   
- **`url`**: Where the entry points  
- **`image`**: The thumbnail's source   
</div>
<div class="wp-block-column" markdown="1">

{% capture side_note %}

### Note!

This page is an example for the `portal` layout. The links are set in the `portal_items` page variable. This can also be manually inserted into a page, although this layout solution is much cleaner. This paragraph here is shown as an [alert-box](../elements-blocks/alerts-notices-and-cta/) within [standard columns](../core-blocks/columns-and-layout/). 

{% endcapture %}

{% include elements/alert.html style="example" content=side_note %}

</div>
</div>

<br>

{% include components/meta-headline.html text="Contents" level="h2" %}

Each hero page below sets the matching `website_type` and `hero` front matter so you can inspect both the **header bar behavior** and the **hero layout** at desktop and mobile breakpoints.

