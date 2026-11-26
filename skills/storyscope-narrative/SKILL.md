---
name: storyscope-narrative
description: Review, write or revise fiction (short stories, scenes, chapters) at the level of narrative structure, to avoid the patterns that distinguish AI-generated stories from human ones — over-explained themes, tidy single-track plots, emotion rendered as body sensation, vague allusions — and to build the traits human authors use more. Based on the StoryScope paper (Russell et al., COLM 2026). Use when asked to make fiction feel less AI-written, to critique a story draft's structure, or to plan a story. Not for sentence-level prose polish (use stop-slop) and not an AI-authorship detector.
---

# StoryScope narrative review

Source: *StoryScope: Investigating idiosyncrasies in AI fiction* (Russell, Rajendhran, Pham, Iyyer, Wieting; COLM 2026, arXiv 2604.03136). The authors compared 10,272 human short stories (~5,000 words) with stories five LLMs wrote from the same prompts, and found that **narrative choices** (what happens, in what order, how meaning and emotion are delivered) separate human from AI writing even when surface style is ignored. 30 "core" features carry most of that signal.

All numbers in `references/` are population averages from that corpus. Treat them as directions to steer, not targets to hit.

## Key finding that shapes the workflow

Rewriting surface prose barely changed what the paper's narrative classifier detected (95.5% → 93.9% macro-F1 after span-level cliché removal). These traits live in structure, so **fix them at the outline or scene-plan stage**. Polishing sentences afterward will not move them.

## The three tendencies of AI fiction

1. **Over-determined themes.** The story states its meaning (narrator says the theme 77% vs 52% for humans), characters debate ideas in dialogue, everything serves one central concern, the ending lands on a lesson.
2. **Over-performed body and senses.** Emotion is shown through physical sensation 81% of the time (humans 38%), with dense sensory detail (smell especially) and settings that mirror the character's mood. Humans name a feeling outright 29% of the time (AI 8%).
3. **Structural streamlining.** One tidy causal chain, protagonist's choice resolves it (69% vs 46%), no subplots (79% vs 57%), few time jumps, quiet or internally-understood endings, characters introduced by external description.

Humans, by contrast: name real works, places and brands; address the reader or break the fourth wall; use flashbacks, non-linear order and delayed disclosure; run subplots that parallel the main theme; leave protagonists morally ambivalent and endings open; move through more locations with more dialogue.

## Mode 1: Review a draft

1. Read the whole draft. Do not rewrite yet.
2. For each feature in `references/core-features.md`, decide where the draft sits, **citing a short quote or beat as evidence**. Skip features that do not apply (e.g. no dialogue).
3. Report by theme (the seven groups in the reference), marking each feature as *AI-leaning*, *human-leaning* or *neutral*. Lead with the largest gaps, and do not list all 30 in the final report.
4. Give 3–5 structural recommendations, ranked by gap size and by how cheaply they can be done at outline level. Each one names the scene or beat to change and what to change it to.
5. Say plainly that this is a judgment-based reading by a model, not a measurement, and that a story can be good while scoring AI-leaning.

Output shape:

```
Profile: <one sentence>
| Feature | Evidence in draft | Reads as | Suggested move |
(top ~8 rows)
Recommended structural changes: 1..5
```

## Mode 2: Write or plan a story

Before drafting, make a scene plan and check it against these levers. Apply those that serve the story, never all of them.

- **Withhold the meaning.** Cut the narrator's summary and the closing lesson. Let at least one theme go unstated.
- **Break the single chain.** Add a subplot that runs parallel to (not a copy of) the main line. Let something stay unresolved.
- **Play with time.** Add a flashback, jump or reordering so a later reveal recasts an earlier scene. Delay a key piece of information deliberately.
- **Vary how emotion arrives.** Sometimes just name the feeling. Keep bodily rendering for moments that earn it. Drop the default "tightening chest / cold sweat / dimming light" pairing.
- **Turn down sensory saturation.** Fewer smells, fewer weather-as-mood settings. Not every room reflects the protagonist.
- **Let people be messy.** Ambivalent moral position for the protagonist. Resolution sometimes by outside events or chance, not only by their choice.
- **Meet the outside world.** Name specific real books, places, brands or people where the story's world would. Mix explicit references with implicit ones.
- **Open the frame.** Introduce characters through speech or action instead of a description paragraph. Consider a direct address to the reader if the voice supports it. Use more than one location and more dialogue.

## Mode 3: Model fingerprints (only when asked)

If the user asks why a draft "sounds like" a particular model, use `references/model-fingerprints.md`. Say that these are tendencies of the models tested in the paper (Claude Sonnet 4.6, GPT-5.4, Gemini 3 Flash, DeepSeek V3.2, Kimi K2.5), and that newer models may differ.

## Guardrails

- **Not a detector.** Do not tell anyone a text "was written by AI". The paper's classifiers use all 304 features with statistical models; reading a story by eye against 30 features is far weaker. Never use this to accuse an author.
- **Not a quality rubric.** Human-average is not "good". Some great stories are tidy, thematic and embodied. Use the findings to choose deliberately.
- **Scope.** Findings come from ~5,000-word short stories generated from prompts, in English. Novels, screenplays and other genres may differ.
- **Cite the source** when you use its numbers: Russell et al., 2026, StoryScope, COLM.
