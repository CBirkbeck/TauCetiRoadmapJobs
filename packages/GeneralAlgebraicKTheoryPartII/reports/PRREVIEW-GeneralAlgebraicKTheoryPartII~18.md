# Review of GeneralAlgebraicKTheoryPartII (pull request #5314 at 6874ec7)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `c153c4a`, so this round read the pull request's title and description against this head. Every sentence they make about this folder agrees with the head: the counts in the title and the bullets, the six units of EllipticCohomology cited here, the two declarations kept, the two inputs §6.3 states itself, and the conflict with #4629. No finding. Two small corrections (the fifteen supplier gaps inherited from `main`; three entries of §6.3's Needs line that the description's list of what it gains leaves out) and one format note, none blocking; the humans are asked only to note that the source with the largest share of the locators could not be read.

## C01 — Untouched text: the README keeps fifteen supplier gaps inherited from `main`

README, the Needs lines of Layers 2, 3, 4, 6, 7 and 9, §8.6 and the subsections of `## Exact supplier contracts`. The fifteen tokens were on `main` and this pull request leaves them as they were (it closes six others); the description says so for the two a reader would ask about, the level-three Galois extension and the spectral affineness statement. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier, or in this roadmap when the supplier cannot own it, and cite that section.

## C02 — The description's list of what §6.3's Needs line gains leaves out three entries

The note "Two inputs that GeneralAlgebraicKTheoryPartII §6.3 now states itself" says: "§6.3's Needs line gains §4.19, BordismFormalGroups F6.4 and §§4.4 and 4.24". Against `main` the line (README line 1662) also gains BordismFormalGroups F1.5 (heights, height ideals and Lazard's classification), F2.1 (the formal group of a complex orientation), and Mathlib `HenselianLocalRing` and `IsSepClosed`; the last two are also added to Layer 6's Dependencies and to *From Mathlib*. A reader who takes the sentence as the full list would not look for them. It would be enough to add "and BordismFormalGroups F1.5 and F2.1 and Mathlib's `HenselianLocalRing` and `IsSepClosed`, for the two inputs" to that sentence. Both Mathlib classes are at the pin (`Mathlib/RingTheory/Henselian.lean`, `Mathlib/FieldTheory/IsSepClosed.lean`).

## N01 — Untouched text: the README's locators carry line numbers of text extractions

README throughout, 136 lines (for example "(bsy line 389, Proposition 2.2, p.10; …)" in §6.1a). "<source id> line N" points into a file readers do not have; each such locator also gives the theorem and the page, so dropping "line N" loses nothing.

## Previous findings

- The previous report (at `c153c4a`) had no finding (R); its other remarks:
- C01 (fifteen inherited supplier gaps) — not repaired: untouched text, fifteen distinct tokens at this head; C01 above.
- C02 (the description quoted two Needs entries in wording they no longer have) — repaired: the description now says "the entry for the whole of EllipticCohomology's Layer 2 (E2), "with the all-height extension in the supplier contract", is dropped", which is the entry `main` has.
- N01 (line numbers of extractions in locators) — not repaired: untouched text; N01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Title "Close 17 declared supplier gaps"; description "15 gap declarations become ordinary citations: 12 of the new units, 1 …, 2 …", "5 consumer roadmaps" | distinct gap slugs per folder, merge base `66d1f26` against head | This folder 21→15 (6); ChromaticHomotopyTheory 4→0 (2 cited, 2 stated in §5.0); InverseGalois…PartII 8→4 (4); HermitianKTheory… 1→0; IndexTheory 2→0. 6+2+4=12; 12+1+2=15; 15+2=17 | agrees |
| Description: "19 new units in 5 supplier roadmaps"; table row "EllipticCohomology … GeneralAlgebraicKTheoryPartII (all six)" | the table's rows; the six slugs gone from this folder | 7+2+6+2+2=19. Six slugs: all-height realization (E2 item 6), supersingular at 3 (E3 item 1), units and lines, Thom colimit, multiplicative Thom (E5 items 1–3), supersingular at 2 (E6 item 1) | agrees |
| Description: this roadmap "keeps its own declaration of the affineness statement" and `elliptic-level-three-galois` is not closed | README supplier contracts | both "must provide" paragraphs stand (README lines 2451, 2457); ChromaticHomotopyTheory cites this roadmap (its §§4.2–5.5, 1.3), so §5.0 or §5.1 there cannot be cited from here | agrees |
| §6.3, Lubin–Tate mapping property (the description's "mapping property … (Lurie, Theorem 5.0.2(ii))", "each with a Check") | n=1, k=𝔽_p, Ĝ_m, R=KU_p^∧; R=0; pairs over π₀R instead of π₀R/I_n | Pairs (f,α): Aut(Ĝ_m/𝔽_p)=ℤ_p^×, the Adams operations ψ^a. R=0: one pair, one map. Over π₀R=ℤ_p: no ring map 𝔽_p→ℤ_p, zero pairs, wrong | statement and Check agree; the quotient by I_n is needed |
| §6.3, uniqueness of exact-height-n laws over strictly henselian local rings | 𝔽_p (not strictly henselian); 𝔽̄_p[[u]] with v₁=u, v₂=1 | Forms of Ĝ_m over 𝔽_p: classes of H¹(ℤ̂, ℤ_p^×)≠1, so not unique. v₁=u is no unit; an isomorphism scales v₁ by b^(1−p), a unit; so not ≅ Ĝ_m (v₁=1) | both hypotheses needed, as the Check says |
| Description: §6.3's Needs "gains §4.19, BordismFormalGroups F6.4 and §§4.4 and 4.24", Layer 6 Dependencies "gain F6.4" | README lines 1662 and 1739 against the merge base | all four present and absent at the base; also new: F1.5, F2.1, `HenselianLocalRing`, `IsSepClosed` | true, incomplete: C02 |
| Description: ChromaticHomotopyTheory's "§8.8" is this README's §8.6 | the table of former numbers, README line 31 | row "§8.8 → §8.6"; "### 8.6 Supersingular fixed-point description" at line 2082; ChromaticHomotopyTheory line 436 says "its §8.6" | agrees |
| Description: §§4.31–4.32 apply E5 item 3 to `E_1` and `E_2`; StableHomotopyKTheory §5.13 constructs the little-cubes operads | README lines 1049, 1067; StableHomotopyKTheory §5.13 | §4.31: Thom E₂-ring HF_p of a double-loop map; §4.32: Thom E₁-rings y(m). §5.13 constructs the little-n-cubes operad; §4.31's Needs has StableHomotopyKTheory Layers 3–7 | agrees |
| Description: ChromaticHomotopyTheory Layer 5 cites "GeneralAlgebraicKTheoryPartII §1.3 for the stable Schwede–Shipley comparison" | README heading | "### 1.3 Additive and stable Schwede–Shipley comparison" (line 134) | resolves |

The rows for untouched statements stand as in the previous review, of `c153c4a`. No section of the folder changed, so the table of supplier citations of that review stands with it and has no new row.

- Changed passages in the folder: none (0 lines since `c153c4a`). Against the merge base the folder differs by 63 lines of the README, as the previous review read them; headings 0 removed, 0 added; ten layers kept with their titles; Lean declarations unchanged.
- The pull request's text: title and whole description read (also the part after the Notes on InverseGaloisAndArithmeticFundamentalGroupsPartII); nine claims about this folder recomputed, the rows above; one incomplete (C02), none contradicted.
- Changed outside the folder since `c153c4a`: `TauCetiRoadmap/GeometricTopology/README.md`, 5 lines, one of the pull request's own folders with a review of its own; this README does not name GeometricTopology. The description states both changes (the Kirby–Siebenmann ownership and the `+t` Check; `t(t⁻¹ − t) = 1 − t²`). The three-dot diff against `main` with the ten folders excluded is empty.
- Cross-roadmap citations resolved this round: 4 (this README's §1.3 and §8.6 as ChromaticHomotopyTheory cites them; StableHomotopyKTheory §5.13; EllipticCohomology Layer 2 item 6 at its line 705). Library declarations opened: 2 (`HenselianLocalRing`, `Mathlib/RingTheory/Henselian.lean`; `IsSepClosed`, `Mathlib/FieldTheory/IsSepClosed.lean`).
- Seeded sample: all fifteen targets lie in untouched text and were not reread; no source locator was opened this round.
- Automatic checks: every check of the worker passed at this head. Dependency check, my run: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`.
- Elaboration: `lake env lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else; `Suggested.lean` is unchanged, so the earlier `#check` comparison and one-tactic probe stand. The three names reported as found nowhere (README line 1008) are declared at lines 137, 157 and 175. Downstream-use check: not run (incremental).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared beyond what is cited. Formal-group, Brown–Peterson and chromatic localization layers: BordismFormalGroups, cited. Faithful TMF[1/3]→TMF(3): ChromaticHomotopyTheory §5.1, downstream, so the contract stays. No cited id is dropped by an open pull request. #4629 conflicts with this head in this README; the description names it, with the rule that whichever merges second is rebased on the first. #5417 merges cleanly.

Source independence: changed passages only. No passage of the folder changed, so none was compared this round; the comparisons of the earlier reviews stand. Largest share: lmmt, not readable (settled as uncertified). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024), the redshift lower bounds of Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent results of Clausen–Mathew–Naumann–Noel (2020, 2024). This rests on the README's overview and §§4.46, 5.5, 6.3–6.5, and on yuan §4, which an earlier review read.

## Not verifiable

- The fifteen seeded targets lie in untouched text and were not reread this round.
- The description's count "of the 33 requests, 10 are not closed" spans all ten folders; only the row of its table about this folder was checked.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators and is cited by locator only (settled as uncertified). The wording and arrangement checks could not compare the roadmap with it.
