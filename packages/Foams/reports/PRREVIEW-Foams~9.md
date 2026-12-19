# Review of Foams (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `992c940`. The change repoints Foams' citations of the finite planar calculus and the plane geometry from KhovanovHomology to the LinkDiagrams roadmap that this pull request adds, and splits the KhovanovHomology row of the supplier table accordingly. Every cited LinkDiagrams section exists and states what Foams uses, with the text KhovanovHomology had at the merge base apart from renumbering; the dependency and section checks report nothing and `Suggested.lean` elaborates. Accepted with no finding; four small corrections (one about untouched text), none blocking, and nothing for a human to decide.

## C01 — The parenthetical "(§§2.1, 2.2 and 2.5)" added to 7.2 names no roadmap, and Foams has sections 2.1, 2.2 and 2.5 of its own

In 7.2 (line 2468) the new sentence ends "controlled smoothing and relative extension (§§2.1, 2.2 and 2.5)". A reader takes a bare section sign as this roadmap's, and Foams' 2.1, 2.2 and 2.5 are the evaluated foam category, zero-label erasure and the change of normalization, not the plane realizations, complement and orientation dictionaries and relative ambient extension of LinkDiagrams §§2.1, 2.2 and 2.5 that are meant. Write "(LinkDiagrams §§2.1, 2.2 and 2.5)".

## C02 — 7.4 now takes its objects from LinkDiagrams §1.8, which neither its *Needs:* line nor the supplier table records

The changed sentence of 7.4 (line 2592) compares "LinkDiagrams §1.8's crossingless planar arc-and-circle models" with the nilvalent disk webs, but the *Needs:* line of 7.4 (line 2644) lists KH1–KH3, 7.2–7.3 and KhovanovHomology only, and the new table row for LinkDiagrams §§1.6 and 1.8 (line 2850) names 0.9, 2.4 and 7.2 but not KH4; at the merge base the one KhovanovHomology row covered both. Nothing is unowned, since 7.4 needs 7.2, whose *Needs:* line has LinkDiagrams Layer 1. An implementer reading 7.4's line alone does not see the input. Add "LinkDiagrams §1.8" to that line and "and the crossingless models of KH4" to the table cell.

## C03 — The repointed *Needs:* lines of 0.9, 2.4 and 7.2 cite whole layers of LinkDiagrams where the supplier table names five sections

The lines now read "LinkDiagrams Layer 1" (0.9, line 533; 2.4, line 987) and "LinkDiagrams Layers 1 and 2" (7.2, line 2528), while the supplier table and LinkDiagrams' own consumer entry for Foams give §§1.6 and 1.8, and §§2.1, 2.2 and 2.5. Read as written, 7.2 waits for all of LinkDiagrams Layer 2, which includes the relative labelled Reidemeister theorem (§2.6), braid closures (§2.7) and the based connected sum (§2.10), none of which Foams uses. The breadth is inherited from the lines on `main`, which cited KhovanovHomology Layer 1 and its geometry layer whole; since the lines are being rewritten, "LinkDiagrams §§1.6 and 1.8" in 0.9 and 2.4, and "LinkDiagrams §§1.6, 1.8, 2.1, 2.2 and 2.5" in 7.2, would say what is used.

## C04 — Untouched text: 7.4, the Layer 7 Dependencies, Scope and ownership (README) and the module docstring of `Suggested.lean` still call KhovanovHomology's layers K2 and K3

The changed table row now reads "KhovanovHomology, Layer 2 and the closed evaluation of §3.7", while 7.4 (lines 2583, 2597–2600, 2612, 2622), its *Needs:* line ("K3’s closed evaluation", line 2644), the Layer 7 Dependencies paragraph ("KhovanovHomology K2/K3’s formal-surface contracts", line 2659), Scope and ownership (lines 2705–2707) and the docstring of `TauCetiRoadmap/Foams/Suggested.lean` keep the former labels. No citation is wrong: KhovanovHomology keeps the anchors `k2-…` and `k3-…` at its Layers 2 and 3. No heading there carries the label, though, so on a *Needs:* line it cannot be matched to a section. A separate pull request could write "KhovanovHomology §§2.5–2.8" and "KhovanovHomology §3.7".

## Verified sound

**Previous review.** The previous report, at this same head, had no finding; its three small corrections stand unrepaired (the head is unchanged) and are C01, C02 and C04 above. C03 is new.

**What was read.** The 15 added lines: the overview sentence (lines 61–63), the *Needs:* lines of 0.9, 2.4 and 7.2, the supplier sentence of 7.2 (lines 2466–2468), one sentence of 7.4 (line 2592), three table rows (lines 2849–2852) and two link definitions (lines 2949–2950). Affected untouched text: 7.4 with its *Needs:* line, the Layer 7 Dependencies, Scope and ownership, and every remaining KhovanovHomology citation. No citation of KhovanovHomology's Layer 1 or geometry layer remains.

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| LinkDiagrams §1.8 local calculus (cited by 0.9, 2.4, 7.2, 7.4) | 4 ports, matchings {12,34} and {23,41} | same matching outside: 2 cycles, 2 circles; the other: one 4-cycle, 1 circle; arcs of one half: 2 both times | Check holds; gives 7.4 its arc-and-circle objects |
| LinkDiagrams §1.6 disc/band models (cited by 7.2, table) | standard trefoil | V=3, E=6, tree of 2 edges, 4 bands; one-vertex count 1−4+5 = 2 and 3−6+5 = 2 | holds |
| LinkDiagrams §2.1 crossing sign (cited by 7.2) | over (1,0) at z=1, under (0,1) at z=0 | det((1,0),(0,1)) = 1; heights exchanged: det((0,1),(1,0)) = −1 | holds |
| LinkDiagrams §2.2 orientation (cited by 7.2) | unit square; subdivide at (1,½) | 0+1+1+0 = 2; reversed −2; det((1,0),(1,½)) + det((1,½),(1,1)) = ½+½ = 1 | holds |
| LinkDiagrams §2.5 relative extension (cited by 7.2) | family constant in t | velocity 0, flow the identity, fixes every germ; suspended field (1,0), time component constant | holds |
| Moved text against KhovanovHomology at the merge base | §§1.6, 1.8 ↔ 1.6, 1.8; §§2.1–2.2 ↔ 8.1–8.2; §2.5 ↔ 8.5 | 29/29, 22/22, 61/61, 26/26 lines; differing lines 1, 2, 4, 2: section numbers and layer pointers only | same statements |
| 2.4 planarity test (seeded; *Needs:* changed) | theta, τ=(aA)(bB)(cC) | ρ=(abc)(ACB): ρτ=(aC)(bA)(cB), F=3, 2−3+3 = 2; ρ=(abc)(ABC): one 6-cycle, F=1, value 0 | holds |
| 7.2 disk operations (seeded; supplier sentence changed) | radial annulus, full Dehn twist | twist fixes both parametrized boundaries pointwise; boundary-fixing classes allowed, so same operation | holds |
| KhovanovHomology §3.7 closed evaluation (table row, used by 7.4) | A=ℤ[X]/X²; sphere, torus, mod 2 | ε(1) = 0; ε(mΔ(1)) = ε(2X) = 2; both 0 mod 2; Layer 7 Examples: 0, 2, persists over ℤ/2 | agree |
| Table row "KhovanovHomology, Layer 2 and §3.7" | KhovanovHomology's consumer entry for Foams | there §§2.5–2.8 and §3.7; here formal category with relations, closed evaluation | agree |
| Overview sentence, lines 61–63 | LinkDiagrams' consumer entry for Foams | there §§1.6, 1.8 and §§2.1, 2.2, 2.5; here planar calculus and plane geometry of disk diagrams | agree |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.9 *Needs:* | LinkDiagrams Layer 1 | yes, §§1.1–1.9 | yes: open models and local calculus (§§1.6, 1.8) | C03 |
| 0.9 *Needs:* | TemperleyLieb Layer 2 | yes, on main, unchanged by the pull request | yes: §2.5 monoidal presentations | unchanged citation |
| 2.4 *Needs:* | LinkDiagrams Layer 1 | yes | yes: disc/band models with boundary cycles as faces (§1.6) | C03 |
| 7.2 text | LinkDiagrams §§1.6 and 1.8 | yes | yes: open models with ports and collars, gluing, exterior closure | — |
| 7.2 text | LinkDiagrams §§2.1, 2.2, 2.5 | yes | yes: realizations and controlled smoothing; complements and boundary orientation; relative ambient extension | C01 |
| 7.2 text and *Needs:* | GeometricTopology 2.2 and 3.3 | yes, headings 2.2 and 3.3 at this head | yes: generalized Schoenflies, isotopy extension | unchanged citation |
| 7.2 *Needs:* | LinkDiagrams Layers 1 and 2 | yes | yes | C03 |
| 7.4 text | LinkDiagrams §1.8 | yes | yes: crossingless resolutions are matchings with isolated circles | C02 |
| 7.4 *Needs:* (untouched) | KhovanovHomology Layer 2, K3 | yes, §§2.5–2.8 and §3.7 | yes | C04 |
| supplier table | KhovanovHomology Layer 2 and §3.7 | yes | yes | — |
| supplier table | LinkDiagrams §§1.6, 1.8; §§2.1, 2.2, 2.5 | yes; both link anchors match the Layer 1 and Layer 2 headings | yes | — |

- Dependency check: `depcheck: 52 roadmaps, 184 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/Foams/Suggested.lean` with `lake env lean`: three warnings, `declaration uses sorry` (lines 36, 65, 115), nothing else. The file is unchanged since the merge base; the 11 elaborated signatures have lost no binder.
- Automatic checks at this head: all passed. The pull request changes nothing outside the ten folders it lists.
- Cross-roadmap citations resolved at this head: 11 (the table above).
- Record: no layer, item or heading removed, retitled or added; no Lean declaration changed.
- Headlines: unchanged; nothing added, so the one-tactic probe and the downstream-use check were not repeated.
- Pull request text: it says Foams' citations of the moved units are repointed to LinkDiagrams and that Foams uses KhovanovHomology for the formal surface category and the closed evaluation; the head agrees.
- Overlap check: read GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology and AnnularKhovanovHomology (open), EquivariantGlNLinkHomology, TwoKacMoodyAlgebras and KnottedSurfaceMovies (main); the third list is empty. Each consumes Foams or its suppliers; the planar calculus and plane geometry have one owner, LinkDiagrams, with KhovanovHomology keeping cross-reference units; nothing shared with Foams. No other open pull request changes Foams.

Source independence: changed passages only; 7 changed passages compared, none cites or paraphrases a source (they name supplier sections); largest share gmw, 22 reference links, the next source 9; no layer added, removed or reordered, so the contents were not compared.

Research link: foam evaluation, state spaces and foam 2-categories are the algebraic input of colored gl(N) link homology and its functoriality (Robert–Wagner 2020; Ehrig–Tubbenhauer–Wedrich 2018) and of the monoidal 2-categories of Goertz–Marino–Wedrich (preprint, 2026). This rests on the README's summary and scope and on the venues read below.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Robert–Wagner, Quantum Topol. 11 (2020) 411–487 (publisher's page); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018) 996–1040, and Bar-Natan, Geom. Topol. 9 (2005) 1443–1499 (arXiv journal references). The Goertz–Marino–Wedrich preprint counts together with these.

## Not verifiable

- The source locators of the seeded targets were not re-read against the texts: the change touches no locator and no statement with one (in 2.4 and 7.2 it changes supplier citations only), and no source manifest is recorded for this roadmap.

## Source issues

- none

## For the human reviewers

- none
