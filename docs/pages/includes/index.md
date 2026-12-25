---
layout: page 
title: "Includes"
permalink: /includes/
---

The main navigational menu is filtered here to show all include items in a portal menu. This section includes the basic elements that are used to create the layouts. Much of the functionality offereed by layouts can be achieved by combining some of the basic layouts (e.g. [page](../layouts/page/), and some includes. 

{% assign incitems=site.data.navigation.main_menu | where: 'title', 'Includes' %}

{%assign items=incitems[0].children%}

{% include components/portal-menu.html
   items=items
   no_thumbs=true
   show_subs=false
%}

