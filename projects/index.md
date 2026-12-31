---
title: Research Outcomes
body_class: page-projects page-top-level
nav:
  order: 2
  title: {zh: 研究成果, en: Research Outcomes}
---

<h1 class="lang-zh">{% include icon.html icon="fa-solid fa-wrench" %}研究成果</h1>
<h1 class="lang-en">{% include icon.html icon="fa-solid fa-wrench" %}Research Outcomes</h1>

{% include section.html %}

{% assign featured_publications = site.featured_publications | where_exp: "publication", "publication.hidden != true" %}
{% if featured_publications.size > 0 %}
<h2 class="lang-zh">代表工作</h2>
<h2 class="lang-en">Featured Works</h2>

{% assign featured_categories = site.featured_categories
  | where_exp: "category", "category.hidden != true"
  | sort: "order"
%}
<div class="featured-publication-categories">
{% for category in featured_categories %}
{% assign category_works = featured_publications | where: "category", category.title %}
{% if category_works.size > 0 %}
<section class="featured-publication-category">
  <h3 class="featured-publication-category-title">
    <span class="lang-zh">{{ category.name.zh }}</span><span class="lang-en">{{ category.name.en }}</span>
  </h3>
  <div class="featured-publication-grid">
    {% for publication in category_works %}
      {% include featured-publication-card.html publication=publication %}
    {% endfor %}
  </div>
</section>
{% endif %}
{% endfor %}

{% assign uncategorized_count = 0 %}
{% for publication in featured_publications %}
  {% assign matched_categories = featured_categories | where: "title", publication.category %}
  {% if matched_categories.size == 0 %}
    {% assign uncategorized_count = uncategorized_count | plus: 1 %}
  {% endif %}
{% endfor %}
{% if uncategorized_count > 0 %}
<section class="featured-publication-category">
  <h3 class="featured-publication-category-title">
    <span class="lang-zh">未分类</span><span class="lang-en">Uncategorized</span>
  </h3>
  <div class="featured-publication-grid">
    {% for publication in featured_publications %}
      {% assign matched_categories = featured_categories | where: "title", publication.category %}
      {% if matched_categories.size == 0 %}
      {% include featured-publication-card.html publication=publication %}
      {% endif %}
    {% endfor %}
  </div>
</section>
{% endif %}

</div>

{% include section.html %}
{% endif %}

{% assign results = site.projects
  | where_exp: "project", "project.hidden != true"
  | sort: "start_date"
  | reverse
%}
{% if results.size > 0 %}
<h2 class="lang-zh">研究课题</h2>
<h2 class="lang-en">Research Topics</h2>

<div class="research-result-list">
  {% for result in results %}
    {% include research-result-summary.html project=result %}
  {% endfor %}
</div>
{% else %}
<p class="lang-zh center">暂无研究成果。</p>
<p class="lang-en center">No research outcomes are available yet.</p>
{% endif %}
