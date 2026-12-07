# Две дороги рядом

**Сравнительное исследование: строение Вселенной, человек, болезни тела и закон воздаяния — в трёх книгах Учения Виссариона и в мировых религиях и философии.**

Три книги Учения — «Книга Основ», «Последняя Надежда», «Время Поворота» — поставлены рядом с православием, католицизмом, исламом, буддизмом и работами известных философов. Без спора и без оценки: только первоисточники, точные цитаты и прямые ссылки на конкретные главы и стихи.

**194 прямые ссылки** в каждом языковом варианте ведут на конкретные места первоисточников. **6 блоков выводов ИИ** — по одному после каждой тематической главы.

---

## Что внутри

| Файл | Что это |
|---|---|
| [`docs/two-roads-side-by-side-ru.md`](docs/two-roads-side-by-side-ru.md) | Основной русский текст — читается прямо на GitHub |
| [`docs/two-roads-side-by-side-ru.docx`](docs/two-roads-side-by-side-ru.docx) | Word-версия с кликабельными ссылками |
| [`docs/two-roads-side-by-side-ru.html`](docs/two-roads-side-by-side-ru.html) | Автономный HTML — открывается в браузере |
| [`docs/two-roads-side-by-side-en.md`](docs/two-roads-side-by-side-en.md) | English translation — 194 links, 6 AI conclusion blocks |
| [`docs/two-roads-side-by-side-en.html`](docs/two-roads-side-by-side-en.html) | English standalone HTML |

### Промты

| Файл | Язык вывода |
|---|---|
| [`prompts/two-roads-prompt-ru.md`](prompts/two-roads-prompt-ru.md) | Русский |
| [`prompts/two-roads-prompt-en.md`](prompts/two-roads-prompt-en.md) | English (British spelling) |

Промты воспроизводят тот же формат: шесть тематических глав, диалог «Собеседник — Исследователь», блок выводов ИИ после каждой главы и контракт ссылок.

---

## Контракт ссылок

Текст писался под проверяемый контракт, а не «под красивый вид»:

- **194 ссылки** в русском файле и **194** в английском — ровно столько, сколько заявлено;
- **0 «голых» URL** — каждая ссылка оформлена как точное название источника в квадратных скобках, за которым сразу идёт адрес в круглых;
- **0 мета-заметок** о Markdown, Word или конвертации — в тексте нет служебных фраз вроде «если нужно, могу переписать»;
- ссылки ведут на **конкретные главы и стихи**, а не на главные страницы сайтов.

### Проверка

Нужен PowerShell 5.1+ (Windows) или PowerShell 7.

```powershell
powershell -ExecutionPolicy Bypass -File "tools\Verify_Links.ps1" -Path "docs\two-roads-side-by-side-ru.md" -ExpectLinks 194
powershell -ExecutionPolicy Bypass -File "tools\Verify_Links.ps1" -Path "docs\two-roads-side-by-side-en.md" -ExpectLinks 194
```

Ожидаемый результат — `RESULT : OK`.

Скрипт проверяет: число ссылок, отсутствие голых URL, отсутствие мета-заметок и то, что последняя строка файла не обрывается.

---

## Как читать

- **На GitHub** — откройте `.md`: ссылки кликабельны.
- **В браузере** — скачайте `.html` и откройте двойным щелчком.
- **В Word** — скачайте `.docx`.
- **HTML-предпросмотр без скачивания** — вставьте адрес файла на GitHub в [htmlpreview.github.io](https://htmlpreview.github.io/).

---

## Лицензия

- **Основной текст** — [Polus Mira License 1.0 (PML-1.0)](LICENSE), полный текст на русском.
- **Английский перевод лицензии** — [LICENSE.en.md](LICENSE.en.md).
- **Код** — [MIT](LICENSE-MIT.txt).

PML-1.0 разрешает читать, копировать и распространять текст с сохранением ссылки на источник; коммерческое использование и переработка регулируются отдельно. Это не MIT и не GPL.

---

## English summary

A calm, source-first comparison of the three books of Vissarion's Teaching with Orthodoxy, Catholicism, Islam, Buddhism and major philosophers. Every claim is tied to a specific chapter and verse through **194 direct links** (194 in the Russian file and 194 in the English one). Each of the six thematic chapters ends with an **AI conclusion block**. The repository also contains the reusable prompt in Russian and English, plus a link-contract verifier.

Start with [`docs/two-roads-side-by-side-en.md`](docs/two-roads-side-by-side-en.md). The English text follows British spelling and capitalises Higher Concepts.
