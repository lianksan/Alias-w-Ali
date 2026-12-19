# Word list dedupe report

Files: `AliasApp/Resources/Words/words_free_{en,ru,uk,be,pl}.json`. Only duplicate word lines were removed; kept words are unchanged except that 5 kept Polish words lost a trailing space.

**Rule:** words are compared after trimming, collapsing inner whitespace and case-folding, and in ru/be "ё" counts as "е". Duplicates are checked within a level and across levels. The first occurrence in the easiest level is kept.

## Summary

| Lang | Level | Before | After | Removed |
|---|---|---:|---:|---:|
| en | Easy | 2108 | 2107 | 1 |
| en | Medium | 4695 | 4695 | 0 |
| en | Hard | 3981 | 3981 | 0 |
| **en** | **total** | **10784** | **10783** | **1** |
| ru | Легко | 2050 | 2049 | 1 |
| ru | Нормально | 3105 | 3104 | 1 |
| ru | Сложно | 2408 | 2407 | 1 |
| **ru** | **total** | **7563** | **7560** | **3** |
| uk | Легко | 2046 | 2012 | 34 |
| uk | Нормально | 3101 | 2938 | 163 |
| uk | Важко | 2403 | 2221 | 182 |
| **uk** | **total** | **7550** | **7171** | **379** |
| be | Лёгка | 2037 | 2006 | 31 |
| be | Нармальна | 3103 | 2942 | 161 |
| be | Складана | 2399 | 2238 | 161 |
| **be** | **total** | **7539** | **7186** | **353** |
| pl | Łatwy | 2036 | 1803 | 233 |
| pl | Normalny | 3102 | 2293 | 809 |
| pl | Trudny | 2398 | 1647 | 751 |
| **pl** | **total** | **7536** | **5743** | **1793** |

All languages: 40972 → 38443 (2529 removed).

## Why the counts differ from the earlier estimates

The earlier figures (pl ~1239, uk ~329, be ~317, ru 2) counted **distinct words that repeat**. This report counts **removed occurrences**, and a word that appears 3 times counts as 2 removals. On top of that:

- Trailing-space variants such as `"stos "` and `"stos"` were already counted as duplicates in the pl estimate.
- ru and be have +1 each from the ё=е rule (see below).

## Decisions and flags

- **English "title":** this was not junk. "title" is a real noun and appeared twice in Easy. One copy sat out of alphabetical order between "difference" and "dimension", which looks like a copy/paste slip. The other is in its correct alphabetical place. I applied the normal rule and kept the first copy, so the word stays and the out-of-order copy is the one kept. The game sees the same word set either way.

- **⚠ ё=е false positives:** the rule removed two words that are actually different words:
  - ru `нёбо` ("palate", Нормально) was treated as `небо` ("sky", Легко).
  - be `лёс` ("fate", Складана) was treated as `лес` ("forest", Лёгка).
  **Both were restored** in a follow-up commit (they were the only ё-based merges), so the final ru Нормально and be Складана counts are one higher than in the table.

- Polish had mixed-case pairs such as `Dziecko`/`dziecko` and `PRAWDA`/`Prawda`. The first copy was kept with its original casing, so some kept Polish words are still capitalised or all-caps, as in the source.

- JSON formatting is unchanged (2-space indent, raw UTF-8, trailing newline). The diff has 6 `+` lines: 5 Polish trimmed words and one `"pojemność"` that lost its trailing comma after the last word of its level was removed.

## Examples of removed duplicates (5 per language)

### English (en): only 1 removed

| Removed | From level | Kept copy | Kept in level |
|---|---|---|---|
| `title` | Easy | `title` | Easy |

### Russian (ru): only 3 removed

| Removed | From level | Kept copy | Kept in level |
|---|---|---|---|
| `нёбо` | Нормально | `небо` | Легко |
| `гонец` | Сложно | `гонец` | Нормально |
| `темнота` | Легко | `темнота` | Легко |

### Ukrainian (uk)

| Removed | From level | Kept copy | Kept in level |
|---|---|---|---|
| `байка` | Нормально | `байка` | Легко |
| `черевик` | Нормально | `черевик` | Легко |
| `бал` | Легко | `бал` | Легко |
| `гілка` | Легко | `гілка` | Легко |
| `схід` | Легко | `схід` | Легко |

### Belarusian (be)

| Removed | From level | Kept copy | Kept in level |
|---|---|---|---|
| `лёс` | Складана | `лес` | Лёгка |
| `байка` | Нармальна | `байка` | Лёгка |
| `чаравік` | Нармальна | `чаравік` | Лёгка |
| `брама` | Лёгка | `брама` | Лёгка |
| `дэман` | Лёгка | `дэман` | Лёгка |

### Polish (pl)

| Removed | From level | Kept copy | Kept in level |
|---|---|---|---|
| `Klasa` | Łatwy | `klasa` | Łatwy |
| `ludzie` | Łatwy | `Ludzie` | Łatwy |
| `przygoda` | Normalny | `przygoda` | Łatwy |
| `akordeon` | Normalny | `akordeon` | Łatwy |
| `walka` | Łatwy | `walka` | Łatwy |
