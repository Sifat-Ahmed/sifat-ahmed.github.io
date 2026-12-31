# frozen_string_literal: true

require "fileutils"
require "tmpdir"
require "jekyll"
require "nokogiri"

# Build with controlled content so these checks remain valid as the blog grows.
ROOT = File.expand_path("..", __dir__)

def check(condition, message)
  raise message unless condition
end

def document(path)
  file = File.join(@output, path, "index.html")
  check(File.file?(file), "Missing page: #{path}")
  Nokogiri::HTML5(File.read(file, encoding: "UTF-8"))
end

def post(lang, slug, title, topic, key = nil)
  path = File.join(@source, "_posts", lang)
  FileUtils.mkdir_p(path)
  data = { "title" => title, "topic" => topic }
  data["translation_key"] = key if key
  File.write(File.join(path, "2025-03-17-#{slug}.md"), "#{data.to_yaml}---\n\n**Body**\n")
end

def build
  config = Jekyll.configuration("source" => @source, "destination" => @output, "quiet" => true)
  Jekyll::Site.new(config).process
end

# Check the author's own posts too. Jekyll can otherwise publish two posts
# at the same URL or omit an article with an unknown topic from the sidebar.
def check_content
  config = Jekyll.configuration("source" => ROOT, "destination" => @output, "quiet" => true)
  site = Jekyll::Site.new(config)
  site.read
  groups = site.data.fetch("categories")
  topics = groups.flat_map { |group| group.fetch("topics") }
  [groups, topics].each do |items|
    ids = items.map { |item| item.fetch("id") }
    check(ids.uniq == ids, "Duplicate category or topic ID in _data/categories.yml")
    items.each { |item| %w[en bn].each { |lang| item.fetch(lang) } }
  end

  urls = { "/blog/" => "English archive", "/blog/bn/" => "Bengali archive" }
  keys = {}
  site.posts.docs.each do |article|
    path = article.relative_path
    lang = article.data.fetch("lang")
    topic = article.data.fetch("topic")
    check(path.start_with?("_posts/#{lang}/"), "Unexpected language folder for #{path}")
    check(topics.any? { |t| t["id"] == topic }, "Unknown topic '#{topic}' in #{path}")
    check(!urls.key?(article.url), "#{path} shares #{article.url} with #{urls[article.url]}")
    urls[article.url] = path

    key = article.data["translation_key"]
    next if key.nil?

    check(key.is_a?(String) && !key.strip.empty?, "Expected a translation key string in #{path}")
    check(!keys.key?([lang, key]), "Duplicate #{lang} translation key '#{key}' in #{path}")
    keys[[lang, key]] = path
  end
  puts "Post paths, categories and translation keys checked."
end

Dir.mktmpdir("blog-check") do |dir|
  @source = File.join(dir, "source")
  @output = File.join(dir, "site")
  check_content
  FileUtils.mkdir_p(@source)
  %w[_config.yml _layouts _includes _data blog navbar.html sitemap.xml].each do |name|
    path = File.join(ROOT, name)
    FileUtils.cp_r(path, @source) if File.exist?(path)
  end

  Dir.chdir(@source) do
    build
    check(document("blog").at_css("html")["lang"] == "en", "English archive language")
    check(document("blog/bn").at_css("html")["lang"] == "bn", "Bengali archive language")

    post("en", "forecast", "Forecast & spring", "machine-learning", "weather")
    post("bn", "ful", "ফুল ফোটার সময়", "machine-learning", "weather")
    post("en", "note", "English only", "essays")
    post("bn", "note", "শুধু বাংলা", "python")
    build

    en = document("blog")
    bn = document("blog/bn")
    check(en.at_css("main").text.include?("English only"), "Missing standalone English article")
    check(!bn.text.include?("English only") && !en.text.include?("শুধু বাংলা"), "Language leak")
    check(bn.at_css("main").text.include?("শুধু বাংলা"), "Missing standalone Bengali article")
    check(en.at_css('main a[href="/blog/forecast/"]'), "English archive link")
    check(bn.at_css('main a[href="/blog/bn/ful/"]'), "Bengali archive link")
    check(en.css(".listing .meta").text.include?("Artificial Intelligence"), "English archive category")
    check(bn.css(".listing .meta").text.include?("প্রোগ্রামিং"), "Bengali archive category")
    forecast = document("blog/forecast")
    flower = document("blog/bn/ful")
    check(forecast.at_css('main a[lang="bn"][href="/blog/bn/ful/"]'), "Translation by key")
    check(flower.at_css('main a[lang="en"][href="/blog/forecast/"]'), "Return translation")
    check(flower.at_css("time").text.strip == "১৭ মার্চ ২০২৫", "Bengali date")
    check(forecast.at_css("article strong").text == "Body", "Markdown content")
    check(document("blog/note").at_css('main a[lang="bn"][href="/blog/bn/"]'), "Missing translation fallback")
    check(document("blog/bn/note").at_css('main a[lang="en"][href="/blog/"]'), "Reverse fallback")
    xml = Nokogiri::XML(File.read(File.join(@output, "sitemap.xml"))) { |c| c.strict }
    check(xml.text.include?("https://sifat-ahmed.com/blog/bn/ful/"), "Sitemap entry")
    puts "Archive, language, translation, date, Markdown and sitemap checks passed."

    tree = flower.at_css("aside")
    check(tree, "Missing sidebar")
    heading = tree.at_css(".tree-head")
    %w[data-show data-hide].each do |attr|
      check(heading[attr].include?(heading.at_css("span").text), "Missing visible Bengali label in #{attr}")
    end
    check(tree.at_css('.group[open] .topic[open] a[aria-current="page"][href="/blog/bn/ful/"]'), "Current post path")
    check(tree.at_css(".all .count").text.strip == "২", "Bengali post count")
    check(tree.text.include?("মেশিন লার্নিং") && tree.text.include?("শুধু বাংলা"), "Bengali topic and title")
    check(!tree.text.include?("প্রবন্ধ"), "Empty topic shown")
    check(!en.at_css("aside").text.include?("Python"), "Empty English topic shown")
    check(en.at_css('aside a[aria-current="page"][href="/blog/"]'), "Archive selection")
    check(Nokogiri::HTML5(File.read("navbar.html")).at_css('a[href="/blog/"]'), "Portfolio blog link")
    puts "Sidebar, navigation and active article checks passed."
  end
end
