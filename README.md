# Flutter News

A clean, editorial news reader for Android, iOS and web. Top headlines,
ten topics, full-text search, saved articles, dark mode and an
English/Arabic language toggle. Live news comes from the free
[GNews](https://gnews.io) API (100 requests/day, no card required).

## Screenshots

| Home | Search | Categories |
| --- | --- | --- |
| ![Home](Screenshots/home.jpg) | ![Search](Screenshots/search.jpg) | ![Categories](Screenshots/categories.jpg) |

| Category feed | Article | Saved |
| --- | --- | --- |
| ![Category](Screenshots/category.jpg) | ![Article](Screenshots/article.jpg) | ![Saved](Screenshots/saved.jpg) |

| Home (Arabic) | Home (dark) | Article (dark) |
| --- | --- | --- |
| ![Home AR](Screenshots/home_ar.jpg) | ![Home dark](Screenshots/dark_home.jpg) | ![Article dark](Screenshots/dark_article.jpg) |

## Setup

1. Get a free GNews key: sign up at https://gnews.io/register (email or
   Google, no card), confirm the email code if asked, then copy your API
   key from the dashboard.
2. Create your `.env` in the project root (copy `.env.example`):

   ```
   GNEWS_API_KEY=paste_your_key_here
   ```

3. Run it:

   ```
   flutter pub get
   flutter run
   ```

No key yet? The app still runs in **demo mode** on bundled sample
articles, so you can try every screen first. A "Demo data" badge shows
when live news is off.

`.env` is git-ignored. Never commit your key or paste it into code.

## Features

- Top headlines and ten topics, in English or Arabic (header toggle,
  remembered between launches; full RTL layout in Arabic)
- Full-text search
- Article page that opens the original story
- Saved articles (heart), kept on device
- Light and dark themes
- Graceful states: loading, offline, empty, daily-limit and bad-key
  messages in plain language

## Project structure

```
lib/
  l10n/app_strings.dart   EN/AR strings + locale toggle
  models/                 ArticleModel (GNews JSON), CategoryModel
  data/                   topics, bundled demo articles
  services/news_service.dart  GNews client (demo fallback without a key)
  screen/                 splash, home, categories, search, article, saved
  widget/                 news cards, states, language toggle
```

## Notes on the GNews free plan

100 requests/day, 1 request/second, up to 10 articles per request and
headlines delayed ~12 hours. The app stays well inside this: one request
per screen, ten articles each. If you hit the daily limit the app says so
and recovers the next day.
