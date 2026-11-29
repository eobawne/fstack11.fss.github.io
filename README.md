# Coeluso — AMP-версия лендинга

AMP-версия одностраничного шаблона **Coeluso** и сравнение показателей с исходной вёрсткой через [PageSpeed Insights](https://pagespeed.web.dev/).

## Структура проекта

```
.
├── index.html              # исходная вёрстка (добавлена только ссылка rel="amphtml")
├── amp/
│   └── index.html          # AMP-версия
├── assets/                 # изображения (общие для обеих версий)
├── css/main.css            # скомпилированный CSS исходной версии
├── less/main.less          # исходные стили (LESS)
├── pagespeed/
│   ├── report.md           # сравнительная таблица, методика и выводы
│   ├── amp-validation.txt  # результат проверки AMP-валидатором
│   └── screenshots/        # скриншоты отчётов PageSpeed
├── scripts/
│   └── set-site-url.ps1    # подстановка реального адреса GitHub Pages
├── .nojekyll               # отключает обработку Jekyll на GitHub Pages
└── README.md
```

Исходная страница: `https://eobawne.github.io/fstack11.fss.github.io/`  
AMP-страница: `https://eobawne.github.io/fstack11.fss.github.io/amp/`

## Что изменено в AMP-версии

- Подключён обязательный AMP-рантайм `v0.js` и компонент `amp-sidebar`.
- Все `<img>` заменены на `<amp-img>` с явными `width`/`height` и `layout`:
  - экраны, наушники, изометрия — `responsive`;
  - иконки — `fixed` + `object-fit="contain"`;
  - фон секции отзывов — `fill` + `object-fit="cover"`;
  - центральный экран героя помечен `data-hero` для приоритетной загрузки LCP.
- CSS перенесён в один `<style amp-custom>` (без `!important`, `@import` и внешних таблиц стилей).
- Нерабочий гамбургер заменён на рабочий `<amp-sidebar>`.
- Нет сторонних скриптов, кастомного JS и блокирующих рендер ресурсов.
- Изображения те же, что и в оригинале, — сравнение показывает эффект именно AMP-ограничений и правильной разметки, без дополнительного сжатия картинок.
- Страница проверена официальным AMP-валидатором (`validator_wasm.js` с `cdn.ampproject.org`): **PASS, 0 ошибок**.

В исходном `index.html` добавлена только одна строка — `<link rel="amphtml" ...>`; визуальная часть и подключение LESS не менялись.

## Публикация на GitHub Pages

1. Создайте репозиторий на GitHub и загрузите туда содержимое этой папки (корень репозитория — корень сайта).
2. В репозитории: **Settings → Pages → Build and deployment**:
   - Source: **Deploy from a branch**;
   - Branch: **main**, folder: **/ (root)**;
   - Save.
3. Дождитесь сообщения «Your site is live at …».
4. Подставьте реальный адрес вместо `USERNAME`/`REPO`:

```powershell
# Пример: https://octocat.github.io/coeluso-amp/
.\scripts\set-site-url.ps1 -BaseUrl "https://octocat.github.io/coeluso-amp/"
```

Скрипт заменит плейсхолдер `https://USERNAME.github.io/REPO/` в `index.html`, `amp/index.html`, `README.md` и `pagespeed/report.md`. После этого закоммитьте изменения.

> В `-BaseUrl` передаётся адрес **GitHub Pages** (`https://<username>.github.io/<repo>/`), а не URL репозитория `https://github.com/<username>/<repo>.git`.
>
> В этом репозитории адрес уже подставлен (`https://eobawne.github.io/fstack11.fss.github.io/`), поэтому повторный запуск скрипта ничего не изменит — плейсхолдера в файлах больше нет.

> Если репозиторий называется `<username>.github.io`, адрес будет `https://<username>.github.io/` — скрипт это тоже поддерживает.

## Проверка после деплоя

```powershell
curl.exe -I "https://eobawne.github.io/fstack11.fss.github.io/"
curl.exe -I "https://eobawne.github.io/fstack11.fss.github.io/amp/"
curl.exe -I "https://eobawne.github.io/fstack11.fss.github.io/less/main.less"
```

Важно:

- обе страницы должны открываться без 404;
- `less/main.less` должен отдаваться с кодом 200 — иначе исходная страница останется без стилей. В этом случае раскомментируйте в `index.html` строку `<link rel="stylesheet" href="css/main.css">` и закомментируйте подключение LESS, а в отчёте укажите это изменение;
- AMP-страницу можно проверить на [validator.ampproject.org](https://validator.ampproject.org/) — вставьте URL `https://eobawne.github.io/fstack11.fss.github.io/amp/` или исходный код страницы.

## Замеры PageSpeed Insights

Замеры выполняются вручную на [pagespeed.web.dev](https://pagespeed.web.dev/):

1. Откройте страницу, вставьте URL исходной версии, нажмите **Analyze**.
2. Дождитесь отчёта, переключите **Mobile**, зафиксируйте оценку и метрики, сделайте скриншот.
3. Переключите **Desktop**, повторите.
4. Повторите п. 1–3 для AMP-версии.
5. Сложите скриншоты в `pagespeed/screenshots/` с именами:
   - `original-mobile.png`, `original-desktop.png`;
   - `amp-mobile.png`, `amp-desktop.png`.
6. Внесите цифры в `pagespeed/report.md`.

Рекомендуется делать по 2–3 прогона и брать медиану: PageSpeed заметно шумит на мобильной эмуляции.

> Прямой вызов `pagespeedonline.googleapis.com/pagespeedonline/v5/runPagespeed` **без ключа сейчас возвращает HTTP 429** — анонимная квота исчерпана. Если позже появится ключ Google Cloud (PageSpeed Insights API), добавьте `&key=ВАШ_КЛЮЧ` в запрос. Проверенный вид команды (обратите внимание на `curl.exe`, а не алиас `curl` в PowerShell):
>
> ```powershell
> curl.exe -G "https://pagespeedonline.googleapis.com/pagespeedonline/v5/runPagespeed" `
>   --data-urlencode "url=https://eobawne.github.io/fstack11.fss.github.io/" `
>   --data-urlencode "strategy=mobile" `
>   --data-urlencode "key=$env:PSI_API_KEY" `
>   -o pagespeed/original-mobile.json
> ```

### Что фиксируем

| Метрика | Что показывает |
|---|---|
| Performance score | итоговая оценка производительности (0–100) |
| FCP | First Contentful Paint — первая отрисовка контента |
| LCP | Largest Contentful Paint — отрисовка крупнейшего элемента |
| TBT | Total Blocking Time — блокировка главного потока |
| CLS | Cumulative Layout Shift — сдвиги макета |
| Speed Index | скорость заполнения экрана контентом |
| Agentic Browsing | новая категория PageSpeed Insights: агентские сценарии; `2/2` — пройдены оба |

> **TTI (Time to Interactive) не фиксируется:** метрика удалена из Lighthouse начиная с версии 10, поэтому в отчётах PageSpeed её больше нет.

> **Lighthouse доступен в DevTools Chromium** (вкладка Lighthouse), но в данной работе он **не использовался** — все замеры выполнены через pagespeed.web.dev, чтобы обе версии измерялись одинаковым инструментом и в одинаковых условиях.

## Результаты PageSpeed Insights

Замеры выполнены **28.11.2026** через [pagespeed.web.dev](https://pagespeed.web.dev/). Один прогон на каждую пару «страница × стратегия», Lighthouse **13.6.0**, HeadlessChrome **157**.

### Сводная оценка по категориям

| Категория | Оригинал mobile | AMP mobile | Оригинал desktop | AMP desktop |
|---|---:|---:|---:|---:|
| Performance | 92 | 97 | 100 | 100 |
| Accessibility | 100 | 100 | 100 | 100 |
| Best Practices | 100 | 100 | 100 | 100 |
| SEO | 91 | 100 | 91 | 100 |
| Agentic Browsing | 2/2 | 2/2 | 2/2 | 2/2 |

### Mobile

| Метрика | Оригинал | AMP | Δ | Δ, % |
|---|---:|---:|---:|---:|
| **Performance score** | 92 | 97 | +5 | +5.4% |
| FCP | 1.8 s | 0.8 s | −1.0 s | −55.6% |
| LCP | 2.9 s | 2.6 s | −0.3 s | −10.3% |
| TBT | 0 ms | 0 ms | 0 | — |
| CLS | 0 | 0 | 0 | — |
| Speed Index | 4.2 s | 0.8 s | −3.4 s | −81.0% |

### Desktop

| Метрика | Оригинал | AMP | Δ | Δ, % |
|---|---:|---:|---:|---:|
| **Performance score** | 100 | 100 | 0 | 0% |
| FCP | 0.5 s | 0.2 s | −0.3 s | −60.0% |
| LCP | 0.6 s | 0.7 s | +0.1 s | +16.7% |
| TBT | 0 ms | 0 ms | 0 | — |
| CLS | 0 | 0 | 0 | — |
| Speed Index | 0.5 s | 0.4 s | −0.1 s | −20.0% |

У AMP на desktop LCP на 0.1 s больше (0.7 s против 0.6 s) — это ухудшение в пределах шума одного прогона; итоговый Performance score у обеих версий 100.

Полная методика, скриншоты и выводы — в [`pagespeed/report.md`](pagespeed/report.md).

## Ограничения

- Оригинал компилирует LESS в браузере через `less.js` с CDN. Это сознательно оставлено как есть: именно так шаблон был сдан, и это одна из причин низких показателей исходной версии.
- AMP-версия использует те же PNG-файлы. Дополнительное сжатие/WebP не применялось, чтобы не смешивать эффект AMP с оптимизацией изображений.
- `13.png` (≈5 МБ) в разметке не используется и на производительность страниц не влияет; при желании его можно исключить из репозитория.
