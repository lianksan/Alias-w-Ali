# Word additions report

New words appended to the end of each level in `AliasApp/Resources/Words/words_free_*.json`. Every added word was checked programmatically against all levels of the original file (case-insensitive, trimmed, `ё`=`е` for ru/be), with no duplicates among the additions. Plural/variant forms of words already in a list (e.g. `sneaker` vs `sneakers`, `пельмени` vs `пельмень`, `матрас` vs `матрац`) were excluded by hand.

The first pass was capped at 100 words per language × level. A second pass lifted the cap for ru/uk/be/pl, where many basic words were still missing. English was not extended further: its lists already cover most common words.

## Counts

| Language | Easy | Medium | Hard | Total |
|---|---:|---:|---:|---:|
| English (en) | 95 | 71 | 70 | **236** |
| Russian (ru) | 163 | 153 | 159 | **475** |
| Ukrainian (uk) | 156 | 143 | 157 | **456** |
| Belarusian (be) | 155 | 140 | 156 | **451** |
| Polish (pl) | 176 | 121 | 148 | **445** |
| **Total** | **745** | **628** | **690** | **2063** |

## Random examples (5 per language × level)

### English (en)
- **Easy:** almond, mango, pinecone, celery, swan
- **Medium:** surfing, moose, treadmill, tracksuit, webcam
- **Hard:** upcycling, deflation, afterlife, blockchain, startup

### Russian (ru)
- **Easy:** дуб, блоха, брокколи, угорь, поросёнок
- **Medium:** мессенджер, сауна, смелость, джойстик, слесарь
- **Hard:** дефляция, догма, стартап, биометрия, реализм

### Ukrainian (uk)
- **Easy:** мафін, фотоапарат, дзиґа, дзвіночок, фломастер
- **Medium:** орендар, стипендія, броненосець, вареники, хакер
- **Hard:** догма, ентропія, андеграунд, критерій, антиутопія

### Belarusian (be)
- **Easy:** глобус, пельмені, самалёт, цвыркун, дуб
- **Medium:** акаўнт, лагін, пакаёўка, дайвінг, цунамі
- **Hard:** кварк, нейрасетка, саліпсізм, экзістэнцыялізм, алібі

### Polish (pl)
- **Easy:** papryka, nerkowiec, skrzypce, szynszyla, pizza
- **Medium:** wyprzedaż, playlista, hot-dog, duchota, pieszy
- **Hard:** obligacja, referendum, empatia, hipokryzja, idealizm
