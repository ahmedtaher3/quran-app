# Brief: the Companions' stories («سير الصحابة»)

You write the content of the app's «سير الصحابة» section, one JSON file per
companion. There is no scholar reviewing this, so the method is the only
safeguard: follow it exactly. Everything is in simple Arabic فصحى, read by
ordinary Muslims.

Folder: `/Volumes/Projects/path-to-quran/tool/sahaba/`.

## Your source

- `raw/<stage>-<n>.json` = one page: `{title, book, url, paras: {"0": "...", ...}}`.
  Read **all** paragraphs of all files for your stages. Sources: al-Dhahabi's
  «سير أعلام النبلاء»; for the four caliphs Ibn al-Athir's «أسد الغابة» and Ibn
  Kathir's «البداية والنهاية» (prefer Ibn Kathir where both tell it).
- Use only what these paragraphs say. Nothing from memory, no other book: not
  even a famous story, and not even the fact that a hadith is in al-Bukhari,
  if the page doesn't say so.

## Grades: the author's own verdict, not yours

| grade | when |
|---|---|
| `thabit` | a Quran verse, or a report the author says is متفق عليه / in البخاري or مسلم / صحيح / حسن / إسناده جيد. The words must be in the paragraphs you cite (the checker looks) |
| `sira` | a report he relates with no verdict and without weakening it. The app labels it «رواية» |
| drop | whatever he calls ضعيف، منكر، غريب، موضوع، باطل، واهٍ، لا يصح، منقطع، مرسل (alone, for a virtue)، فيه نظر; reports resting on a narrator he weakens there |

Prophetic sayings with no verdict on the page may be told in a `sira` card with
`by` naming who relates it; never in `hadith`.

## Out of scope, always

- **Fitna between the Companions**: السقيفة and any disagreement over the
  caliphate, فدك and inheritance disputes, the revolt against Uthman, الجمل،
  صفين، التحكيم، الخوارج's wars, any quarrel, reproach, dismissal, or accusation
  between two companions, and any report naming a companion as the wrong side.
  Skip it silently: don't write "we leave this out", don't allude to it.
  - Talha, al-Zubayr, Ammar: end with «استُشهد/توفي سنة …» and nothing on the
    circumstances. No «الفئة الباغية».
  - Uthman: he was killed unjustly, a martyr (as the Prophet ﷺ foretold); no
    names, no siege politics. Ali: martyred by a Khariji on his way to Fajr is fine.
  - al-Hasan: the hadith that Allah would reconcile two groups through him, in
    one card without details. al-Husayn: his virtues, and that he died a martyr
    on عاشوراء سنة 61, nothing more.
  - Aisha: her innocence came down in the Quran; name no one who spoke.
  - Abu Dharr, Khalid, Abu Hurayra, Ibn Masud, Saad: nothing on their
    differences with a caliph or their removal from office.
- Jealousy stories among the Mothers of the Believers, intimate or
  embarrassing details, insults, and anything that lowers a companion.
- Karamat and dreams unless the author authenticates them.
- Descriptions of faces and bodies.
- What the Companion did before Islam: only as the way to the story of his Islam.

When in doubt, drop it. A shorter true story is the goal.

## Writing

- «رضي الله عنه/عنها/عنهما» after the companion's name (once a card), ﷺ after
  the Prophet's.
- An event is a chapter of the life (إسلامه، صبره، هجرته، مواقفه مع النبي ﷺ،
  علمه، وفاته…). 2–4 events; up to 5 for the caliphs, Aisha, Salman; 1 is fine
  for a very short page. In `ummahat`: one event per mother, in the order of
  its raw files. In `zayd` and `hasanayn`: cover both men.
- 3–6 cards an event, each one scene or point, 2–5 sentences, ≤ 700 characters,
  in your own words, not the source pasted.
- `hadith` text is copied **word for word** from the cited paragraphs (the
  checker compares) and only when the author authenticates it there. Never
  write a hadith number.
- `by`: who reports it, as the page says it («متفق عليه من حديث عائشة»، «رواه ابن
  إسحاق»، «قاله الذهبي»). Never empty.
- Reports disagree on a year, an age, a number? Say «قيل» and give the views.
- Quran verses inside a card go in ﴿ ﴾, exactly as on the page.

## Shape of `out/<stage>.json`

```json
{
  "id": "bilal",
  "title": "بلال بن رباح",
  "years": "short line under the title, ≤ 40 chars, e.g. «مؤذن رسول الله ﷺ»",
  "events": [
    {
      "id": "bilal_sabr",
      "title": "أحدٌ أحد",
      "kind": "event",
      "summary": "one or two sentences, ≤ 300 chars",
      "place": "optional, as the page names it",
      "cards": [
        {"title": "…", "text": "…", "grade": "sira", "by": "…",
         "refs": [{"ch": "bilal-0", "p": [2]}]}
      ],
      "verses": [{"sura": 9, "from": 40, "to": 40, "note": "≤ 60 chars"}],
      "hadith": [{"text": "word for word", "by": "متفق عليه عن …", "grade": "صحيح",
                  "refs": [{"ch": "bilal-0", "p": [3]}]}],
      "facts": [{"label": "وفاته", "value": "سنة عشرين", "grade": "sira",
                 "by": "الذهبي", "khilaf": "string naming the other views, or null", "refs": [{"ch": "bilal-0", "p": [1]}]}],
      "people": []
    }
  ],
  "people": {}
}
```

- Event ids start with `<stage>_`, snake_case, unique. `refs` everywhere:
  the raw file name without `.json`, and the paragraphs you really summarized.
- `verses` only for ayat the page itself connects to the companion.
- `verses`, `hadith`, `facts`, `people` are optional. `people` is for someone
  who matters in the event and has **no stage of their own** in `plan.py`
  (max 2 an event); each needs a bio in your `people` map:
  `{"role": "≤ 40 chars", "text": "≤ 400 chars", "grade": "...", "refs": [...]}`.

## Done means

`python3 check.py <stage>` exits 0 and prints `OK` for each of your stages.
Then reread each file once against the raw text as a hostile reader: is every
sentence there, does every grade hold, is anything from «Out of scope» left?
Fix what you find. Reply with only: events/cards per stage, the notable things
dropped and why (one line each), and anything you were unsure of. Write only
your own `out/` files.
