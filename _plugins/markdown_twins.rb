# Writes a raw-markdown twin next to each post and each markdown page:
#   /2025-01-21-who-am-i/  ->  /2025-01-21-who-am-i.md
#   /aboutme.html          ->  /aboutme.md
# Agents can fetch the .md URL and get a clean body that starts with a heading.
require "fileutils"

module KulikodeMarkdownTwins
  FRONT_MATTER = /\A---\s*\n.*?\n---\s*\n/m.freeze
  SKIP_PAGES = %w[index.md 404.html].freeze

  def self.title_block(data, site)
    title = data["title"].to_s.strip
    return "" if title.empty?

    block = "# #{title}\n\n"
    subtitle = data["subtitle"].to_s.strip
    block += "_#{subtitle}_\n\n" unless subtitle.empty?
    block
  end

  def self.write_twin(site, relative_path, data, name)
    source = File.join(site.source, relative_path)
    return unless File.file?(source)

    body = File.read(source).sub(FRONT_MATTER, "").strip
    return if body.empty?

    target = File.join(site.dest, "#{name}.md")
    FileUtils.mkdir_p(File.dirname(target))
    File.write(target, title_block(data, site) + body + "\n")
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  site.posts.docs.each do |post|
    name = post.url.split("/").reject(&:empty?).last
    next if name.nil?

    KulikodeMarkdownTwins.write_twin(site, post.relative_path, post.data, name)
  end

  site.pages.each do |page|
    next unless page.path.end_with?(".md")
    next if KulikodeMarkdownTwins::SKIP_PAGES.include?(page.path)
    next if page.data["markdown_twin"] == false

    KulikodeMarkdownTwins.write_twin(site, page.path, page.data, File.basename(page.path, ".md"))
  end
end
