---
layout: page 
title: "Style"
permalink: /style/
---

The main navigational menu is filtered here to show all include items in a portal menu. 

This section includes basic markdown-markup and simple html-tags for basic layouts. Some of the elements are also available as [include components](/..includes/). 

{% assign incitems=site.data.navigation.main_menu | where: 'title', 'Style' %}

{%assign items=incitems[0].children%}

{% include components/portal-menu.html
   items=items
   no_thumbs=true
   show_subs=false
%}


