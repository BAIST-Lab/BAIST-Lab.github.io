require 'liquid'
require 'nokogiri'

module Jekyll
  module ImageCaptionFilters
    # Markdown image titles are tooltips by default; show them below standalone images.
    def image_captions(html)
      fragment = Nokogiri::HTML.fragment(html.to_s)
      changed = false

      fragment.css('p').each do |paragraph|
        next if paragraph.ancestors('figure').any?

        children = paragraph.children.reject { |node| node.text? && node.text.strip.empty? }
        next unless children.size == 1

        image = children.first
        if image.name == 'a'
          linked = image.children.reject { |node| node.text? && node.text.strip.empty? }
          next unless linked.size == 1
          image = linked.first
        end
        next unless image.name == 'img'

        title = image['title'].to_s.strip
        next if title.empty?

        figure = Nokogiri::XML::Node.new('figure', fragment.document)
        figure['class'] = 'figure'
        media = Nokogiri::XML::Node.new('div', fragment.document)
        media['class'] = 'figure-image'
        caption = Nokogiri::XML::Node.new('figcaption', fragment.document)
        caption['class'] = 'figure-caption'
        caption.content = title

        media.add_child(paragraph.children)
        figure.add_child(media)
        figure.add_child(caption)
        paragraph.replace(figure)
        changed = true
      end

      changed ? fragment.to_html : html
    end
  end
end

Liquid::Template.register_filter(Jekyll::ImageCaptionFilters)
