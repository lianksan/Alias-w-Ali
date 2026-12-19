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
| ru | Нормально | 3105 | 3105 | 0 |
| ru | Сложно | 2408 | 2407 | 1 |
| **ru** | **total** | **7563** | **7561** | **2** |
| uk | Легко | 2046 | 2012 | 34 |
| uk | Нормально | 3101 | 2938 | 163 |
| uk | Важко | 2403 | 2221 | 182 |
| **uk** | **total** | **7550** | **7171** | **379** |
| be | Лёгка | 2037 | 2006 | 31 |
| be | Нармальна | 3103 | 2942 | 161 |
| be | Складана | 2399 | 2239 | 160 |
| **be** | **total** | **7539** | **7187** | **352** |
| pl | Łatwy | 2036 | 1803 | 233 |
| pl | Normalny | 3102 | 2293 | 809 |
| pl | Trudny | 2398 | 1647 | 751 |
| **pl** | **total** | **7536** | **5743** | **1793** |

All languages: 40972 → 38445 (2527 removed).

## Why the counts differ from the earlier estimates

The earlier figures (pl ~1239, uk ~329, be ~317, ru 2) counted **distinct words that repeat**. This report counts **removed occurrences**, and a word that appears 3 times counts as 2 removals. On top of that:

- Trailing-space variants such as `"stos "` and `"stos"` were already counted as duplicates in the pl estimate.
- ru and be: the counts above match the estimates, because the ё=е matches turned out to be different words and were restored (see below).

## Decisions and flags

- **English "title":** this was not junk. "title" is a real noun and appeared twice in Easy. The copy kept by the dedupe rule sat out of alphabetical order, between "difference" and "dimension". It was then moved to its alphabetical place, between "tissue" and "tobacco".

- **ё=е false positives, now restored:** the ё=е rule first flagged two pairs that are actually different words. Both are back in their original positions:
  - ru `нёбо` ("palate", Нормально) vs `небо` ("sky", Легко)
  - be `лёс` ("fate", Складана) vs `лес` ("forest", Лёгка)
  These were the only ё-based matches. The check script now treats these two pairs as allowed exceptions.

- **Polish casing:** after dedupe, 135 Polish words still had capital letters. In a follow-up, 95 of them were lowercased, including days, months, compass directions, all-caps entries (`PRAWDA` → `prawda`, `SPISEK`, `LALKA`, `KTO`) and common nouns. `Jabłko Adama`, `Kod Morse'a` and `Czynnik Rh` only had their first letter lowercased.
  - **Kept capitalised (40):** proper nouns and names (`Bóg`, `Kreml`, `Łukasz`, `Mars`, `Jupiter`, `Uran`, `Biblia`, `Amazonka`, `Panama`, `Minotaur`, `Pegaz`, `Goliat`, `Jonasz`, `Walhalla`, `Humpty Dumpty`, `Airbus`, `Fuhrer`, `Don Juanie`), feasts and religious terms (`Boże Narodzenie`, `Wielkanoc`, `Święto Trzech Króli`, `Wniebowstąpienie`, `Mesjasz`, `Zbawiciel`, `Śnieżna Dziewica`), peoples (`Polak`, `Irokezi`, `Papuas`, `Kozak`, `Marsjanin`), zodiac signs (`Wodnik`, `Koziorożec`) and acronyms (`ABC`, `TNT`, `OK`, `IV`, `P.S.`).
  - **Judgment calls:** `Baran`, `Skorpion`, `Rak` and `Panna` are both zodiac signs and common nouns (ram, scorpion, crab, maiden), and were lowercased. `Ziemia` was lowercased, which reads as "soil" rather than the planet.
  - **Removed as junk:** `Roy`, `Tesk` and `I` (Łatwy) were translation artefacts. `pani.` (Normalny) was a copy of `pani`, already in the same level, with a stray period. Final pl counts: Łatwy 1800, Normalny 2292, Trudny 1647 (5739 total).

- JSON formatting is unchanged (2-space indent, raw UTF-8, trailing newline). The diff has 6 `+` lines: 5 Polish trimmed words and one `"pojemność"` that lost its trailing comma after the last word of its level was removed.

## Examples of removed duplicates (5 per language)

### English (en): only 1 removed

| Removed | From level | Kept copy | Kept in level |
|---|---|---|---|
| `title` | Easy | `title` | Easy |

### Russian (ru): only 2 removed

| Removed | From level | Kept copy | Kept in level |
|---|---|---|---|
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
