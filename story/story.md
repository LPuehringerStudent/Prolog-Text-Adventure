# The Land of the Morning Calm — Story Bible

> **A Prolog Text Adventure**  
> **Topic:** Korea under Japanese Colonial Rule (1910–1945)  
> **Tone:** Respectful, educational, historically grounded, emotionally resonant  
> **Target:** GNU Prolog (`gprolog`)

---

## Table of Contents

1. [Premise](#1-premise)
2. [Protagonist](#2-protagonist)
3. [Act Structure & Timeline](#3-act-structure--timeline)
4. [World Map](#4-world-map)
5. [Rooms & Descriptions](#5-rooms--descriptions)
6. [Items & Historical Significance](#6-items--historical-significance)
7. [NPCs & Dialogue Trees](#7-npcs--dialogue-trees)
8. [Enemies & Encounters](#8-enemies--encounters)
9. [Quest System](#9-quest-system)
10. [Puzzles & Challenges](#10-puzzles--challenges)
11. [Endings](#11-endings)
12. [Emojis by Context](#12-emojis-by-context)
13. [Implementation Notes for Prolog](#13-implementation-notes-for-prolog)

---

## 1. Premise

**Year: 1919.** You are **Kim Yun-seo**, a young Korean schoolteacher from a mountain village near **Pyongyang**. Your family has farmed this land for generations. When Japan formally annexed Korea in 1910, life changed slowly at first — new officials, new rules, new taxes. But by 1919, the colonial machine is fully operational:

- Korean language is banned in schools 🚫
- Shinto shrines are being built on sacred ground ⛩️
- Rice is being shipped to Japan while your neighbors starve 🍚
- Your brother was arrested for owning a Korean-language newspaper 📰

On **March 1, 1919**, a massive peaceful protest erupts across the peninsula — the **March 1st Movement** (Sam-il Undong). You must decide: will you **resist openly**, **work in secret**, **flee to Manchuria**, or **survive and document** what you see?

The game spans **three days** of intense decision-making during the crackdown, with flashbacks to key moments from 1876–1910.

---

## 2. Protagonist

| Attribute | Value |
|-----------|-------|
| **Name** | Kim Yun-seo (김윤서) |
| **Age** | 24 |
| **Occupation** | Village schoolteacher (now forced to teach in Japanese) |
| **Family** | Mother (ill), younger sister (age 16), brother (arrested) |
| **Starting HP** | 100 |
| **Starting Strength** | 8 (not a fighter — a thinker) |
| **Special Traits** | Can read Classical Chinese, speaks some Japanese, knows local mountain paths |
| **Inventory** | `hanbok`, `brothers_journal`, `mothers_amulet`, `chalk` |

### Stats (Dynamic Predicates)
```prolog
:- dynamic(player_reputation/1).      % 0-100 (villagers' trust)
:- dynamic(player_heat/1).            % 0-100 (colonial authorities' suspicion)
:- dynamic(player_hope/1).            % 0-100 (mental resilience)
:- dynamic(sister_safe/1).            % true / false
:- dynamic(mother_alive/1).           % true / false
:- dynamic(movement_documented/1).    % true / false
```

---

## 3. Act Structure & Timeline

### Act I — The Morning Calm (March 1, 1919)
**Theme:** Choice under oppression  
**Location:** Your village and surrounding area  
**Objective:** Decide your path; learn the March 1st Declaration has been read in Seoul.

**Key Events:**
- Wake up to news of the Seoul protests
- Visit the village market — rice shortage, Japanese merchants
- Your sister wants to join the protest in the nearby town
- Your mother asks you to hide your brother's journal
- Japanese police patrols are increasing

**Branching Choice:**
1. **The Path of the Pen** 📜 — Document events, write underground pamphlets
2. **The Path of the Fist** ✊ — Join the protest march directly
3. **The Path of the Shadow** 🌑 — Smuggle people and documents to Manchuria
4. **The Path of the Voice** 🎵 — Organize a local reading of the Declaration

### Act II — The Iron Hand (March 2, 1919)
**Theme:** Consequences and sacrifice  
**Location:** Town center, police station, mountain paths, Shinto shrine site  
**Objective:** Survive the crackdown; protect your family; advance your chosen path.

**Key Events:**
- Protests turn violent as police fire on crowds
- Your sister may be arrested or escape depending on choices
- The village headman (chinilpa / collaborator) informs on neighbors
- You discover a hidden cache of weapons from the Righteous Army
- A Japanese official offers a deal: inform and your brother goes free

### Act III — The Long Night (March 3, 1919)
**Theme:** Legacy and endurance  
**Location:** Mountain hideout, Manchurian border, prison, or foreign consulate  
**Objective:** Escape, liberate, or bear witness.

**Key Events:**
- The colonial authorities are conducting house-to-house searches
- Your mother may die without medicine (stolen by colonial administration)
- You can deliver the documentation to a foreign missionary
- You can join the **Korean Provisional Government** in Shanghai (via Manchuria)
- You can sacrifice yourself so your sister escapes

---

## 4. World Map

```
                         [MOUNTAIN_PASS] ── [MANCHURIAN_BORDER]
                              │                      │
                              │                   [END: Exile]
                              │
[FOREIGN_MISSION] ── [OUTSKIRTS] ── [VILLAGE_SCHOOL] ── [HOME]
      │                  │              │                │
   [END:                │         [VILLAGE_SQUARE] ── [MARKET]
   Witness]              │              │
                         │         [TOWN_CENTER] ── [POLICE_STATION]
                    [HIDDEN_CAVE]       │                │
                         │         [SHINTO_SHRINE]    [PRISON]
                         │              │                │
                         │         [GOVERNMENT_HALL]  [END: Prison]
                         │              │
                         └──────── [RICE_WAREHOUSE]
```

**Direction conventions:** `north`, `south`, `east`, `west`, `up`, `down`

---

## 5. Rooms & Descriptions

### HOME
> 🏠 **Your Family Home**  
> A traditional hanok with a courtyard garden. The ondol floor is warm, but the house feels hollow since your brother's arrest. Your mother's cough echoes from the inner room. On the wooden table lies a half-eaten bowl of barley — the rice was taken by tax collectors last week. Through the paper doors, you can hear the village stirring with unusual energy.

**Items:** `mothers_amulet`, `hidden_compartment`
**NPCs:** `mother`, `sister`
**Exits:** `east` to VILLAGE_SQUARE, `south` to VILLAGE_SCHOOL

### VILLAGE_SCHOOL
> 🏫 **The Village School**  
> Once a place where children learned the *Thousand Character Classic* and Korean poetry. Now Japanese grammar posters cover the walls. The blackboard still has yesterday's lesson: "Naisen ittai — Japan and Korea are one body." Your chalk sits on the desk. Outside, you hear students whispering about Seoul.

**Items:** `chalk`, `japanese_textbook`, `hidden_korean_book`
**NPCs:** `student_minho`
**Exits:** `north` to HOME, `east` to VILLAGE_SQUARE

### VILLAGE_SQUARE
> 🌳 **Village Square**  
> An ancient gingko tree dominates the center. Elders used to gather here to debate village affairs. Today, a crowd is forming. Someone is reading a crumpled leaflet — the **Korean Declaration of Independence**. A Japanese police officer watches from the corner, hand on his baton.

**Items:** `independence_leaflet`
**NPCs:** `village_elder`, `police_officer_patrol`, `revolutionary_yi`
**Exits:** `west` to HOME, `north` to MARKET, `east` to OUTSKIRTS, `south` to TOWN_CENTER

### MARKET
> 🍚 **The Market**  
> Stalls that once overflowed with rice, persimmons, and dried fish now stand half-empty. Japanese merchants sell imported goods at prices no Korean farmer can afford. A sign announces: *"Rice collection quota increased."* An old woman is selling her wedding ring for a bag of barley.

**Items:** `barley_bag`, `forged_pass`, `rice_ledger`
**NPCs:** `merchant_park`, `starving_farmer`, `japanese_merchant`
**Exits:** `south` to VILLAGE_SQUARE

### TOWN_CENTER
> 🏛️ **Town Center**  
> The heart of colonial administration. Japanese flags hang from every building. A military truck rumbles past. Groups of students are marching, chanting *"Manse!"* (Long live Korea!). Mounted police are forming a line. The air smells of tear gas and fear.

**Items:** `broken_sign`, `korean_flag`
**NPCs:** `protest_students`, `mounted_police`, `reporter_mary` (foreign journalist)
**Exits:** `north` to VILLAGE_SQUARE, `east` to POLICE_STATION, `south` to SHINTO_SHRINE, `west` to GOVERNMENT_HALL

### POLICE_STATION
> 🚔 **Police Station**  
> A concrete building that replaced the old magistrate's office. Through the barred windows, you hear screams. Your brother might be in one of these cells. A Japanese officer sits at a desk, writing names in a ledger. The walls are covered with wanted posters — some with faces you recognize.

**Items:** `prison_key`, `wanted_poster`, `police_ledger`
**NPCs:** `jailor_sato`, `collaborator_choi`
**Exits:** `west` to TOWN_CENTER, `south` to PRISON

### PRISON
> ⛓️ **The Holding Cells**  
> Dark, damp, and freezing. Prisoners are packed into cells meant for five. Your brother's face is visible in the third cell — bruised but alive. A guard patrols with a rifle. To free anyone here, you'll need a key, a distraction, or an incredible bluff.

**Items:** `shiv`, `brothers_journal` (if rescued)
**NPCs:** `brother_kim`, `prisoner_activist`, `guard_tanaka`
**Exits:** `north` to POLICE_STATION

### SHINTO_SHRINE
> ⛩️ **Shinto Shrine Construction Site**  
> On the hill where the village shrine to the mountain spirit once stood, workers are building a Japanese Shinto shrine. Korean laborers work under Japanese supervisors. A pile of sacred Korean talismans burns in a bonfire. The symbolism is not subtle.

**Items:** `burning_talisman`, `shinto_bell`, `workers_tools`
**NPCs:** `forced_laborer`, `shinto_priest`, `supervisor_watanabe`
**Exits:** `north` to TOWN_CENTER, `east` to RICE_WAREHOUSE

### RICE_WAREHOUSE
> 🌾 **Colonial Rice Warehouse**  
> Mountains of rice in burlap sacks, all marked for shipment to Osaka. Korean farmers starve while their harvest sits here under armed guard. The Oriental Development Company's logo is stamped on every crate. This is the economy of colonialism in physical form.

**Items:** `rice_sack`, `company_stamp`, `shipping_manifest`
**NPCs:** `warehouse_guard`, `company_clerk`
**Exits:** `west` to SHINTO_SHRINE, `north` to GOVERNMENT_HALL

### GOVERNMENT_HALL
> 🏯 **Government Hall**  
> The former Korean governor's residence, now flying the Rising Sun flag. Portrait of Emperor Meiji glares from every wall. Bureaucrats shuffle papers that decide who eats and who starves. Ito Hirobumi's assassination is still celebrated in secret whispers.

**Items:** `annexation_document`, `ito_portrait`, `official_stamp`
**NPCs:** `bureaucrat_yamamoto`, `secretary_lee` (secret sympathizer)
**Exits:** `north` to TOWN_CENTER, `east` to RICE_WAREHOUSE

### OUTSKIRTS
> 🌲 **Village Outskirts**  
> Pine forests and terraced fields. A few families hide here, afraid of the police raids. A foreign missionary's compound is visible to the west. To the north, the mountain paths lead toward Manchuria — and freedom, if you can survive the cold and the patrols.

**Items:** `mountain_map`, `warm_blanket`, `medicine_herbs`
**NPCs:** `refugee_family`, `mountain_guide`
**Exits:** `west` to VILLAGE_SQUARE, `north` to MOUNTAIN_PASS, `east` to FOREIGN_MISSION

### FOREIGN_MISSION
> ⛪ **Foreign Missionary Compound**  
> A Methodist mission run by Americans. They are technically neutral, but their presence offers a fragile protection. Missionary Mary F. Scranton documented the Eulsa Treaty signing. She can smuggle letters to the outside world — if she trusts you.

**Items:** `bible`, `typewriter`, `foreign_newspaper`
**NPCs:** `missionary_mary`, `translated_bible`
**Exits:** `west` to OUTSKIRTS

### HIDDEN_CAVE
> 🦇 **Righteous Army Hideout**  
> A cave behind a waterfall. Korean resistance fighters — remnants of the **Righteous Army** (Uibyeong) — have stockpiled weapons here. Old men with young eyes sit around a fire, planning impossible victories. The spirit of resistance lives in damp shadows.

**Items:** `old_rifle`, `explosives`, `righteous_army_banner`
**NPCs:** `resistance_leader_ji`, `veteran_fighter`, `young_recruit`
**Exits:** `east` to OUTSKIRTS, `up` to MOUNTAIN_PASS

### MOUNTAIN_PASS
> 🏔️ **Mountain Pass**  
> The border between life and death. Snow-covered trails wind through granite peaks. Japanese patrols sweep through weekly. If you have a guide, a map, and luck, you might reach Manchuria. If not, the mountains will bury you beside generations of exiles.

**Items:** `snowshoes`, `patrol_schedule`, `frozen_body`
**NPCs:** `border_guard`, `frostbitten_refugee`
**Exits:** `south` to OUTSKIRTS, `down` to HIDDEN_CAVE, `north` to MANCHURIAN_BORDER

### MANCHURIAN_BORDER
> 🌉 **The Yalu River Crossing**  
> The river is half-frozen. On the far bank: China, and beyond it, the Korean Provisional Government in Shanghai. Behind you: everything you've ever known, everyone you couldn't save. A border guard's lantern flickers in the dark.

**Items:** `raft`, `frozen_river`
**NPCs:** `smuggler_choi`, `chinese_border_guard`
**Exits:** `south` to MOUNTAIN_PASS, `north` to END: Exile

---

## 6. Items & Historical Significance

| Item | Location | Historical Significance | Game Use |
|------|----------|------------------------|----------|
| `brothers_journal` | HOME (hidden) | Underground independence newspapers were lifeblood of resistance | Reveals key intel; can be smuggled out |
| `independence_leaflet` | VILLAGE_SQUARE | The March 1st Declaration of Independence was read nationwide | Can be distributed to raise reputation |
| `mothers_amulet` | HOME | Shamanism and folk religion were suppressed under colonial rule | Restores hope; protects against despair |
| `forged_pass` | MARKET | Identity documents controlled movement and survival | Allows access to restricted areas |
| `rice_ledger` | MARKET | Documented colonial extraction — rice sent to Japan while Koreans starved | Evidence for foreign journalists |
| `prison_key` | POLICE_STATION | Prisons filled with activists, students, and ordinary Koreans | Frees prisoners |
| `shinto_bell` | SHINTO_SHRINE | Forced Shinto worship was cultural genocide | Can be destroyed for resistance points |
| `shipping_manifest` | RICE_WAREHOUSE | The Oriental Development Company stole Korean land and resources | Key evidence for ending |
| `mountain_map` | OUTSKIRTS | Korean guerrillas operated from Manchurian bases | Required for escape ending |
| `old_rifle` | HIDDEN_CAVE | Righteous Army fought guerrilla wars 1907–1910 and beyond | Combat item; low ammo |
| `typewriter` | FOREIGN_MISSION | Foreign missionaries documented atrocities for international press | Can write and send dispatches |
| `patrol_schedule` | MOUNTAIN_PASS | Escaping required precise timing and luck | Avoids random encounter |

### Consumables
| Item | Effect |
|------|--------|
| `barley_bag` | Restores 20 HP |
| `medicine_herbs` | Restores 30 HP; can heal mother |
| `warm_blanket` | Prevents mountain cold damage |

---

## 7. NPCs & Dialogue Trees

### MOTHER (HOME)
```
1. "Yun-seo... your brother's journal. Hide it. If they find it..."
2. "I heard the students in Seoul are marching. Is it true?"
3. "Don't be a hero. Heroes die. Be a son."
4. [If given medicine] "You are a good child. Your father would be proud."
5. [If player_heat > 70] "The police were asking about you. Leave. Now."
```

### SISTER (HOME → VILLAGE_SQUARE)
```
1. "I'm going to the protest, oppa. Don't try to stop me."
   → [Let her go] She joins protest; may be arrested in Act II
   → [Stop her] She resents you; hides at home; safer
   → [Go with her] You both enter TOWN_CENTER together
2. "They can't arrest all of us. There are thousands marching."
3. [If brother is freed] "Oppa! Is that really him?"
```

### REVOLUTIONARY_YI (VILLAGE_SQUARE)
```
1. "The Declaration has been read in Pagoda Park. Now every village must answer."
2. "We need people to spread the word. Do you have courage?"
   → [Accept] Quest: Distribute 3 leaflets
3. "If you can write, we need someone to document what happens. The world must know."
   → [Accept] Quest: Document atrocities
4. [If player has old_rifle] "The Righteous Army never died. It only slept."
```

### COLLABORATOR_CHOI (POLICE_STATION)
```
1. "Yun-seo. You look tired. Why don't you sit down, tell me what you know?"
2. "Inform on three neighbors, and your brother walks free. Simple."
   → [Refuse] player_heat increases; collaborator becomes hostile
   → [Pretend to agree] Opens access to police station; moral cost
   → [Agree] Dark path: brother freed, but villagers turn against you
3. "Japan brings modernity. You want to live in the Joseon dirt forever?"
```

### MISSIONARY_MARY (FOREIGN_MISSION)
```
1. "I've seen what they do in that police station. I write to my bishop every week."
2. "If you have evidence — real evidence, not rumors — I can get it to Shanghai."
   → [Give rice_ledger] +20 reputation, unlocks Witness ending
   → [Give shipping_manifest] +30 reputation, unlocks Witness ending
   → [Give brothers_journal] +40 reputation, unique dialogue
3. "An Jung-geun was a Christian, did you know? He wrote about justice before he shot Ito."
4. [If player_reputation > 60] "You are brave. I will pray for you."
```

### RESISTANCE_LEADER_JI (HIDDEN_CAVE)
```
1. "We fought them in 1907. We fight them now. We will fight them in 1945."
2. "You don't look like a soldier. But soldiers need food, letters, and eyes."
   → [Join supply line] Quest: Deliver rice to mountain camps
   → [Join intelligence] Quest: Map police patrols
3. "If you want to fight, take the rifle. But know: once you fire it, you are dead already."
4. [If sister was arrested] "We have people near the prison. It will cost us."
```

### BROTHER_KIM (PRISON)
```
1. "Yun-seo? How did you— never mind. Get out of here."
2. "The journal. Did you hide it? Good. Everything is in there."
3. "Don't break me out. They'll burn the village. Document. Survive. Remember."
   → [Leave him] He survives; provides intel later
   → [Free him] High risk; triggers manhunt; possible Act III escape sequence
4. [If freed] "I know paths to Manchuria. Follow me."
```

---

## 8. Enemies & Encounters

| Enemy | Location | HP | STR | Behavior | Historical Parallel |
|-------|----------|-----|-----|----------|---------------------|
| `police_officer` | Town areas | 40 | 10 | Standard combat | Korean colonial police (many Koreans recruited) |
| `kenpeitai` | Restricted areas | 60 | 15 | High damage; calls reinforcements | Japanese military police — notorious for torture |
| `mounted_police` | TOWN_CENTER | 50 | 12 | Cannot flee on foot | Cavalry used to disperse crowds |
| `collaborator_informant` | VILLAGE_SQUARE | 20 | 5 | Low threat; raises heat if spared | Chinilpa — Korean collaborators |
| `warehouse_guard` | RICE_WAREHOUSE | 45 | 11 | Blocks passage | Private security for colonial companies |
| `border_patrol` | MOUNTAIN_PASS | 55 | 14 | Random encounter | Forces blocking escape routes |
| `village_headman` | HOME (Act III) | 30 | 8 | Betrayal encounter | Local elites who collaborated |

### Non-Lethal Encounters
Some enemies can be:
- **Bribed** (with `rice_sack` or `forged_pass`)
- **Avoided** (with `patrol_schedule` or high stealth)
- **Persuaded** (with `japanese_textbook` or specific dialogue)
- **Distracted** (by setting fire to `rice_warehouse` or ringing `shinto_bell`)

---

## 9. Quest System

```prolog
:- dynamic(quest/3).  % quest(Id, Description, Status)
% Status: active, completed, failed
```

### Main Quests

#### Q1: THE DECLARATION
- **Given by:** revolutionary_yi
- **Objective:** Distribute 3 `independence_leaflet`s to HOME, MARKET, and VILLAGE_SCHOOL
- **Reward:** +20 reputation, +10 hope
- **Failure:** leaflets confiscated → +30 heat

#### Q2: THE JOURNAL
- **Given by:** mother
- **Objective:** Hide `brothers_journal` in a safe location (FOREIGN_MISSION or HIDDEN_CAVE)
- **Reward:** +15 reputation, unlocks Witness ending path
- **Failure:** Journal found → brother executed, -50 hope

#### Q3: RICE AND TEARS
- **Given by:** starving_farmer
- **Objective:** Steal `rice_sack` from RICE_WAREHOUSE and deliver to HOME
- **Reward:** Mother survives, +25 hope
- **Failure:** Caught stealing → +40 heat, prison encounter

#### Q4: THE PRISONER
- **Given by:** sister (if she joins protest and is arrested)
- **Objective:** Free sister from POLICE_STATION or PRISON
- **Reward:** Sister joins escape, +30 hope
- **Failure:** Sister deported to labor camp → permanent loss

#### Q5: EYES OF THE WORLD
- **Given by:** missionary_mary
- **Objective:** Collect 3 pieces of evidence (`rice_ledger`, `shipping_manifest`, `police_ledger`) and deliver to FOREIGN_MISSION
- **Reward:** Unlocks **Witness** ending
- **Failure:** Missionary expelled → evidence lost

#### Q6: THE LONG MARCH
- **Given by:** resistance_leader_ji
- **Objective:** Reach MANCHURIAN_BORDER with `mountain_map` and `patrol_schedule`
- **Reward:** Unlocks **Exile** ending
- **Failure:** Lost in mountains → game over

### Side Quests

#### SQ1: THE NAME
- **Objective:** A student in VILLAGE_SCHOOL has been beaten for speaking Korean. Help him hide his `hidden_korean_book`.
- **Reward:** +10 reputation, `students_gratitude`

#### SQ2: THE SHRINE
- **Objective:** The old mountain spirit shrine is being demolished. Retrieve the sacred stone before it's destroyed.
- **Reward:** `mountain_spirit_blessing` (hope regeneration)

#### SQ3: THE PHOTOGRAPH
- **Objective:** Foreign journalist reporter_mary wants a photograph of the TOWN_CENTER massacre.
- **Reward:** International pressure event (reduces enemy spawns in Act III)

---

## 10. Puzzles & Challenges

### Puzzle 1: The Hidden Compartment (HOME)
Your brother's journal must be hidden. The floorboard puzzle:
- Examine the room → find loose floorboard
- Need `chalk` to mark which board (otherwise random guess, 1/5 chance)
- Correct board → journal hidden safely
- Wrong board → board breaks, journal visible if police search

### Puzzle 2: The Forged Pass (MARKET)
To get a `forged_pass`, you must:
- Find `merchant_park` who knows a forger
- Bring `rice_sack` as payment OR win his trust by returning his `stolen_ring` from `warehouse_guard`
- Forged pass has a flaw: if `heat > 50`, keen-eyed guards spot it

### Puzzle 3: The Prison Break (POLICE_STATION → PRISON)
Multiple solutions:
- **Stealth:** Use `patrol_schedule` to time guard rotation, pick lock with `shiv`
- **Bribery:** Give `rice_sack` to `jailor_sato` (requires `japanese_textbook` to negotiate)
- **Distraction:** Set fire to RICE_WAREHOUSE (from outside), guards leave station
- **Deception:** Pretend to be a Japanese official with `forged_pass` and `official_stamp`

### Puzzle 4: The Mountain Crossing (MOUNTAIN_PASS)
- Need `mountain_map` OR `brother_kim` (if freed) as guide
- Without `warm_blanket`: lose 5 HP per turn from cold
- With `patrol_schedule`: avoid 2 random encounters
- Wrong path → back to OUTSKIRTS, -20 HP

### Puzzle 5: The Declaration Reading (VILLAGE_SQUARE)
- Need `independence_leaflet` and at least 2 villagers convinced
- Convinced by: returning stolen goods, healing sick, or having high reputation
- If successful: +50 reputation, triggers Act II protest event
- If failed: leaflets burned, +40 heat

---

## 11. Endings

### Ending A: THE WITNESS 🕊️
**Condition:** Complete Q5 (EYES OF THE WORLD), `movement_documented` is true, escape to FOREIGN_MISSION  
**Description:** You survive, and your evidence reaches the international press. The March 1st Movement becomes global news. You spend the next 26 years in exile, writing. Your brother's journal is published in 1921. You never see your mother again, but her amulet stays in your pocket. Korea will be free in 1945 — not because of you alone, but because thousands like you refused to let the story die.  
**Epilogue:** *"In 1948, you return to a divided homeland. The village is smaller than you remembered. But the gingko tree in the square still stands."*

### Ending B: THE EXILE 🌉
**Condition:** Complete Q6 (THE LONG MARCH), reach MANCHURIAN_BORDER with sister and/or brother  
**Description:** You cross the Yalu River on a moonless night. Behind you, gunshots echo. Ahead: uncertainty, poverty, and the long work of building a government in exile. You join the Korean Provisional Government in Shanghai. Your fight continues — in classrooms, in newspaper offices, in the shadows of foreign cities. Korea remembers the diaspora.  
**Epilogue:** *"In 1945, you return with the liberating armies. Your Manchurian frostbite never fully heals. Neither does your hope."*

### Ending C: THE MARTYR ✊
**Condition:** Player HP reaches 0 in TOWN_CENTER during protest; chose Path of the Fist; `movement_documented` is true  
**Description:** The mounted police charge. You fall, but not before pressing a leaflet into a foreign reporter's hand. Your death is recorded. Your name appears on a monument in 1960. You become one of the 7,000 martyrs of the March 1st Movement. The game ends, but the movement does not.  
**Epilogue:** *"They buried you in a mass grave. But they could not bury what you carried."*

### Ending D: THE SURVIVOR 🏠
**Condition:** Never join protest, keep heat below 30, survive all three days  
**Description:** You hide. You survive. You teach Japanese grammar to children who will forget their own language. You hate yourself, but your mother lives, and your sister marries. Decades later, you tell your grandchildren stories in Korean — quietly, in the dark. Survival is not resistance. But it is not surrender, either.  
**Epilogue:** *"In 1960, you finally speak your truth. The young people call you a coward. They do not understand the cost of breath."*

### Ending E: THE COLLABORATOR 🎌
**Condition:** Inform on 3+ villagers, agree to collaborator_choi's deal, heat drops to 0  
**Description:** Your brother walks free — but he never speaks to you again. You receive a minor post in the colonial administration. The rice flows. The shrine rises. You are safe, and empty. In 1945, the liberators come. In 1948, you are tried as a traitor.  
**Epilogue:** *"The verdict is read. You think of the old woman in the market, selling her ring. You do not feel guilty. You feel nothing at all."*

### Ending F: THE GHOST 💀
**Condition:** Die in PRISON, MOUNTAIN_PASS, or POLICE_STATION without documenting movement  
**Description:** You are forgotten. Your file is burned in 1945. Your family never learns what happened. The game ends with a screen of names — random Korean names, scrolling, hundreds of them. You were not the only one.  
**Epilogue:** *"There is no epilogue for the forgotten. Only the next name."*

---

## 12. Emojis by Context

Use these consistently throughout the game:

| Context | Emoji | Usage |
|---------|-------|-------|
| Player HP | ❤️ / 💔 | Health display |
| Hope | 🕯️ | Mental resilience |
| Heat / Danger | 🔥 / 🚨 | Colonial suspicion |
| Reputation | 📢 | Villager trust |
| Korean identity | 🌸 / 🇰🇷 | Cultural moments |
| Japanese authority | 🎌 / ⛩️ | Colonial presence |
| Resistance | ✊ / 🔥 | Protest and fight |
| Death / Loss | 💀 / 🪦 | Failure, martyrdom |
| Family | 👨‍👩‍👧 / 🏠 | Home, sister, mother |
| Food / Survival | 🍚 / 🌾 | Rice, hunger, economy |
| Religion | 🙏 / ⛪ | Shinto, Christianity, shamanism |
| Documents | 📜 / 📰 / ✍️ | Evidence, journalism |
| Mountains / Escape | 🏔️ / 🌉 | Journey, exile |
| Foreign aid | 🌍 / 🕊️ | Missionaries, international press |
| Ending: Witness | 🕊️ | Peaceful survival, documentation |
| Ending: Exile | 🌉 | Crossing, diaspora |
| Ending: Martyr | ✊ | Sacrifice, memory |
| Ending: Survivor | 🏠 | Quiet endurance |
| Ending: Collaborator | 🎌 | Complicity, shame |
| Ending: Ghost | 💀 | Forgotten death |

---

## 13. Implementation Notes for Prolog

### Dynamic Predicates to Add
```prolog
:- dynamic(player_reputation/1).
:- dynamic(player_heat/1).
:- dynamic(player_hope/1).
:- dynamic(quest/3).
:- dynamic(sister_status/1).      % home, protest, arrested, freed, escaped
:- dynamic(mother_alive/1).
:- dynamic(brother_status/1).     % prison, freed, executed, escaped
:- dynamic(movement_documented/1).
:- dynamic(game_act/1).           % 1, 2, 3
:- dynamic(blocked_exit/2).       % e.g., blocked_exit(town_center, south)
```

### Game Act Transitions
```prolog
advance_act :- game_act(1), check_act_1_conditions, retract(game_act(1)), asserta(game_act(2)), act_2_events.
advance_act :- game_act(2), check_act_2_conditions, retract(game_act(2)), asserta(game_act(3)), act_3_events.
```

### Reputation / Heat Checks
```prolog
check_encounter :- player_heat(Heat), Heat > 70, random(1, 101, R), R =< 50, spawn_kenpeitai.
check_villager_help :- player_reputation(Rep), Rep > 50, offer_shelter.
```

### Multiple Endings
```prolog
ending :- player_location(foreign_mission), movement_documented(true), ending_witness.
ending :- player_location(manchurian_border), ending_exile.
ending :- player_health(HP), HP =< 0, movement_documented(true), ending_martyr.
ending :- player_health(HP), HP =< 0, \+ movement_documented(true), ending_ghost.
ending :- game_act(3), player_heat(Heat), Heat < 30, \+ quest(declaration, _, completed), ending_survivor.
ending :- informed_count(N), N >= 3, ending_collaborator.
```

### Include Files
```prolog
% main.pl
:- include('world.pl').      % Rooms, connections, blocked exits
:- include('items.pl').      % Item definitions, historical notes
:- include('player.pl').     % Stats, inventory, reputation/heat/hope
:- include('enemies.pl').    % Enemy definitions, combat, random encounters
:- include('npcs.pl').       % Dialogue trees, quest givers
:- include('quests.pl').     % Quest system, conditions, rewards
:- include('endings.pl').    % All 6 endings
:- include('commands.pl').   % Parser, movement, actions
:- include('utils.pl').      % Formatting, random, act transitions

:- initialization(start).
```

---

*"The pen and the sword are both weapons. But the memory is the fortress."*  
*— Traditional Korean proverb, adapted*
