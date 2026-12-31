# Sifat Ahmed’s website

GitHub Pages builds [sifat-ahmed.com](https://sifat-ahmed.com/) from `master`. The portfolio uses plain HTML. Jekyll turns Markdown posts into an [English blog](https://sifat-ahmed.com/blog/) and a [বাংলা ব্লগ](https://sifat-ahmed.com/blog/bn/).

## Publish from GitHub

You can publish from a browser. Each post is a Markdown file. The folder sets the language, and the `topic` field sets the subcategory. The sidebar finds its parent category automatically.

1. Open the [repository](https://github.com/Sifat-Ahmed/sifat-ahmed.github.io) on `master`. Go to [`_posts/en/`](_posts/en/) for English or [`_posts/bn/`](_posts/bn/) for Bengali.
2. Select **Add file → Create new file**. Enter just the filename, such as `2026-12-31-python-sorting.md`. Replace the date with your publication date in Tokyo. Use the format `YYYY-MM-DD-short-title.md`.
3. Paste one of the examples below. Keep the first line of three dashes, the metadata and the closing three dashes. Leave a blank line before your article. Pick a [topic ID](#choose-a-category-and-subcategory) for the sidebar.
4. Select **Preview** to check the Markdown. GitHub’s preview shows the text and code. The blog layout, sidebar and language switch appear when Jekyll builds the site.
5. Select **Commit changes** and enter a short message. To review before publishing, choose a new branch and open a pull request against `master`. For a translation or a category change, commit the other file on that same branch before merging the pull request.
6. Merge the pull request to publish. If your repository settings allow direct commits and you want to publish immediately, you can commit to `master` in step 5 instead. Check [GitHub Actions](https://github.com/Sifat-Ahmed/sifat-ahmed.github.io/actions) for the Pages build, then open the archive in the language you used.

The part after the date is the URL slug. Use lowercase letters, numbers and hyphens. Each slug must be unique within its language, even on different dates. The English slug `bn` is reserved for the Bengali archive.

## English and Bengali examples

Copy the contents of each block into its own file. Both posts use `topic: python` and share a translation key.

### English

- **File** `_posts/en/2026-12-31-python-sorting.md`
- **Sidebar** Programming → Python → Sorting a list in Python
- **URL** `/blog/python-sorting/`

````markdown
---
title: "Sorting a list in Python"
topic: python
translation_key: python-sorting
---

Use `sorted()` to create a new list without changing the original.

```python
print(sorted([3, 1, 2]))  # [1, 2, 3]
```
````

### বাংলা

- **File** `_posts/bn/2026-12-31-python-sorting.md`
- **Sidebar** প্রোগ্রামিং → পাইথন → পাইথনে লিস্ট সাজানো
- **URL** `/blog/bn/python-sorting/`

````markdown
---
title: "পাইথনে লিস্ট সাজানো"
topic: python
translation_key: python-sorting
---

মূল লিস্ট অপরিবর্তিত রেখে নতুন একটি সাজানো লিস্ট পেতে `sorted()` ব্যবহার করুন।

```python
print(sorted([3, 1, 2]))  # [1, 2, 3]
```
````

### Link translations or publish in one language

- Write each translation separately. Give both files the same `translation_key` so the language switch opens the matching article. Use each key only once per language. The titles, dates and slugs can differ.
- For a single-language post, omit `translation_key`. If the matching translation is missing, the switch opens the other language’s archive.
- Optionally add `description` for the archive summary or `sidebar_title` for a shorter sidebar label. To add a cover, upload the image to `img/blog/`, set `image: /img/blog/filename.webp` and write `image_alt` in the post’s language.
- See the [English](_posts/en/2026-12-31-welcome.md) and [Bengali](_posts/bn/2026-12-31-welcome.md) welcome posts for working examples.

<details>
<summary>Shorter examples for personal notes</summary>

| Language | Example filename                        | Published path            |
| -------- | --------------------------------------- | ------------------------- |
| English  | `_posts/en/2026-12-24-first-note.md`    | `/blog/first-note/`       |
| বাংলা    | `_posts/bn/2026-12-24-prothom-lekha.md` | `/blog/bn/prothom-lekha/` |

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

</details>

## Choose a category and subcategory

Use the same `topic` ID in either language. For example, `topic: python` places the article under **Programming → Python** or **প্রোগ্রামিং → পাইথন**. You only need this one field. Omitting it puts the post under Personal → Essays.

| Category                                      | Subcategory                                                | `topic` ID         |
| --------------------------------------------- | ---------------------------------------------------------- | ------------------ |
| Artificial Intelligence / কৃত্রিম বুদ্ধিমত্তা | Machine Learning / মেশিন লার্নিং                           | `machine-learning` |
| Artificial Intelligence / কৃত্রিম বুদ্ধিমত্তা | Deep Learning / ডিপ লার্নিং                                | `deep-learning`    |
| Artificial Intelligence / কৃত্রিম বুদ্ধিমত্তা | Computer Vision / কম্পিউটার ভিশন                           | `computer-vision`  |
| Artificial Intelligence / কৃত্রিম বুদ্ধিমত্তা | Natural Language Processing / প্রাকৃতিক ভাষা প্রক্রিয়াকরণ | `nlp`              |
| Research / গবেষণা                             | Research Methods / গবেষণা পদ্ধতি                           | `methods`          |
| Research / গবেষণা                             | Paper Reviews / গবেষণাপত্র পর্যালোচনা                      | `papers`           |
| Programming / প্রোগ্রামিং                     | Python / পাইথন                                             | `python`           |
| Programming / প্রোগ্রামিং                     | Software Engineering / সফটওয়্যার প্রকৌশল                  | `software`         |
| Life in Japan / জাপানে জীবন                   | Around Tokyo / টোকিওর আশপাশে                               | `tokyo`            |
| Life in Japan / জাপানে জীবন                   | Travel / ভ্রমণ                                             | `travel`           |
| Personal / ব্যক্তিগত                          | Essays / প্রবন্ধ                                           | `essays`           |
| Personal / ব্যক্তিগত                          | Notes / টুকরো কথা                                          | `notes`            |

## Create categories and subcategories

Open [`_data/categories.yml`](_data/categories.yml) on your branch and select the pencil icon to edit. Give each category a unique category ID and each subcategory a topic ID unique across the whole file. Use spaces for indentation and supply both `en` and `bn` labels. The order in this file determines the sidebar order.

### Add a subcategory to an existing category

To add **Databases** under **Programming**, find the existing `- id: code` block. Add the last line shown below to its `topics` list. Keep the four leading spaces so the dash lines up with the other topics. Leave any other topics in place.

```yaml
- id: code
  en: Programming
  bn: প্রোগ্রামিং
  topics:
    - { id: python, en: Python, bn: পাইথন }
    - { id: software, en: Software Engineering, bn: সফটওয়্যার প্রকৌশল }
    - { id: databases, en: Databases, bn: ডেটাবেস }
```

Select **Commit changes**. Use `topic: databases` in a post to list it under **Programming → Databases** or **প্রোগ্রামিং → ডেটাবেস**.

### Add a new category with two subcategories

To create **Books & Reading**, append this entire block at the bottom of the file. The first dash starts at the left edge.

```yaml
- id: books
  en: Books & Reading
  bn: বই ও পাঠ
  topics:
    - id: book-reviews
      en: Book Reviews
      bn: বই পর্যালোচনা
    - id: reading-list
      en: Reading List
      bn: পাঠতালিকা
```

Commit the change. Use `topic: book-reviews` for a review or `topic: reading-list` for a reading list. For example, this Bengali post appears under **বই ও পাঠ → বই পর্যালোচনা → আমার প্রিয় পাঁচটি বই**.

```markdown
---
title: "আমার প্রিয় পাঁচটি বই"
topic: book-reviews
---

এই পাঁচটি বই কেন আমার ভালো লেগেছে, তা নিয়েই আজকের লেখা।
```

**If a category is missing**, check the exact spelling of `topic` against the ID in the YAML file. Each language shows only categories and subcategories with published posts in that language. Jekyll updates counts, links and the sitemap on each build. Other translated interface labels live in [`_data/blog.yml`](_data/blog.yml).

## Preview locally (optional)

With Ruby and RubyGems available, run these commands from the repository root. The local checks use GitHub Pages 232 and Jekyll 3.10.

```sh
gem install github-pages -v 232
gem install webrick
ruby test/blog.rb
github-pages build
jekyll serve
```

Open [the local English archive](http://127.0.0.1:4000/blog/) and [the local Bengali archive](http://127.0.0.1:4000/blog/bn/). The test checks real post metadata, then builds temporary examples to verify both archives, the sidebar, translations, unpaired posts, dates, and sitemap links.

Future-dated posts appear on the first build on or after their date. To withhold a draft from the site, add `published: false`. Files committed to this public repository remain visible on GitHub.
