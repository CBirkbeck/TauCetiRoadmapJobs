# Review of KnottedSurfaceMovies (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 70 changed lines since `992c940`. The verdict is accepted, with no finding. I checked every repointed citation at this head against the section it replaces on `main`: LinkDiagrams §§1.5–1.6, 2.1–2.2, 2.4–2.6, 3.1, 3.3–3.4 and its Conventions, and KhovanovHomology §§7.5–7.6. I also checked the direction of supply and the locators of §§4.2 and 4.5 against Graham, Bar-Natan, Ehrig–Tubbenhauer–Wedrich and Queffelec–Wedrich. There are two small corrections and one format note, none blocking: two rewritten *Needs:* lines omit a section that their own text uses, and the description states no order against #7143, which rewrites the same lines in the opposite direction. Left to the human reviewers: which of the two pull requests merges first.

## C01 — The rewritten *Needs:* lines of §3.1 and §4.2 each omit a section that their own text uses

An implementer who schedules §3.1 or §4.2 from its *Needs:* line would not see that LinkDiagrams §2.6 and KhovanovHomology §7.6 have to come first.

- **§3.1.** It defines Reidemeister events "in the normal forms of LinkDiagrams §2.6" (line 379). Its *Needs:* line (line 381) lists only LinkDiagrams §§1.6 and 2.1–2.2. Its Check also uses LinkDiagrams §1.5.
- **§4.2.** It uses "the movie Euler count of KhovanovHomology §7.6" (line 483). Its *Needs:* line (line 492) lists KhovanovHomology §7.5 alone. This gap was already there on `main`; this change rewrote the line around it.

Neither addition creates a cycle:

- LinkDiagrams §2.6 needs LinkDiagrams §§2.1–2.5, GeometricTopology Layer 4 and Tau Ceti.
- KhovanovHomology §7.6 needs KhovanovHomology §7.5, LinkDiagrams §3.4, AlgebraicTopology and GeometricTopology.

The fix would be:

- `*Needs:* §1.1; LinkDiagrams §§1.6, 2.1–2.2, 2.6; …`, with LinkDiagrams §1.5 marked as used by the Check if you wish.
- `*Needs:* §§2.3–2.4, 3.2, 4.1; KhovanovHomology §§7.5–7.6; LinkDiagrams §§2.4–2.5; GeometricTopology §§1.7, 3.1, 3.3.`

## C02 — The description states no order against #7143, which rewrites the same lines of this README in the opposite direction

#7143 (same author, head `bd9167a`) also rewrites this README, KhovanovHomology and SurfacesInFourManifolds. Both heads change the *Needs:* lines of §§3.1, 3.2, 4.2, 4.3 and 4.5. The two changes run in opposite directions:

- **At #7143's head:**
  - the fifteen schemata are stated in KnottedSurfaceMovies §4.1, whose *Needs:* is `§§2.1–2.2, 3.1`;
  - KhovanovHomology §7.5 needs KnottedSurfaceMovies §4.5.
- **At this head:** §§4.1–4.3 and 4.5 each need KhovanovHomology §7.5.

Merged without reconciliation, §4.5 and KhovanovHomology §7.5 would need each other. The description names neither the other pull request nor an order.

A sentence in the description would do, for example:

> "#7143 also changes KhovanovHomology, KnottedSurfaceMovies and SurfacesInFourManifolds and conflicts with this pull request in all three. Whichever merges second is rebased onto the first. If #7143 merges first, KnottedSurfaceMovies §§4.1–4.3 and 4.5 stop citing KhovanovHomology §7.5 for the schemata, and its remaining citations of KhovanovHomology §§1.5–1.6, 7.1, 7.3–7.4, 8.1–8.2 and 8.4–8.6 become LinkDiagrams §§1.5–1.6, 3.1, 3.3–3.4, 2.1–2.2 and 2.4–2.6."

## N01 — The LinkDiagrams supplier contract says "Used in Layers 3 and 4", but Conventions 4 and 5 rest on it too

Conventions 4 and 5 take the slice orientation and the crossing convention from LinkDiagrams, and they are used from Layer 1 on. "Used in Conventions 4–5 and Layers 3 and 4" would be exact.

## Previous findings

The previous report on this folder reviewed #7143 at `a97f99c`, a different pull request, and had no finding. Two of its remarks bear on this head:

- **Its C05** (§3.1's *Needs:* line omits the section of normal forms) is not repaired. The line is rewritten here with LinkDiagrams in place of KhovanovHomology and still omits it: C01 above.
- **Its C04** (no order stated between the two pull requests) holds from this side as well: C02 above.

Its C01–C03 and N01 concern text that only #7143 contains.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| Convention 4, slice orientation (now LinkDiagrams Conventions) | product cylinder `K × [0, 1]`, `(u, v) = (∂_t, v_K)` | `t = 1`: outward `∂_t`, `+K`; `t = 0`: `(−∂_t, v_K)` negative, `−K` / LinkDiagrams: `∂Σ = −L₀ ⊔ L₁` | agrees |
| Convention 5, crossing (now LinkDiagrams §2.1) | over `(1, 0)` at depth 1, under `(0, 1)` at depth 0 | larger depth over, `det = 1 > 0` / LinkDiagrams §2.1 Check: larger `z` over, `det = 1`, positive | agrees |
| §3.1 Check (now LinkDiagrams §1.5) | one crossing, opposite slots joined | `V − E + F = 1 − 2 + 1 = 0`, torus / LinkDiagrams §1.5 first Check: Euler characteristic `0`, not planar | agrees |
| §3.1, Reidemeister events | normal forms used vs *Needs:* | text: LinkDiagrams §2.6 / *Needs:*: §§1.6, 2.1–2.2; §2.6 needs §§2.1–2.5, GT Layer 4: no cycle | C01 |
| §3.2 (now LinkDiagrams §§2.4–2.6) | annulus, core vs double winding; `F ⊂ ℝ²` disc, `E = ∅` | `π₁(A) = ℤ`: classes `1 ≠ 2`, not related / `F × I ⊂ ℝ³`, LinkDiagrams §2.6's setting | agrees |
| §4.1, distant events (now LinkDiagrams §3.4) | clauses of "distant" | disjoint discs; identity outside own disc; other disc in exterior before and after / LinkDiagrams §3.4: same three clauses | agrees |
| §4.2, fifteen moves (KhovanovHomology §7.5) | Graham Thm 1.7; Bar-Natan §8.3 | moves 1–7, 23a, 23b, 25–30: `7 + 2 + 6 = 15` / Types I–III: `5 + 5 + 5 = 15` | agrees |
| §4.2, movie Euler count | text vs *Needs:* | text: KhovanovHomology §7.6 / *Needs:*: KhovanovHomology §7.5 only; §7.6 needs §7.5, LD §3.4: no cycle | C01 |
| §4.3 (now LinkDiagrams §§2.4–2.5) | surface families in `(F × I) × [0, 1]` | Roseman form needs a floor for surface families / LD §2.4: "link or surface embeddings", compact families | agrees |
| §4.5, links in `ℝ³` (now LinkDiagrams §§3.1, 3.3) | inverse chart at `y`; at `y = 0` | `‖2y‖² + (‖y‖² − 1)² = (1 + ‖y‖²)²`; south pole, derivative `½·id` / LD §3.3 Check: same | agrees |
| Direction of supply | Needs lines of LD §§1.5–3.4, KH §§7.5–7.6 | none reaches KnottedSurfaceMovies / dependency check: 0 problems | agrees |
| Against #7143 (head `bd9167a`) | §4.5 ↔ KhovanovHomology §7.5 | there: KH §7.5 needs §4.5 / here: §4.5 needs KH §7.5; combined, a 2-cycle | C02 |
| `morseEulerCount` (unchanged) | `[birth, death]`, `[saddle]`, `[b, s, s, d]`, `[b, s, d]` | `2, −1, 0, 1` by `decide` / `χ`: sphere 2, pants −1, torus 0, `ℝP²` 1 | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Convention 4 | LinkDiagrams Conventions | yes | yes: outward-normal-first, `∂Σ = −L₀ ⊔ L₁`, `(time, link)` | |
| Convention 5 | LinkDiagrams §2.1 | yes | yes: `(x, y, z) ↦ (x, y)`, larger `z` over | |
| 3.1 | LinkDiagrams §1.6 | yes | yes: open models in a disc with ports; finite PL plane carrier | |
| 3.1 | LinkDiagrams §2.1 | yes | yes: plane realizations, polygonal models | |
| 3.1 | LinkDiagrams §2.2 | yes | yes: complement regions, orientation | |
| 3.1 | LinkDiagrams §2.6 (text) | yes | yes: normal forms of the three moves | not on the line (C01) |
| 3.1 | GeometricTopology §§1.1, 1.7 | yes | yes | unchanged items |
| 3.2 | LinkDiagrams §2.4 | yes | yes: finite-jet and multijet floor, Sard, Baire, collar jets | |
| 3.2 | LinkDiagrams §2.5 | yes | yes: extension fixed on open germs, family version | |
| 3.2 | LinkDiagrams §2.6 | yes | yes: one-parameter normal forms, event subdivision | |
| 3.2 | DiagrammaticCoherence §1.3 | yes | yes: jets and generic families with prescribed collars | its text repointed by this PR, subject kept |
| 3.2 | GeometricTopology §§1.7, 3.3 | yes | yes | |
| 4.1 | KhovanovHomology §7.5 | yes | yes: fifteen moves in Jacobsson's numbering, variants, schemata, dictionaries | identical to main but for references |
| 4.1 | LinkDiagrams §3.4 | yes | yes: local and distant events, movies, realization | |
| 4.2 | KhovanovHomology §7.5 | yes | yes: two-parameter codimension estimates, finite determinacy, normal forms | |
| 4.2 | KhovanovHomology §7.6 (text) | yes | yes: `#births − #saddles + #deaths` | not on the line (C01) |
| 4.2 | LinkDiagrams §§2.4–2.5 | yes | yes | |
| 4.2 | GeometricTopology §§1.7, 3.1, 3.3 | yes | yes | |
| 4.3 | KhovanovHomology §7.5 | yes | yes | |
| 4.3 | LinkDiagrams §§2.4–2.5 | yes | yes: surface families included | |
| 4.5 | KhovanovHomology §7.5 | yes | yes | |
| 4.5 | LinkDiagrams §3.1 | yes | yes: collared oriented link cobordisms, boundary-fixed equivalence | |
| 4.5 | LinkDiagrams §3.3 | yes | yes: surfaces in `ℝ³ × [0, 1]` through the affine chart | |

- Moved text: a word diff of KhovanovHomology §§8.1–8.6 on `main` against LinkDiagrams §§2.1–2.6 differs only in section numbers and three phrases. KhovanovHomology §7.5 at this head is `main`'s apart from its references. So every repointed citation reaches the text it reached on `main`.
- Source locators checked against the text: 11.
  - Graham13: §1 (line 87–88, printed p. 3) and Theorem 1.7 (lines 220–222, p. 6).
  - BarNatan05: §8.2 (line 1412) and §8.3 (lines 1481, 1499–1509, Types I–III).
  - Jacobsson04: §3.2 (lines 344–364).
  - ETW18: §4.1, Definitions 4.1–4.2 and Proposition 4.3 (lines 1644–1693).
  - QW21: Definition 4.1 and Lemma 4.2 (lines 1189, 1223–1224).
- Cross-roadmap citations resolved at this head:
  - LinkDiagrams §§1.5, 1.6, 2.1, 2.2, 2.4, 2.5, 2.6, 3.1, 3.3, 3.4 and its Conventions;
  - KhovanovHomology §§7.5, 7.6;
  - DiagrammaticCoherence §1.3;
  - GeometricTopology §§1.1, 1.7, 3.1, 3.3;
  - SurfacesInFourManifolds §§1.1–1.3, 5.1–5.2, 7.1 and Convention 5, which the pull request rewords but does not renumber.

  LinkDiagrams' downstream-consumer entry for this roadmap lists exactly the sections of the new contract. LinkDiagrams arrives with this pull request, so the supplier reaches `main` together with this README.
- Dependency check: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`, with no UPWARD or CYCLE line. None of the roadmaps involved is in the merge order: on `main`, or new in this pull request.
- Record: the four layers keep their ids and subjects. No heading, item or Check is removed. One supplier subsection is added. The README has no section tags.
- Automatic checks: the worker's all passed. A rerun of the gate without the pull request's list of its own folders reports the thirteen files of the nine other folders as outside the folder. The brief names those folders as the pull request's own, so there is nothing to raise.
- Lean: `Suggested.lean` is unchanged. It elaborates with no error and no warning. `#check` gives `MorseEvent.index : MorseEvent → ℕ` and `morseEulerCount : List MorseEvent → ℤ`, as in §2.2. There is no sorried theorem to probe.
- Title and description read against this head: the sentences about this roadmap hold. C02 is what they leave out.

Overlap check: read KhovanovHomology (this head and #7143), LinkDiagrams (this pull request), SurfacesInFourManifolds (`main`, this head, #7143), GlNLinkHomologyFunctoriality (#3771), AnnularKhovanovHomology (#3778) and CerfTheory (`main`).
- Plane diagrams, their movies, the link-cobordism category of `ℝ³ × [0, 1]`, the general-position floor and the ambient extension are owned by LinkDiagrams and cited here.
- The movie theorem in `ℝ³ × [0, 1]` with its schemata is owned by KhovanovHomology §7.5 here, and by this roadmap's §4.1 at #7143 (C02).
- Diagrams on surfaces and the relative movie theorem are owned here; #3771 and #3778 cite §§1.2, 3.1–3.2 and 4.1–4.5, all present with their subjects.
- Nothing else is shared.

Source independence: changed passages only. 6 passages were compared with 3 sources (Graham13 §1 and Theorem 1.7, BarNatan05 §8.3, Jacobsson04 §3.2), and none is shared beyond standard names. The passages are: the new Summary sentences, Convention 4's clause, the route sentences of §§3.2 and 4.2, the owned-elsewhere sentence of the scope, and the LinkDiagrams contract. The largest share is Roseman98, 4 of 20 locators. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 4 is the relative form of the Carter–Saito (1993) movie-move theorem and Roseman's moves (1998), which Jacobsson (2004) and Bar-Natan (2005) use for Khovanov functoriality, Ehrig–Tubbenhauer–Wedrich (2018) for colored link homologies, and Queffelec–Wedrich (2021) in thickened surfaces. Rests on the README's references and on Graham, Bar-Natan, Jacobsson, ETW and QW as read.

Scope: mainstream mathematics — the change adds no target or source; headlines rest on Carter–Saito (J. Knot Theory Ramifications 2, 1993) and Roseman (Banach Center Publ. 42, 1998), in the numberings of Jacobsson (Algebr. Geom. Topol. 4, 2004) and Bar-Natan (Geom. Topol. 9, 2005), both verified from running heads; no source author matches `kim-em`.

## Not verifiable

- Carter–Saito 1993 (paywalled) and Carter–Saito 1998 (monograph): not read. Their locators in §§4.2–4.3 are untouched by the change.
- Roseman 1998: not in the source cache and not read. Its locators in §§4.2–4.3 are untouched.
- Smale 1959: not read. The Check of §4.5 is untouched.
- #7143's head commit is not in this checkout, so no trial merge was run. The conflict was read from the two heads' texts and from the overlap computation.

## Source issues

- none

## For the human reviewers

- #7229 and #7143 (same author) both rewrite the *Needs:* lines of §§3.1–3.2, 4.2–4.3 and 4.5 here, in opposite directions. At #7143's head, KhovanovHomology §7.5 needs §4.5; at this head, §4.5 needs KhovanovHomology §7.5. Which one merges first is undecided.
