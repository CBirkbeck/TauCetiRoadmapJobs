# Review of StableHomotopyKTheory (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `f141f54`. I checked the move of the comparison with Ω|wS•C|, |wS•C|, |wS•S•C|, … from §6.1 to §6.2 and §6.1's two rewritten sentences against both sections, against Weibel IV 8.4–8.5.5 and against every citation of §6.1 by another roadmap. I also checked the record of layers, the dependency check and the elaboration. Nothing left in §6.1 uses §6.2, the moved statement keeps its content and its source support, and no citation breaks, so there is no finding. Two small corrections (the description lists this roadmap under new sections; in its new place, "the specified shift" could mean either of two shifts) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description lists this roadmap under "New sections (the part that moved)", but the change adds no section here: the comparison moves into the existing §6.2

A reader of the description will look for a new heading in Layer 6 and not find one. The folder adds and removes 0 headings, and §§6.1–6.3 are the same at the merge base and at this head. §6.2 already stated the step the moved bullet stands on: the realised adjoint structure maps |wS⁽ⁿ⁾C|→Ω|wS⁽ⁿ⁺¹⁾C| are weak equivalences for n≥1 (README line 2216). That puts this case in the description's own category "Text moved into an existing section instead of a new one, where that section already stated the same step". The entry could move to that list, for example as "`StableHomotopyKTheory` §6.1 → §6.2: the comparison of the K-theory spectrum with Ω|wS•C|, |wS•C|, |wS•S•C|, …, which stood on §6.2's delooping".

## C02 — In §6.2 the moved bullet's "the specified shift" could mean either of two shifts

The bullet at README line 2220 compares §6.1's spectrum with Ω|wS•C|, |wS•C|, |wS•S•C|, … "using the specified shift and replacement". The only shift §6.2 states is the index shift of the path object, PₙS•C = Sₙ₊₁C "with faces and degeneracies shifted by one" (line 2216). The comparison with that sequence can also be read through §5.1's spectrum shift (sh X)ₙ = X₁₊ₙ: the levelwise Ω sh of the level-fibrant replacement has Ω|wS•C| at level 0 and Ω|wS⁽ⁿ⁺¹⁾C| ≃ |wS⁽ⁿ⁾C| above it. The replacement is clear (GeneralizedCohomology G2.3, on §6.2's *Needs:* line). For the shift, an implementer cannot tell which map is meant. Would name it ("§5.1's shift" or "the path-object shift above"). If it is §5.1's, §5.1 could join §6.2's *Needs:* line, which reaches it now only through §5.4.

## N01 — §6.1's *Needs:* paragraph gains a negation

The sentence "No delooping or replacement comparison is an input" (line 2212) is the kind of sentence this pull request moves out of *Needs:* paragraphs in other roadmaps. It would sit in §6.1's prose, or it could go, since the prose (line 2184) already says that §6.2 constructs these.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §6.1 prose, line 2184: §6.2 builds a Kan replacement and an Ω-model with zero space ≃ Ω\|wS.C\|, and compares the levels with the iterated realisations | §6.2 at this head | Kan replacement positive Ω: line 2218; comparison with Ω\|wS•C\|, \|wS•C\|, …: line 2220; zero space Ω\|wS•C\|: line 2222. All 3 present | true |
| §6.1 *Needs:*, line 2212: no delooping or replacement comparison is an input | §6.1's 3 bullets, K₀ prose, component/K₀ comparison, 13 Checks; one-object category; FinSet* | 0 of these use §6.2. π₁\|wS.C\|≅K₀ follows from π₀X₁ and π₀X₂ (W IV Prop. 8.4 proof). Trivial category: every level is Δ[0] | true |
| Same, the level-zero map | Remark 8.3.2, W IV p. IV.68 | B(wC)→Ω\|wS.C\| is the adjoint of ΣB(wC)⊂\|wS.C\|, with no delooping used | §6.1's "Level zero is nerve(wC)" needs nothing from §6.2 |
| Moved bullet, line 2220: compare §6.1's spectrum with Ω\|wS•C\|, \|wS•C\|, \|wS•S•C\|, … | FinSet*; n=0, 1, 2; the zero category | n=0: π₀ nerve(wFinSet*)=ℕ, π₀Ω\|wS•C\|=K₀=ℤ, so no equivalence (none claimed; agrees with §6.2's Check). n≥1: \|diag N wS⁽ⁿ⁾C\|≅\|wS⁽ⁿ⁾C\|, §2.18. Zero category: point on both sides | true; no equivalence at level 0 is claimed |
| Same, source support and placement | W IV 8.5.4–8.5.5, p. IV.69 | The sequence is an Ω-spectrum "by 8.5.4", the path-object contraction, which is §6.2's relative-S delooping | the move follows the dependency the source uses |
| §6.2 *Needs:* covers the moved bullet | line 2238 | §6.1, §2.18, §2.24, G2.3 (replacement) and §5.4 are listed; §5.1's shift is reached only through §5.4 | covered; C02 |
| §6.1 ↔ §6.2 cycle | *Needs:* ids at this head | §6.1: {G2.2, §2.17, §2.18, M}; §6.2 ∋ §6.1; §6.3 ∋ §6.1, §6.2. Dependency check: 0 problems | single direction |
| Record: the bullet leaving §6.1 | merge base vs head | §6.1 bullets 4→3, §6.2 bullets 2→3, same statement; headings 0 removed or added; 7 layers at both | kept in Layer 6; no id changes subject |
| Citations of §6.1 by other roadmaps | GeneralAlgebraicKTheory at this head and at the heads of #4186, #4355, #4396 | §6.1 cited for `WaldhausenCategory`, S and K₀ (lines 894, 918, 922, 944, 3080); comparison cited as §§6.1–6.2 (3079, 3081); 0 cite §6.1 alone for it | none breaks |
| §6.2 Check π₀(kSpectrum C)≅K₀ and §6.3 (BPQS) | their inputs at this head | The generators-and-relations comparison stays in §6.1. §6.3 *Needs:* lists §6.1 and §6.2 | unaffected |
| Description: "the comparison with the iterated realisations is §6.2's alone"; "no mathematical statement is dropped" | folder diff | 1 bullet moved to §6.2, 0 statements dropped, 0 headings added | true; listed under "New sections" (C01) |

- Previous review (of #3391 at `30bbd1b`): no finding and no outstanding correction, so nothing here needed a repair. Its repaired point, HomotopyTheoryOfCategories at README lines 2758, 2768 and 2786, is untouched here and still present. #3391's head removes it and merges cleanly with this one in this folder.
- Source locators checked against the text: 4, all in W IV, all agreeing with the README's pages: Prop. 8.4 (p. IV.68), Remark 8.3.2 (p. IV.68), Def. 8.5 (p. IV.68) and 8.5.3–8.5.5 (p. IV.69). These are the locators §§6.1–6.2 give for the changed passages.
- Library declarations opened at the pins: none. The change names no declaration, and `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations resolved: 11 GeneralAlgebraicKTheory citations of §6.1 and §§6.1–6.2, read at four heads. GeneralizedCohomology G2.2 and G2.3 were read in the supplier contracts (lines 2825–2826).
- Automatic checks: the worker's run passed. A hand re-run gives 0 for every text check. Dependency check output: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside the 41 folders this pull request owns: the scoped diff stat is empty.
- Elaboration: `lake env lean` on `Suggested.lean` at the pins gives 11 `sorry` warnings and nothing else. The elaborated types of the three Quillen theorems carry both category instances.
- Ownership against open pull requests: checked against the sibling heads listed for GeneralAlgebraicKTheory and GeneralizedCohomology.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology. Nothing is shared with respect to the change. GeneralAlgebraicKTheory cites §§6.1–6.2 as supplier of the iterated-S spectrum comparison. GeneralizedCohomology and AlgebraicTopology state no Waldhausen K-theory (0 occurrences of Waldhausen or wS).

Source independence: changed passages only. 3 passages compared (the §6.1 pointer sentence, the §6.1 *Needs:* sentence and the moved bullet) with 1 source, W IV 8.4–8.5.5. Nothing is shared beyond the sequence Ω|wS.C|, |wS.C|, |wS.S.C|, a formula the mathematics forces. Largest share W IV, 105 of 194 locator paragraphs. Contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap is the homotopy foundation of Quillen–Waldhausen algebraic K-theory: Quillen's Theorems A and B and the plus and S⁻¹S constructions (Quillen 1973), Waldhausen's S-construction and additivity (1985), the Barratt–Priddy–Quillen–Segal theorem (Barratt–Eccles 1974), and Burklund's Eₙ structures on Moore spectra (2022). This rests on the README's overview and references.

## Not verifiable

- Seeded sample targets 1.5, 1.13, 1.17, 1.21, 1.25, 1.26, 2.2, 3.32, 4.7, 4.10, 4.16, 7.5, 7.6, 7.9 and 7.29: they lie in Layers 1–4 and 7, text that is unchanged and that the change does not affect, so their locators were not opened in this review of the change.
- §6.2's locators into Waldhausen 1985 (Lemma 1.4.1, Thm. 1.4.2, Lemma 1.4.3, §1.5) were not opened. The moved bullet's support was checked in W IV 8.5.4–8.5.5 instead.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (it protects other roadmaps from unreviewed edits), when run by hand without the list of the pull request's own folders, flags the 41 files of the 40 other roadmap folders this pull request owns, each reviewed separately. The elaborated-signature lead says four declarations dropped a category instance. In fact the three Quillen theorems keep both instances, printed with elaborated universe names, and `continuousFunctions_projective_free` mentions no category.

## Source issues

- none

## For the human reviewers

- none
