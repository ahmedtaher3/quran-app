# Review pass: the Companions' cards against their sources

You did not write these cards. Read `BRIEF.md` first (the rules), then for each
of your stages `python3 dump.py <stage>` prints every card beside the exact
paragraphs it cites. For **every** item check, as a hostile reader:

1. Every statement in it is in the cited paragraphs (who said it, to whom,
   numbers, order of events, who "he" is in the chain). Nothing added, no
   meaning turned round.
2. `thabit`: the author's verdict is about **this** report, not another one in
   the same paragraph, and no weakening (غريب، منكر، مرسل، منقطع، لين، واه)
   attaches to it; غريب beside an explicit صحيح / al-Bukhari is fine.
   `sira`: the author does not weaken it (look at the paragraphs just after,
   too: his verdict often follows the report).
3. Nothing from «Out of scope» in BRIEF.md, not even alluded to; nothing that
   lowers a companion.
4. `by` is right and not empty; ﷺ and «رضي الله عنه» are there; the Arabic is
   correct and reads well; the summary matches the cards; verses are the right
   ayat.

Fix problems directly in `out/<stage>.json`: correct the wording, downgrade
`thabit` to `sira`, or delete the item (an event needs at least 2 cards).
Prefer deleting to a doubtful fix. Leave good cards alone; no restyling. Run
`python3 check.py <stage>` after. Reply with only the list of changes (stage,
item, what was wrong), and how many items you checked. No git, no network, no
sub-agents, only your own stages' files.
