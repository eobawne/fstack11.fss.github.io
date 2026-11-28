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
│   ├── report.md           # сравнительная таблица и методика замеров
│   └── screenshots/        # сюда складываются скриншоты PageSpeed
├── scripts/
│   └── set-site-url.ps1    # подстановка реального адреса GitHub Pages
├── .nojekyll               # отключает обработку Jekyll на GitHub Pages
└── README.md
```

Исходная страница: `https://github.com/eobawne/fstack11.fss.github.io.git/`  
AMP-страница: `https://github.com/eobawne/fstack11.fss.github.io.git/amp/`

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

Скрипт заменит `https://github.com/eobawne/fstack11.fss.github.io.git/` в `index.html`, `amp/index.html`, `README.md` и `pagespeed/report.md`. После этого закоммитьте изменения.

> Если репозиторий называется `<username>.github.io`, адрес будет `https://<username>.github.io/` — скрипт это тоже поддерживает.

## Проверка после деплоя

```powershell
curl.exe -I "https://github.com/eobawne/fstack11.fss.github.io.git/"
curl.exe -I "https://github.com/eobawne/fstack11.fss.github.io.git/amp/"
curl.exe -I "https://github.com/eobawne/fstack11.fss.github.io.git/less/main.less"
```

Важно:

- обе страницы должны открываться без 404;
- `less/main.less` должен отдаваться с кодом 200 — иначе исходная страница останется без стилей. В этом случае раскомментируйте в `index.html` строку `<link rel="stylesheet" href="css/main.css">` и закомментируйте подключение LESS, а в отчёте укажите это изменение;
- AMP-страницу можно проверить на [validator.ampproject.org](https://validator.ampproject.org/) — вставьте URL `https://github.com/eobawne/fstack11.fss.github.io.git/amp/` или исходный код страницы.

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
>   --data-urlencode "url=https://github.com/eobawne/fstack11.fss.github.io.git/" `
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
| TTI | Time to Interactive — время до интерактивности |

Готовая таблица и выводы — в [`pagespeed/report.md`](pagespeed/report.md).

## Ограничения

- Оригинал компилирует LESS в браузере через `less.js` с CDN. Это сознательно оставлено как есть: именно так шаблон был сдан, и это одна из причин низких показателей исходной версии.
- AMP-версия использует те же PNG-файлы. Дополнительное сжатие/WebP не применялось, чтобы не смешивать эффект AMP с оптимизацией изображений.
- `13.png` (≈5 МБ) в разметке не используется и на производительность страниц не влияет; при желании его можно исключить из репозитория.
