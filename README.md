# Chess Trainer — как выложить сайт

Нужны два бесплатных сервиса: **Supabase** (аккаунты и база данных) и **GitHub Pages** (хостинг).

## 1. Supabase (≈10 минут)
1. Зарегистрируйся на supabase.com и создай новый проект (Free). Пароль базы сохрани где-нибудь.
2. Слева **SQL Editor → New query**: вставь содержимое файла `supabase.sql`, нажми **Run**.
3. **Authentication → Sign In / Providers → Email**: выключи **Confirm email**, сохрани.
4. **Project Settings → API** (или **API Keys**): скопируй **Project URL** и **publishable / anon key**.
5. Открой `config.js` и вставь их вместо `YOUR-PROJECT...` и `YOUR-PUBLISHABLE-KEY`.

Ключ из `config.js` — публичный, так и задумано: каждый пользователь видит только свои данные (это задаёт `supabase.sql`). Пароли Supabase хранит сам, в зашифрованном виде.

## 2. GitHub Pages (≈5 минут)
1. На github.com: **New repository**, например `chess-trainer`.
2. **Add file → Upload files**: перетащи ВСЕ файлы и папки из этого архива (`index.html`, `config.js`, `board/`, `piece/`, `vendor/`). Нажми **Commit changes**.
3. **Settings → Pages → Build and deployment**: Source — **Deploy from a branch**, ветка **main**, папка **/(root)** → **Save**.
4. Через 1–2 минуты сайт будет по адресу `https://ТВОЙ-НИК.github.io/chess-trainer/`.

## 3. Аккаунты
1. Открой сайт → **Create account** → имя и пароль (от 6 символов). Друг делает так же.
2. Когда оба зарегистрировались: Supabase → **Authentication → Sign In / Providers** → выключи **Allow new users to sign up**. Теперь чужие не смогут создать аккаунт.

## 4. Перенос прогресса из Claude
1. В версии в Claude: **Theme → Export** — скачается `chess-trainer-backup.json`.
2. На новом сайте: войди → **Theme → Import** → выбери этот файл.

⚠️ Не загружай в репозиторий PGN-файлы Woodpecker и файл бэкапа: в них текст книги. Импортируй их только через сайт — тогда они хранятся в твоём личном аккаунте Supabase.

## Свой домен (по желанию)
В GitHub Student Pack есть бесплатные домены на год (например, `.me` от Namecheap). Подключается в **Settings → Pages → Custom domain**.

## Замечания
- Голос тренера на своём сайте — встроенный голос браузера (лучше всего звучит в Chrome и Edge).
- Бесплатный проект Supabase ставится на паузу, если неделю никто не заходил. Если такое случится, зайди в панель Supabase и нажми **Restore**.

## Engine

`engine/` contains [Stockfish.js](https://github.com/nmrugg/stockfish.js) 19 (lite, single-threaded), GPLv3 — see `engine/COPYING.txt`. Used only in analysis mode after a puzzle is finished.

## Партии и студии

- **Add → Type: Game / study** — импорт любой PGN-партии или студии Lichess (Study → Share → PGN): варианты, комментарии, стрелки `[%cal]`, клетки `[%csl]` и знаки `!`, `?`, `±` показываются как на Lichess. Хранится в твоём аккаунте.
- Папка `games/` — разборы партий от Claude (`index.json` + PGN). Репозиторий публичный, так что эти файлы видны всем.
