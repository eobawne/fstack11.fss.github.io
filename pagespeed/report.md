# Сравнение PageSpeed Insights: исходная страница vs AMP

## Методика

- Инструмент: [PageSpeed Insights](https://pagespeed.web.dev/), лабораторные данные (Lighthouse).
- Дата замеров: `__.__.____`
- Исходная страница: `https://github.com/eobawne/fstack11.fss.github.io.git/`
- AMP-страница: `https://github.com/eobawne/fstack11.fss.github.io.git/amp/`
- Стратегии: **Mobile** и **Desktop**.
- Для снижения шума рекомендуется 2–3 прогона и медианное значение. В таблицу вносится медиана.
- Скриншоты: `pagespeed/screenshots/`.
- AMP-валидация: официальный `validator_wasm.js` — **PASS, 0 ошибок** (локальная проверка перед публикацией).

## Mobile

| Метрика | Оригинал | AMP | Δ |
|---|---:|---:|---:|
| **Performance score** | — | — | — |
| FCP (First Contentful Paint) | — | — | — |
| LCP (Largest Contentful Paint) | — | — | — |
| TBT (Total Blocking Time) | — | — | — |
| CLS (Cumulative Layout Shift) | — | — | — |
| Speed Index | — | — | — |
| TTI (Time to Interactive) | — | — | — |

## Desktop

| Метрика | Оригинал | AMP | Δ |
|---|---:|---:|---:|
| **Performance score** | — | — | — |
| FCP (First Contentful Paint) | — | — | — |
| LCP (Largest Contentful Paint) | — | — | — |
| TBT (Total Blocking Time) | — | — | — |
| CLS (Cumulative Layout Shift) | — | — | — |
| Speed Index | — | — | — |
| TTI (Time to Interactive) | — | — | — |

## Диагностика и возможности (по отчёту PageSpeed)

### Оригинал

- [ ] Указывать размеры изображений (`width`/`height`) — устраняет CLS.
- [ ] Убрать ресурсы, блокирующие рендер (`less.js` с CDN).
- [ ] Сократить время выполнения JavaScript (компиляция LESS в браузере).
- [ ] Использовать современные форматы изображений (PNG → WebP/AVIF).
- [ ] Включить lazy-loading для изображений ниже первого экрана.
- [ ] Другие замечания: …

### AMP

- [ ] Проверить, остались ли замечания по изображениям.
- [ ] Проверить LCP-элемент и `data-hero`.
- [ ] Другие замечания: …

## Выводы

Заполняется после получения цифр. Ориентировочные тезисы для анализа:

1. Исходная версия подключает `less.js` и компилирует LESS прямо в браузере — это блокирует рендер и увеличивает TBT/TTI.
2. AMP-версия отдаёт статический CSS в `<style amp-custom>`, не содержит сторонних скриптов и блокирующих ресурсов.
3. В AMP-версии у всех изображений заданы размеры и корректные `layout`, поэтому CLS близок к нулю, а `amp-img` автоматически лениво загружает изображения ниже первого экрана.
4. Ограничение: изображения в обеих версиях одинаковые (PNG), поэтому замечания к формату и весу картинок могут остаться в обеих версиях — это осознанное условие честного сравнения.

## Скриншоты

| Страница | Mobile | Desktop |
|---|---|---|
| Оригинал | `screenshots/original-mobile.png` | `screenshots/original-desktop.png` |
| AMP | `screenshots/amp-mobile.png` | `screenshots/amp-desktop.png` |
