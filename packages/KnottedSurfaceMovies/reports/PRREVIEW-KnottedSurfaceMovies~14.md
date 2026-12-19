# Review of KnottedSurfaceMovies (pull request #7229 at 347687e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 70 changed lines since `992c940`. Changes are needed, for one finding (P2). This folder's text is the one the previous review read, but KhovanovHomology at this head again states Layers 1 and 8 and §§7.1–7.4 in full and no longer mentions LinkDiagrams. So the ten sections this change repoints to LinkDiagrams now have two owners, and §§4.1–4.3 and 4.5 combine KhovanovHomology §7.5, which is built on KhovanovHomology's own §§7.1–7.4 and 8.4–8.6, with LinkDiagrams' second statement of those sections. I checked every citation of the changed lines at this head, the direction of supply, the section needs and the Lean file. There are two small corrections and one format note, none blocking. Left to the human reviewers: which of KhovanovHomology and LinkDiagrams owns the link-diagram material.

## R01 (P2) — The change moves ten citations from KhovanovHomology to LinkDiagrams, but at this head KhovanovHomology still states those sections and builds §7.5 on them, so §§4.1–4.3 and 4.5 mix two statements of the same objects

An implementer of §4.1 must transport "the relations of KhovanovHomology §7.5" to events and movies that the *Needs:* line (line 450) takes from LinkDiagrams §3.4. KhovanovHomology §7.5 defines its schemata as words in the generators of KhovanovHomology §7.4, on the plane diagrams of KhovanovHomology §8.1. Its own line reads `*Needs:* §§7.1–7.4, 8.4–8.6`, and the KhovanovHomology README at this head does not contain the word LinkDiagrams. No section of either roadmap identifies the events of LinkDiagrams §3.4 with those of KhovanovHomology §7.4. The same holds in three other places:

- §4.2 (line 492) and §4.3 (line 537) apply the normal forms of KhovanovHomology §7.5 "through" LinkDiagrams §§2.4–2.5, while §7.5 applies them through KhovanovHomology §§8.4–8.5.
- §4.5 (lines 571–573) identifies `Cob(F × I, ∅)` with the cobordisms of LinkDiagrams §3.3 and then says "§4.2 is KhovanovHomology §7.5", which is a theorem about the category of KhovanovHomology §§7.1 and 7.3.
- §3.2 takes its normal forms from LinkDiagrams §2.6, while KhovanovHomology §7.5's completeness proof uses KhovanovHomology §8.6.

The two statements are the same text. KhovanovHomology §7.4 and LinkDiagrams §3.4 have 163 words each and differ only in section numbers, as do §7.3 and §3.3 (364 words) and the two §1.6 (276 words); §8.6 and §2.6 (192 words) differ in the numbers and one word, §8.4 and §2.4 in the numbers and two phrases. So the objects have two owners, one of them on `main`. When the previous review read this text, KhovanovHomology kept these units as cross-references to LinkDiagrams, so there was one owner; the latest commit restored them in full.

The smallest change in this folder is to cite the owner on `main`, as the README on `main` does: KhovanovHomology §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2, 8.4–8.6 and its Conventions, in Conventions 4–5, §§3.1–3.2, 4.1–4.3, 4.5, the Summary, the scope and the supplier contracts. The alternative keeps this folder as it is: KhovanovHomology §§7.4–7.5 are stated on LinkDiagrams' carriers (their needs lines name LinkDiagrams §§2.4–2.6 and 3.1–3.4), so that the units of both resolve to one owner. That change lies in KhovanovHomology's folder.

## C01 — The rewritten *Needs:* lines of §3.1 and §4.2 each omit a section that their own text uses

This stands from the previous review; the lines are unchanged. §3.1 defines Reidemeister events "in the normal forms of LinkDiagrams §2.6" (line 379), and its line (line 381) lists LinkDiagrams §§1.6 and 2.1–2.2 only. §4.2 uses "the movie Euler count of KhovanovHomology §7.6" (line 483), and its line (line 492) lists KhovanovHomology §7.5 only. Neither addition makes a cycle: LinkDiagrams §2.6 needs LinkDiagrams §§2.1–2.5, and KhovanovHomology §7.6 needs KhovanovHomology §§7.4–7.5. Adding §2.6 to the first list and writing `KhovanovHomology §§7.5–7.6` in the second would do (with the section names R01 settles).

## C02 — The description says that KhovanovHomology keeps the moved units as cross-references and that LinkDiagrams is the single owner; at this head neither holds

The description says: "Routes, Checks and Examples are replaced by "Owned by LinkDiagrams §X.Y.", and each unit's *Needs:* is that LinkDiagrams section only", and "LinkDiagrams is the single owner". At this head KhovanovHomology's Layers 1 and 8 and §§7.1–7.4 carry their full statements, routes and Checks and their own needs lines, its supplier contracts still list DifferentialGeometry and ConformalMapping, and the README does not name LinkDiagrams. A reader of this folder's change is told its citations follow a move of ownership that the head does not make. The sentences about this folder itself ("from KhovanovHomology only §§7.5–7.6") do hold. The paragraph on KhovanovHomology would say what the head does: KhovanovHomology is as on `main` apart from four needs and Dependencies lines, its consumer list and one scope bullet, and LinkDiagrams states the same material again.

## N01 — The LinkDiagrams supplier contract says "Used in Layers 3 and 4", but Conventions 4 and 5 rest on it too

Unchanged from the previous review (line 683). "Used in Conventions 4–5 and Layers 3 and 4" would be exact.

## Previous findings

The previous review (at `16a3d48`) had no finding. Its C01 (the two *Needs:* lines) is not repaired: C01 above. Its C02 (no order against #7143 in the description) is repaired: the description now has a paragraph that says the two pull requests change the same lines in opposite directions and that "Whichever merges second is rebased on the first". Its N01 is not repaired: N01 above. The folder's text has not changed since that head; R01 comes from the change to KhovanovHomology in the latest commit.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| §4.1, movie relations | carriers of events and of schemata | *Needs:* KhovanovHomology §7.5; LinkDiagrams §3.4 / KH §7.5 needs own §§7.1–7.4, 8.4–8.6; KH names LinkDiagrams 0 times | R01 |
| §4.1, LinkDiagrams §3.4 against KhovanovHomology §7.4 | word diff of the two sections | 163 words / 163 words, 6 tokens differ, all section numbers | same text, two owners (R01) |
| §3.2 (LinkDiagrams §§2.4–2.6) | word diff with KhovanovHomology §§8.4, 8.6 | 292 / 285 words (§2.4, §8.4), two phrases differ; 192 / 192 (§2.6, §8.6), numbers and one word | same text, two owners (R01) |
| §4.5, links in `ℝ³` | inverse chart at `y = (1, 0, 0)`; category named | `‖2y‖² + (‖y‖² − 1)² = 4 + 0 = 4 = (1 + 1)²` / LD §3.3 and KH §7.3: 364 words each, numbers differ | chart agrees; category has two owners (R01) |
| Convention 4, slice orientation | product cylinder, `(u, v) = (∂_t, v_K)` | `t = 1`: outward `∂_t`, `+K`; `t = 0`: `−K` / LinkDiagrams Conventions: `∂Σ = −L₀ ⊔ L₁` | agrees |
| §3.1 Check (LinkDiagrams §1.5) | one crossing, opposite slots joined | `V − E + F = 1 − 2 + 1 = 0`, torus / LinkDiagrams §1.5 first Check: Euler characteristic 0 | agrees |
| §3.1, Reidemeister events | text against *Needs:* | text: LinkDiagrams §2.6 / line: §§1.6, 2.1–2.2 | C01 |
| §4.2, movie Euler count | text against *Needs:*; three movies | text: KH §7.6 / line: §7.5 only; `1 − 0 + 1 = 2`, `0 − 1 + 0 = −1`, `1 − 2 + 1 = 0` as KH §7.6's Check | C01; values agree |
| §4.3 (LinkDiagrams §§2.4–2.5) | surface families | Roseman form needs a floor for surface families / LD §2.4 covers "link or surface embeddings" | agrees |
| Direction of supply | dependency check, section check | no UPWARD or CYCLE line / `52 roadmaps, 184 edges, 0 problem(s)`; sections `0 finding(s)` | agrees |
| `morseEulerCount` (unchanged) | `[birth, death]`, `[saddle]`, `[birth, saddle, saddle, death]` | `2, −1, 0` / `χ`: sphere 2, pants −1, torus 0 | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Convention 4 | LinkDiagrams Conventions | yes | yes | KhovanovHomology's Conventions state the same (R01) |
| Convention 5 | LinkDiagrams §2.1 | yes | yes: larger `z` over | second statement of KhovanovHomology §8.1 (R01) |
| 3.1 | LinkDiagrams §§1.5 (Check), 1.6 | yes | yes: open models with ports | second statement of KhovanovHomology §§1.5–1.6 (R01) |
| 3.1 | LinkDiagrams §§2.1–2.2 | yes | yes | second statement of KhovanovHomology §§8.1–8.2 (R01) |
| 3.1 | LinkDiagrams §2.6 (text) | yes | yes: normal forms | not on the line (C01) |
| 3.1 | GeometricTopology §§1.1, 1.7 | yes | yes | unchanged items |
| 3.2 | LinkDiagrams §§2.4–2.6 | yes | yes | second statement of KhovanovHomology §§8.4–8.6 (R01) |
| 3.2 | DiagrammaticCoherence §1.3 | yes | yes | |
| 3.2 | GeometricTopology §§1.7, 3.3 | yes | yes | |
| 4.1 | KhovanovHomology §7.5 | yes | yes: fifteen moves, schemata, dictionaries | built on KhovanovHomology §7.4, not LinkDiagrams §3.4 (R01) |
| 4.1 | LinkDiagrams §3.4 | yes | yes: local and distant events, movies | second statement of KhovanovHomology §7.4 (R01) |
| 4.2 | KhovanovHomology §7.5 | yes | yes | |
| 4.2 | KhovanovHomology §7.6 (text) | yes | yes | not on the line (C01) |
| 4.2 | LinkDiagrams §§2.4–2.5 | yes | yes | R01 |
| 4.2 | GeometricTopology §§1.7, 3.1, 3.3 | yes | yes | |
| 4.3 | KhovanovHomology §7.5 | yes | yes | |
| 4.3 | LinkDiagrams §§2.4–2.5 | yes | yes | R01 |
| 4.5 | KhovanovHomology §7.5 | yes | yes, for the category of KhovanovHomology §§7.1, 7.3 | R01 |
| 4.5 | LinkDiagrams §§3.1, 3.3 | yes | yes | second statement of KhovanovHomology §§7.1, 7.3 (R01) |

- Source locators checked against the text this round: 0. The changed lines carry no source locator, and the folder's text is the one whose locators the previous review read (Graham, Bar-Natan, Jacobsson, Ehrig–Tubbenhauer–Wedrich, Queffelec–Wedrich: 11 locators).
- Cross-roadmap citations resolved at this head: LinkDiagrams §§1.5, 1.6, 2.1, 2.2, 2.4, 2.5, 2.6, 3.1, 3.3, 3.4 and Conventions; KhovanovHomology §§7.5, 7.6 and, for R01, §§1.6, 7.1, 7.3, 7.4, 8.1, 8.4, 8.6; DiagrammaticCoherence §1.3; GeometricTopology §§1.1, 1.7, 3.1, 3.3.
- KhovanovHomology at this head against `main`: 29 changed lines (two needs lines, two Dependencies lines, the Summary, the consumer list, one scope bullet); no occurrence of "LinkDiagrams".
- Dependency check: `depcheck: 52 roadmaps, 184 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 992c940595bd`.
- Record: the four layers keep their ids and subjects; no heading, item or Check removed; one supplier subsection added.
- Automatic checks: all passed. Lean: `Suggested.lean` is unchanged and elaborates with no error and no warning; it has no sorried theorem to probe. Signatures as in §2.2: `MorseEvent.index : MorseEvent → ℕ`, `morseEulerCount : List MorseEvent → ℤ`.

Overlap check: read KhovanovHomology (this head, `main`), LinkDiagrams (this pull request), SurfacesInFourManifolds (`main`, this head), GlNLinkHomologyFunctoriality and CerfTheory. Plane diagrams, their movies, the link-cobordism category of `ℝ³ × [0, 1]`, the general-position floor and the ambient extension are stated by both KhovanovHomology (on `main`) and LinkDiagrams (R01). The movie theorem in `ℝ³ × [0, 1]` is KhovanovHomology §7.5's; diagrams on surfaces and the relative movie theorem are owned here. #7143 changes this README in the other direction, and the description now states the order.

Source independence: changed passages only. 6 changed passages read (the Summary sentences, Convention 4's clause, the route sentences of §§3.2 and 4.2, the scope sentence, the LinkDiagrams contract); they cite roadmaps and no source, and are unchanged since the previous review compared them with 3 sources (Graham13, BarNatan05, Jacobsson04) and found none shared. Largest share Roseman98, 4 of 20 locators. The arrangement was not compared: no layer added, removed or reordered.

Research link: Layer 4 is the relative form of the Carter–Saito (1993) movie-move theorem and Roseman's moves (1998), which Jacobsson (2004) and Bar-Natan (2005) use for Khovanov functoriality, Ehrig–Tubbenhauer–Wedrich (2018) for colored link homologies, and Queffelec–Wedrich (2021) in thickened surfaces. Rests on the README's references and on those texts as read in the previous review.

Scope: mainstream mathematics — the change adds no target or source; headlines rest on Carter–Saito (J. Knot Theory Ramifications 2, 1993) and Roseman (Banach Center Publ. 42, 1998), in the numberings of Jacobsson (Algebr. Geom. Topol. 4, 2004) and Bar-Natan (Geom. Topol. 9, 2005), both verified from running heads; no source author matches `kim-em`.

## Not verifiable

- Carter–Saito 1993 and 1998, Roseman 1998 and Smale 1959 were not read; their locators lie in text the change does not touch.
- No trial merge against #7143 was run this round; the conflict is taken from the overlap computation and the description's own paragraph.

## Source issues

- none

## For the human reviewers

- KhovanovHomology (on `main`, Layers 1 and 8, §§7.1–7.4) and LinkDiagrams (new in this pull request) state the same link-diagram material at this head. Which one owns it decides whether this folder's change stands or is withdrawn.
- #7143 (same author) rewrites the same *Needs:* lines of this README in the opposite direction; the description leaves the order open.
