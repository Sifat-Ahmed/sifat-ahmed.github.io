# Sifat Ahmed’s website

GitHub Pages builds [sifat-ahmed.com](https://sifat-ahmed.com/) from `master`. The portfolio uses plain HTML. Jekyll turns Markdown posts into an [English blog](https://sifat-ahmed.com/blog/) and a [বাংলা blog](https://sifat-ahmed.com/blog/bn/).

## Write a post

Create a UTF-8 Markdown file on a branch, either locally or with **Add file → Create new file** on GitHub. Use the publication date in Tokyo and a short, lowercase slug. Each slug must be unique **within its language**, even on different dates. The English slug `bn` is reserved for the Bengali archive.

| Language | Example filename                        | Published path            |
| -------- | --------------------------------------- | ------------------------- |
| English  | `_posts/en/2026-12-24-first-note.md`    | `/blog/first-note/`       |
| বাংলা    | `_posts/bn/2026-12-24-prothom-lekha.md` | `/blog/bn/prothom-lekha/` |

Start the file with metadata between two lines of three dashes. Leave a blank line before the article.

```markdown
---
title: "A first note"
description: "One sentence for the archive and search results."
topic: notes
translation_key: first-note
---

Write your article here in Markdown.
```

For a translation, create a file in the other language folder and reuse the same `translation_key`. The titles, dates, and slugs can differ. Translate the text yourself.

```markdown
---
title: "আমার প্রথম লেখা"
description: "ব্লগের প্রথম লেখার সংক্ষিপ্ত পরিচয়।"
topic: notes
translation_key: first-note
---

এখানে বাংলায় লিখুন।
```

- For a single-language post, omit `translation_key`. When there is no matching translation, the language switch opens the other archive. A key can appear only once per language.
- Choose a `topic` ID from [the category list](_data/categories.yml), such as `machine-learning`, `python`, `tokyo`, or `notes`. The default is `essays`.
- Optionally set `sidebar_title` for a shorter label. For a cover, add an image to `img/blog/`, set `image: /img/blog/filename.webp`, and describe the image in `image_alt` in the post’s language.
- See the [English](_posts/en/2026-12-31-welcome.md) and [Bengali](_posts/bn/2026-12-31-welcome.md) welcome posts for working examples.

## Change the sidebar

Edit [`_data/categories.yml`](_data/categories.yml) to reorder categories or add a topic under a category’s `topics` list. Give each topic a unique ID and both labels, for example `- { id: databases, en: Databases, bn: ডেটাবেস }`. Use that ID in the post’s `topic` field.

The sidebar lists each language separately. It shows only categories and topics with published posts. Counts, article links, and the sitemap update on each build. Other translated interface text lives in [`_data/blog.yml`](_data/blog.yml).

## Preview and publish

With Ruby and RubyGems available, run these commands from the repository root. The local checks use GitHub Pages 232 and Jekyll 3.10.

```sh
gem install github-pages -v 232
gem install webrick
ruby test/blog.rb
github-pages build
jekyll serve
```

Open [the local English archive](http://127.0.0.1:4000/blog/) and [the local Bengali archive](http://127.0.0.1:4000/blog/bn/). The test checks real post metadata, then builds temporary examples to verify both archives, the sidebar, translations, unpaired posts, dates, and sitemap links.

Open a pull request against `master`. After merge, GitHub Pages publishes the site. Future-dated posts appear on the first build on or after their date. To withhold a draft from the site, add `published: false`. Files committed to this public repository remain visible on GitHub.
