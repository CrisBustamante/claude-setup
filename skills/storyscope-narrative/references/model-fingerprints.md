# Per-model fingerprints (StoryScope, Section 5 and Table 17)

Tendencies of the specific models tested (Claude Sonnet 4.6, GPT-5.4, Gemini 3 Flash, DeepSeek V3.2,
Kimi K2.5). Newer versions may differ. The paper trained a six-way attribution model; from narrative
features alone it reached 68.4% macro-F1 (chance 16.7%). Human and Claude are the most separable
classes; Gemini, DeepSeek and Kimi are the most often confused with each other.

| Source | Tendencies named in the paper |
|---|---|
| **Claude** | Restraint. Event intensity escalates less than any other source and narrative voice is the most uniform. Reverent/continuist toward literary tradition (62% vs 39–56% for others). Favors epilogues, avoids dream sequences, prefers quiet endings over "avalanche" endings. Top fingerprints: weak event escalation, low event-type diversity, epilogue/flash-forward endings, no dreams or visions, uncanny/haunted setting mood. |
| **GPT** | Socially oriented storytelling. Gossip and rumor as a plot mechanism (64% vs 44–55%), ensemble social networks, frames stories as reflections on events from years or decades ago (distant retrospective). Subverts expectations more (41% vs 27–36%). Reconciliation left partial or ambiguous. |
| **Gemini** | Tidiest endings and extended denouements. Bleakest settings (88% tagged bleak/oppressive). Defaults to external character description. Top fingerprints: protagonist's social trajectory expands, primarily direct speech, siege/ordeal schema, named personal names, frequent flashbacks. |
| **DeepSeek** | Front-loads crucial context that other sources hold back. Emotion through behavioral cues, plot-vs-atmosphere orientation, backstory interleaved, embedded storytelling scenes. |
| **Kimi** | Fewest fingerprints; sits at the generic center of the AI distribution. Introduces characters in-action, opens in medias res, avoids explicit trait labeling. |
| **Human** | Introduces characters in dialogue, single focal character, no direct narrator address, back-loaded revelation pacing, crossover genre ambition. Rarer in feature space overall: 24.7% of human stories fall in the rarest 10% of the corpus vs 7.1% of AI stories. |

AI sources cluster together in narrative-feature space; human stories sit in a separate region, and the
mean human–AI centroid distance is 1.6× the mean AI–AI distance.
