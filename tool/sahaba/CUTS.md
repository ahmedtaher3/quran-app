# Cuts: what the app's «النص الأصلي» must not show

A card's button shows the cited paragraphs of the book **in full**, so a
paragraph cited for one report also shows whatever stands next to it. Go
through every paragraph cited by your stages (cards, hadith, facts, people)
and mark for cutting each passage that is

- fitna or disputes between companions (the siege, al-Jamal, Siffin, الفئة
  الباغية, al-Saqifa's dispute, Ali/Muawiya, Ibn al-Zubayr/al-Hajjaj, the plot of
  Ibn Muljam and his punishment, quarrels, reviling),
- something that lowers a companion or a mother of the believers,
  or intimate / bodily detail,
- a report the author himself calls منكر، موضوع، باطل، واه (with its verdict).

Not cuts: a mere name in a chain (أبو معاوية، مروان بن معاوية), a date «زمن
معاوية», ordinary weak-chain talk, or the words the card itself rests on.
Never cut text a card, hadith or fact depends on; never cut so that what is
left changes meaning or a report joins another's chain. Cut whole reports
(chain included). If a paragraph is needed for nothing else, drop its ref
instead (check.py must still pass).

Write `cuts/<your first stage>.json`:

    {"ammar-0#8": [["first words of the passage", "last words of the passage"], ...]}

Both phrases must be copied exactly from the paragraph in `raw/`, each occurs
once in it, and are included in the cut. The app shows «[…]» there. The raw
files stay untouched. Test with `python3 cuts.py` (prints every cut in full).
