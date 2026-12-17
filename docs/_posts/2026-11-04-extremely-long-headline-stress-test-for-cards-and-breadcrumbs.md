---
layout: post
title: "Extremely Long Headline Stress Test for Multi-Column Teaser Cards, News Lists, Archive Grids, and Breadcrumb Truncation Behavior"
date: 2026-11-04 11:45:00 +0100
author: "QA & Visual Debugging"
categories: ["Testing", "Accessibility"]
tags: ["stress-test", "breadcrumbs", "typography"]
image: "/assets/images/logo.svg"
excerpt: "An intentionally verbose title and multi-sentence excerpt designed to verify line-height, word wrapping, card height alignment, and 50-character breadcrumb ellipsis truncation across desktop and mobile viewports."
---

Long titles frequently occur in academic announcements, grant notifications, and symposium proceedings.

This article verifies three layout invariants:

* **Breadcrumbs**: `_includes/components/breadcrumbs.html` truncates `current_title` at 50 characters with an ellipsis (`…`) while preserving the full title in the `title` tooltip attribute.
* **Card equalization**: Adjacent cards in 2-column and 3-column grids align cleanly without overflowing container bounds.
* **Line-length readability**: Body copy stays constrained to an optimal measure (`65ch`–`75ch`) inside `.wp-block-post-content`.
