# Changelog

All notable World of Warcraft addon changes to **MetaCompletionTracker** are documented in this file.

## v2.2.0

- Added **The War Within: Worldsoul-Searching** (`61451`) expansion super-meta preset (*Geargrinder Mk. 11* mount & *Drained Dark Heart of Galakrond* decor).
- Renamed the **Khaz Algar Diplomat** short tab label to `Diplomat` to distinguish it from Worldsoul-Searching.
- Improved World Quest tracking reliability: deduplicated World Quest criteria lookups, rounded remaining time displays, and switched to Retail `Enum.QuestWatchType.Manual` when tracking World Quests.
- Synchronized criteria completion counters and fixed header/World Quest alert bar anchoring.
- Polished UI interactions: clamped the Wowhead copy dialog to screen, cleared search/dialog edit-box focus on hide, reset the **Hide Done** checkbox on `/mct reset`, and added safe tooltip fallbacks when achievement links are not yet cached.

## v2.1.1

- Updated addon compatibility for World of Warcraft Patch 12.1.5 (`Interface: 120105`).
- Added **Bane of the Swarm** (Aqir Invasions) meta-achievement preset under Midnight.

## v2.1.0

- Redesigned top navigation with expansion-level headers (*Battle for Azeroth*, *Shadowlands*, *Dragonflight*, *The War Within*, *Midnight*, *World Events*) and dynamic achievement sub-headings.
- Added **Assault the Vault** and **Light Up the Night** presets under Midnight.
- Added live World Quest tracking, active World Quest alert bar, and rotating event detection.
- Added overall parent meta banner indicator with direct navigation.
- Remembered the last selected achievement per expansion tab.

## v2.0.0

- Added dynamic recursive criteria engine resolving nested sub-achievements up to 5 levels deep.
- Added curated expansion and zone meta-achievement presets across BfA, Shadowlands, Dragonflight, The War Within, Midnight, and World Events.
- Added Right-Click Wowhead link copy dialog for achievements and criteria.
- Updated for Retail 12.1 APIs (`OpenAchievementFrameToAchievement` and `C_ContentTracking`).
- Added reusable UI frame pool, custom achievement ID search box, progress bars, Escape key close, and `SavedVariables` persistence.
