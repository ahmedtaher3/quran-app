# Design — Landing page (store/site/index.html)

Direction: **Kufic emerald**. Chosen by the owner on 2026-11-28 from three Kufic variants.

## Thesis
The word is the unit. Tap a word of the basmala, hear it from the same audio the app uses,
and read its meaning in your language. This page rejects the navy-and-gold "Islamic app" look.

## Tokens (`:root` in index.html)
- Field `#0A6A4E` (emerald), text `#FFFFFF`, muted `#C9F0DC`
- Accent / CTA `#F2C12E` (saffron) on ink `#06120D`
- Panels and band 1 `#06120D`; band 2 `#C9F0DC` with ink `#06120D`
- Motif: a square-Kufic SVG mask at `rgba(0,0,0,.075)`, 168px tile, used only on the hero and end sections

## Type
- Cairo 400/600/800 for display and body
- Amiri Quran for every Quranic word or ayah, always RTL
- Latin headlines are smaller (`clamp(40px,8vw,80px)`) with tight tracking

## Shapes
- Square word tiles
- Flat solid buttons, no radius
- Phone shots in black bezels; this is the only shadow on the page

## Structure
1. Bar: icon, name, language menu (globe button), and a "Get" link that is hidden under 560px
2. Hero: headline, the 4 word tiles, a meaning panel, and store buttons; the word-meaning shot sits beside them (below on mobile)
3. Three bands: recitation, hifz and khatma, prayer
4. End: CTA with the promise line
5. Footer: privacy link

## Languages
ar, en, id and ms, from the `T` dict. The page picks `?lang=` first, then the browser language, then Arabic. Switching languages updates the URL without a reload.

## Rules
- No analytics or pixels
- No invented ratings or download counts
