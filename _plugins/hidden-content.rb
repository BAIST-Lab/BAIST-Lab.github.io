# Remove content marked hidden before Jekyll renders or writes the public site.
# The source files remain in the repository so they can be restored from Decap CMS.
require 'jekyll'

Jekyll::Hooks.register :site, :post_read do |site|
  collections = site.collections.values
  collections << site.posts if site.respond_to?(:posts)
  collections.uniq.each do |collection|
    collection.docs.reject! { |document| document.data['hidden'] == true }
  end
end
