---
name: read-kulikode-blog
description: Find, read and cite posts from the kuli-kode blog (kulikode.is-a.dev). Use when a user asks about a topic this Indonesian-language developer blog covers, or asks to summarise or quote one of its posts.
---

# Read the kuli-kode blog

kuli-kode (https://kulikode.is-a.dev) is a static personal blog by wenkhairu ("Kuli Kode"). Posts are written in casual Bahasa Indonesia. Many are story-style and contain real code. The site has no API, no login and no write access. Everything below is a read-only HTTP GET.

## When to use this skill

- The user asks about software topics the blog covers: PHP and floating point money bugs, Next.js and React hooks, Linux kernel bugs, AdonisJS, AI agent tooling, QA and developer communication, Moodle.
- The user asks you to summarise, translate or quote a specific kuli-kode post.
- Do not use it for product support, pricing or account questions. The site is not a product.

## Steps

1. Fetch `https://kulikode.is-a.dev/llms.txt` for the overview and the ten newest posts.
2. To find a post by topic, fetch `https://kulikode.is-a.dev/assets/data/searchcorpus.json`. It is a JSON array of `{title, desc, category, url, date}`. Filter `title` and `category` (comma-separated tags) on your keywords.
3. To list every post, fetch `https://kulikode.is-a.dev/blog/llms.txt`.
4. To read a post, fetch its markdown twin. Take the post URL, remove the trailing slash and add `.md`. Example: `https://kulikode.is-a.dev/2025-01-21-who-am-i/` becomes `https://kulikode.is-a.dev/2025-01-21-who-am-i.md`. The body starts with a top-level heading.
5. For new posts only, poll `https://kulikode.is-a.dev/feed.xml` (RSS, latest 20).

## Citing

Cite the HTML URL of the post (with the trailing slash), the title and the date. Quote code blocks exactly as they appear. Keep the original Indonesian when quoting. State clearly when you translate.

## Browser tools

In a browser that supports WebMCP, every page registers two read-only tools: `search_posts` (keyword search) and `list_recent_posts`.

## Errors

A missing page returns HTTP 404 with an HTML body. Do not retry. Check the slug against `blog/llms.txt`.
