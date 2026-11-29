# Сравнение PageSpeed Insights: исходная страница vs AMP

## Методика

- Инструмент: [PageSpeed Insights](https://pagespeed.web.dev/), лабораторные данные (Lighthouse).
- Дата замеров: **28.11.2026**, 22:47 (GMT+3).
- Версии: Lighthouse **13.6.0**, HeadlessChrome **157**.
- Исходная страница: `https://eobawne.github.io/fstack11.fss.github.io/`
- AMP-страница: `https://eobawne.github.io/fstack11.fss.github.io/amp/`
- Стратегии: **Mobile** и **Desktop**.
- Выполнено по **одному прогону** на каждую пару «страница × стратегия». Для устойчивых выводов желательно 2–3 прогона и медиана: PageSpeed заметно шумит на мобильной эмуляции.
- Скриншоты: `pagespeed/screenshots/`.
- AMP-валидация: официальный `validator_wasm.js` — **PASS, 0 ошибок** (см. `pagespeed/amp-validation.txt`).
- **Lighthouse встроен в DevTools Chromium, но в данной работе не использовался** — все замеры выполнены через pagespeed.web.dev.
- **TTI не фиксируется:** метрика удалена из Lighthouse начиная с версии 10.

## Сводная оценка по категориям

| Категория | Оригинал mobile | AMP mobile | Оригинал desktop | AMP desktop |
|---|---:|---:|---:|---:|
| Performance | 92 | 97 | 100 | 100 |
| Accessibility | 100 | 100 | 100 | 100 |
| Best Practices | 100 | 100 | 100 | 100 |
| SEO | 91 | 100 | 91 | 100 |
| Agentic Browsing | 2/2 | 2/2 | 2/2 | 2/2 |

## Mobile

| Метрика | Оригинал | AMP | Δ | Δ, % |
|---|---:|---:|---:|---:|
| **Performance score** | 92 | 97 | +5 | +5.4% |
| FCP (First Contentful Paint) | 1.8 s | 0.8 s | −1.0 s | −55.6% |
| LCP (Largest Contentful Paint) | 2.9 s | 2.6 s | −0.3 s | −10.3% |
| TBT (Total Blocking Time) | 0 ms | 0 ms | 0 | — |
| CLS (Cumulative Layout Shift) | 0 | 0 | 0 | — |
| Speed Index | 4.2 s | 0.8 s | −3.4 s | −81.0% |

## Desktop

| Метрика | Оригинал | AMP | Δ | Δ, % |
|---|---:|---:|---:|---:|
| **Performance score** | 100 | 100 | 0 | 0% |
| FCP (First Contentful Paint) | 0.5 s | 0.2 s | −0.3 s | −60.0% |
| LCP (Largest Contentful Paint) | 0.6 s | 0.7 s | +0.1 s | +16.7% |
| TBT (Total Blocking Time) | 0 ms | 0 ms | 0 | — |
| CLS (Cumulative Layout Shift) | 0 | 0 | 0 | — |
| Speed Index | 0.5 s | 0.4 s | −0.1 s | −20.0% |

## Диагностика и возможности

Что учитывалось при переносе и как это отражено в разметке:

| Замечание PageSpeed | Оригинал | AMP |
|---|---|---|
| Размеры изображений (`width`/`height`) | заданы не везде | у всех `<amp-img>` + `layout` |
| Ресурсы, блокирующие рендер | `less.js` с CDN | нет, только `v0.js` (async) |
| Время выполнения JavaScript | компиляция LESS в браузере | нет кастомного JS |
| Lazy-loading изображений ниже первого экрана | нет | автоматически у `<amp-img>` |
| Приоритет LCP-изображения | нет | `data-hero` на центральном экране |
| `meta description` (SEO) | отсутствует | присутствует |
| Современные форматы изображений (WebP/AVIF) | PNG | PNG — те же файлы, сознательное условие сравнения |

## Выводы

- На **mobile** AMP повышает Performance с **92 до 97**: FCP сокращается с 1.8 до 0.8 s (−55.6%), Speed Index — с 4.2 до 0.8 s (−81.0%), LCP — с 2.9 до 2.6 s (−10.3%).
- На **desktop** обе версии получают **100**: AMP быстрее по FCP (0.5 → 0.2 s) и Speed Index (0.5 → 0.4 s), а LCP отличается на +0.1 s в пользу оригинала — это в пределах шума одного прогона.
- **TBT и CLS у обеих версий нулевые**, поэтому основной выигрыш AMP — не в «тяжёлом» JS, а в устранении блокирующего рендер `less.js`, статическом CSS и корректной разметке изображений (быстрее приходит первая и полная отрисовка).
- **SEO 91 → 100**: вероятная причина — отсутствие `meta description` в оригинале; в AMP-версии он добавлен.
- **Accessibility и Best Practices** — 100 у обеих версий, AMP ничего не ухудшил.
- **Agentic Browsing** — 2/2 везде: агентские сценарии проходят в обеих версиях.
- **TTI не приводится**: метрика удалена из Lighthouse 10+. **Lighthouse в DevTools Chromium** доступен, но в работе не использовался — все замеры сделаны через pagespeed.web.dev.
- Ограничение сравнения: изображения в обеих версиях одинаковые (PNG, без WebP и дополнительного сжатия), поэтому замечания к формату и весу картинок остаются в обеих версиях — это осознанное условие честного сравнения эффекта AMP.

## Скриншоты

| Страница | Mobile | Desktop |
|---|---|---|
| Оригинал | `screenshots/original-mobile.png` | `screenshots/original-desktop.png` |
| AMP | `screenshots/amp-mobile.png` | `screenshots/amp-desktop.png` |
