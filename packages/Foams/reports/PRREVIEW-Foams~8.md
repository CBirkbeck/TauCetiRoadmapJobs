# Review of Foams (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `992c940`. The change repoints Foams' citations of the planar calculus and plane geometry from KhovanovHomology to the new LinkDiagrams roadmap, and rewrites the KhovanovHomology row of the supplier table. Each cited LinkDiagrams section exists, states what Foams uses, and matches the KhovanovHomology section it replaces word for word apart from renumbering. The dependency check shows no upward or cyclic edge, and `Suggested.lean` elaborates. Accepted with no findings: there are three small corrections (one is about untouched text) and nothing for a human to decide.

## C01 — The new parenthetical "(§§2.1, 2.2 and 2.5)" in 7.2 names no roadmap, and Foams has its own §§2.1, 2.2 and 2.5

A reader of 7.2 (line 2468) who sees "controlled smoothing and relative extension (§§2.1, 2.2 and 2.5)" will look up Foams' own sections of those numbers, which are the evaluated foam category, zero-label erasure and the change of normalization, not the plane realizations, complement dictionaries and relative ambient extension that LinkDiagrams states in its §§2.1, 2.2 and 2.5. Writing "(LinkDiagrams §§2.1, 2.2 and 2.5)" makes the reference unambiguous.

## C02 — 7.4 now takes its objects from LinkDiagrams §1.8, but neither its *Needs:* line nor the supplier table records that

The changed sentence of 7.4 (line 2592) compares "LinkDiagrams §1.8's crossingless planar arc-and-circle models" with the nilvalent disk webs. However, 7.4's *Needs:* line (line 2644) lists only KH1–KH3, 7.2–7.3 and KhovanovHomology, and the new LinkDiagrams §§1.6 and 1.8 row of the supplier table (line 2850) lists 0.9, 2.4 and 7.2 but not KH4. Before the change, the single row that carried the planar calculus also listed KH4. Nothing is unowned: KhovanovHomology §2.5 takes its objects from LinkDiagrams §1.8, so the edge holds transitively. But someone reading 7.4's *Needs:* line does not see the input. Add "LinkDiagrams §1.8" to the Statement part of that line, and "and the crossingless models of KH4" to the table cell.

## C03 — Untouched text: 7.4, the Layer 7 Dependencies, Scope and ownership, and the `Suggested.lean` docstring still use the labels K2 and K3 for KhovanovHomology's layers

The changed supplier table row now reads "KhovanovHomology, Layer 2 and the closed evaluation of §3.7". The untouched text of 7.4 (lines 2583, 2597–2600, 2612, 2622), its *Needs:* line ("K3’s closed evaluation", line 2644), the Layer 7 Dependencies paragraph ("KhovanovHomology K2/K3’s formal-surface contracts", line 2659), Scope and ownership (lines 2705–2707) and the module docstring of `TauCetiRoadmap/Foams/Suggested.lean` still use the former labels. KhovanovHomology's build guide maps K2 and K3 to its Layers 2 and 3, so no citation is wrong. On a *Needs:* line and in a Dependencies paragraph, though, the label is a shorthand that the repository's tools cannot resolve to a section. A separate pull request could write "KhovanovHomology §2.5" (or Layer 2) and "KhovanovHomology §3.7" in these places.

## Verified sound

**Previous review.** The previous report (at an earlier head) had no findings, so there was nothing to repair.

**Scope of this pass.** The 15 added lines are the overview sentence (lines 61–63), the *Needs:* lines of 0.9 (line 533) and 2.4 (line 987), the supplier sentence and *Needs:* line of 7.2 (lines 2466–2468, 2528), one sentence of 7.4 (line 2592), three rows of the supplier table (lines 2849–2852), and two link definitions (lines 2949–2950). Affected untouched text that was also read: 7.4 in full with its *Needs:* line, the Layer 0, 2 and 7 Dependencies paragraphs, Scope and ownership, the `[khovanov]` link, and every remaining KhovanovHomology citation (lines 59, 2583–2659, 2705–2707). No K1 or G citation remains.

| Statement (section) | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| LinkDiagrams §1.8 local calculus, cited by 0.9, 2.4, 7.2, 7.4 | 4 ports; matchings {12,34}, {23,41} | Same matching outside: cycles (12)(34), 2 circles. Other matching: one 4-cycle, 1 circle. Arc count: 2 in both cases | the Check holds; supports 7.4's arc-and-circle models |
| LinkDiagrams §1.6 open models, cited by 7.2 and the table | standard trefoil | V=3, E=6, F=5: 3−6+5=2; tree with 2 edges leaves 4 bands and 5 boundary cycles | holds |
| LinkDiagrams §2.1 crossing sign and controlled smoothing, cited by 7.2 | over (1,0) at z=1, under (0,1) at z=0 | det = 1, positive; heights swapped: det((0,1),(1,0)) = −1 | holds |
| LinkDiagrams §2.2 boundary orientation, cited by 7.2 | unit square; subdivide at (1,½) | 0+1+1+0 = 2; reversed −2; ½+½ = 1 replaces 1 | holds |
| LinkDiagrams §2.5 relative extension, cited by 7.2 | family constant in t | velocity 0, so the flow is the identity and fixes every germ; suspended field (1,0) preserves evolution time | holds |
| Moved text, LinkDiagrams §§1.6, 1.8, 2.1–2.5 against KhovanovHomology §§1.6, 1.8, 8.1–8.5 on main | line diff | 3 changed lines in §§1.6–1.8 and 17 in §§2.1–2.5; all are renumbering or consumer names | no change in statement |
| KhovanovHomology §2.7 grading, used by 7.4 | r=2 identity; r=2 saddle; r=0 birth | χ−r = 2−2 = 0; 1−2 = −1; 1−0 = 1. 7.4 Check: identity degree 0, birth 1 | agree |
| KhovanovHomology §3.7 closed evaluation, used by 7.4 | sphere; torus; characteristic 2 | ε(η(1)) = ε(1) = 0; ε(mΔ(1)) = ε(2X) = 2; both 0 mod 2. 7.4 Check: 0, 2, 0 | agree |
| Table row "KhovanovHomology, Layer 2 and §3.7" | KhovanovHomology consumer entry for Foams | §§2.5–2.8 and §3.7 there; formal category and closed evaluation here; anchor `k2-…` kept at its Layer 2 | agree |
| Overview sentence (lines 61–63) | LinkDiagrams consumer entry for Foams | §§1.6, 1.8 and §§2.1, 2.2, 2.5 there; "finite planar calculus and plane geometry" here | agree |
| 2.4 compatibly planar test (seeded; *Needs:* changed) | theta, τ=(aA)(bB)(cC) | ρ=(abc)(ACB): ρτ = (aC)(bA)(cB), F=3, 2−3+3 = 2. ρ=(abc)(ABC): one 6-cycle, F=1, value 0 | holds |
| 7.2 disk operations (seeded; supplier sentence changed) | radial annulus and its full Dehn twist | twist fixes both parametrized boundaries pointwise; boundary-fixing mapping classes allowed, so same operation and identity functor | holds; GeometricTopology §§2.2 and 3.3 unchanged by the pull request |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.9 *Needs:* | LinkDiagrams Layer 1 | yes, §§1.1–1.9 | yes: open models and local calculus (§§1.6, 1.8) | — |
| 0.9 *Needs:* | TemperleyLieb Layer 2 | yes, on main, §§2.1–2.7; this pull request leaves it unchanged | yes: §2.5 presents strict monoidal categories by generating objects (a type), generating morphisms and relations, with strong monoidal functors out given by interpretations | citation at the merge base; unchanged |
| 2.4 *Needs:* | LinkDiagrams Layer 1 | yes | yes: disc/band models whose boundary cycles are faces (§1.6) | — |
| 7.2 text | LinkDiagrams §§1.6 and 1.8 | yes | yes: disc models with ports and collars; gluing and exterior closure | — |
| 7.2 text | LinkDiagrams §§2.1, 2.2, 2.5 | yes | yes: realizations and controlled smoothing; complements and boundary orientation; relative ambient extension | C01 |
| 7.2 *Needs:* | LinkDiagrams Layers 1 and 2 | yes | yes | — |
| 7.4 text | LinkDiagrams §1.8 | yes | yes: crossingless resolutions are matchings plus isolated circles, the objects of KhovanovHomology §2.5 | C02 |
| 7.4 *Needs:* (untouched) | KhovanovHomology Layer 2, K3 | yes, §§2.5–2.8 and §3.7 | yes | C03 |
| supplier table | KhovanovHomology Layer 2 and §3.7 | yes | yes: formal category modulo S, T, 4Tu; closed evaluation killing them | — |
| supplier table | LinkDiagrams §§1.6, 1.8 and §§2.1, 2.2, 2.5 | yes; both anchors match the headings | yes | — |

- Dependency check: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line. LinkDiagrams reaches main with this pull request, and no other open pull request adds it.
- Elaboration with `lake env lean` of `TauCetiRoadmap/Foams/Suggested.lean`: three warnings, `declaration uses sorry`, at lines 36, 65 and 115. The file is unchanged since the merge base, and the 11 elaborated signatures have lost no binder.
- Automatic checks at this head: all passed. The pull request's other changes outside the listed folders are empty.
- Cross-roadmap citations resolved: 10 (the table above) against this head. KhovanovHomology's anchors `k2-…`, `k3-…` and `g-…` are kept there.
- Layers at the merge base against the head: no layer, item or heading removed or retitled; only citations changed.
- Headlines: unchanged. Frobenius reconstruction (0.8), graded freeness (2.8) and the circle Schur basis (2.11) are stated. The docstring names the unstatable ones (evaluation, planar reconstruction, the 2-categories, spanning, the canopolis, KH1–KH4) and what each lacks.
- Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology and KhovanovArcAlgebras at their open heads, and EquivariantGlNLinkHomology, KnottedSurfaceMovies and TwoKacMoodyAlgebras on main. Each consumes Foams; none owns the planar calculus or plane geometry, which LinkDiagrams owns. Nothing shared. The other open pull request that changes Foams merges cleanly with this one.

Source independence: changed passages only. Seven changed passages were compared; none cites, paraphrases or reuses a source (they name supplier sections only). Largest share: gmw, 22 of 79 source links. No layer was added, removed or reordered, so the contents were not compared again.

Research link: foam evaluation, state spaces and foam 2-categories are the algebraic input of colored gl(N) link homology and its functoriality (Robert–Wagner 2020; Ehrig–Tubbenhauer–Wedrich 2018) and of the monoidal 2-categories of Goertz–Marino–Wedrich (preprint, 2026). This rests on the README's summary and scope and on the venues read below.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Robert–Wagner, Quantum Topol. 11 (2020) 411–487 (publisher's page); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018) 996–1040, and Bar-Natan, Geom. Topol. 9 (2005) 1443–1499 (arXiv journal references). The Goertz–Marino–Wedrich preprint counts together with these.

## Not verifiable

- The source locators of the seeded targets, including those of 2.4 and 7.2, were not re-read against the texts. The changed lines in those sections are supplier citations only, the locators are untouched, and the board holds no source manifest for this roadmap.

## Source issues

- none

## For the human reviewers

- none
