# Review of CongruencesOfTwistedThetaLifts (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `3bbfe1e`. In this folder the change renames the module `Sha_e(O, ν)` of 4.1 (1) from "odd classes" to "odd cocycles" (33 occurrences, the rest is rewrapping) and quotes the new title of IdelicReciprocityCountsAndCyclotomicClassGroups §11.3. I compared every changed word with the diff, recomputed the statements the renamed sentences make (4.1, 4.4, 6.1 (a), 8.6) against §§10.1, 10.7 and 11.3 of that roadmap at this head and GaloisRepresentationsOfUnitaryEigenforms §9.2, read the one source locator in a changed paragraph (Greither, Theorem 3.2) in the text, and read the description against the head. Accepted: no finding and no small correction; two format notes about untouched text, not blocking; the family's scope fact remains for the human reviewers.

## N01 — Untouched text: two source citations in 6.5 and 8.1 give no theorem

In the paragraph "In standard terms" of 6.5 (lines 1536–1537), "(Bellaïche and Chenevier (2009); Urban (2001))" would point a reader to the results meant if it named them: Theorem 1.5.5 of the first (arXiv numbering, BellaicheChenevier2009 line 1462) and Theorem 3.5 of the second (Urban2001 line 1057). The *Origin* of 8.1 (line 1811) would likewise name the theorem of Chenevier and Harris (2013) that gives `R^c ≅ R^∨ ⊗ cyc^{1−n}`.

## N02 — Untouched text: 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

For an abstract group, as in 8.5 (b) (line 2023), this identification is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it would tell an implementer where it comes from.

## Previous review

The previous review read this same head and had no finding and no small correction. Its two format notes concern untouched text (6.5 lines 1536–1537, 8.1 line 1811, 8.5 (b) line 2023); the passages stand as they were, so the notes are kept above as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (1), renamed: `Sha_e(O, ν)`, the odd cocycles | clause by clause against GaloisRepresentationsOfUnitaryEigenforms §9.2 (odd module) and Idelic §10.1 (1); `e = 0` | Four conditions agree in all three texts; at `e = 0` no parity, so `Sha_0` is the unramified homomorphisms, `Hom(Cl(E), O/ℓ^ν)` | agrees; they are cocycles, so the new name is the accurate one |
| 4.1 method: for `ℓ` odd, `e > 0`, the odd cocycles contain one cocycle of each class of their image | coboundary `b(g) = (χ(g)^e − 1)y₀`; `ℓ = 2` | `cyc(g^c) = cyc(g)` gives `b^c = b`; odd gives `b^c = −b`; so `2b = 0`, `b = 0` for `ℓ` odd. For `ℓ = 2`, `b = 2^{ν−1}`-valued coboundaries survive | holds; "`ℓ` odd" needed |
| 4.4 method: even part is an even cocycle, odd part counted by the odd cocycles | `z ± z^c` | `(z + z^c)^c = z + z^c`; `(z − z^c)^c = −(z − z^c)`; `2z` is their sum | holds |
| 6.1 (a), "the odd cocycle bound": `o_D ≤ 2^(4(N_c+t+3)^27)·h_E` bounds `length_O Sha_e(O, ν)` for every `ℓ`, `e < t`, `ν` | against Idelic 10.7 with `N = N_c`; `E = ℚ(√−23)`, `ℓ = 3`, `e = 0` | Same bound, same quantifier order (integer before prime). Example: `Sha_0 ≅ ℤ/3`, length `1 = v_3(h_E) = v_3(3)` | agrees |
| *Needs:* parentheticals of 4.1, 4.4, 6.1, reworded | Idelic §§10.1, 10.7 at head | Unramified off `ℓ`; `I_A` if `e = 0`, `D_A ∩ ker cyc` if `e > 0`; odd if `e ≠ 0`; every `ℓ`, `O`, `e < t`, `ν`: identical | holds |
| 8.6 (c), changed sentence: for `S = ∅` the even cocycles mod coboundaries and the odd cocycles are the two parts of one group | `ℓ` odd, `e > 0` | `Ev/B¹ ≅ H^+` (8.6 (a), (b)); `Sha_e ≅ H^−` (§11.3 (b)); `H = H^+ ⊕ H^−` as `2` is a unit; `c` acts by `(−1)^e[z^c]` | holds |
| 8.6 Check: `z ↦ [z]` not injective on even, injective on odd cocycles | `cyc(G_E) ⊃ 1 + ℓ^{k₀}ℤ_ℓ` | `(1+ℓ^{k₀})^e − 1 ≠ 0` of finite valuation, so a nonzero coboundary for large `ν`; it is even (`b^c = b`) | holds |
| 6.1 *Origin* (sampled): Greither (1992), Theorem 3.2 | source text at the locator | Theorem 3.2 (print p. 469, Greither1992 line 710): main conjecture for odd characters `χ ≠ ω`, `F/ℚ` abelian, `p` unramified in `F` | supports "for large `ℓ` … follows from the main conjecture" |
| 6.5 *Origin* (sampled): Bellaïche–Chenevier, Urban | cached texts | Thm 1.5.5 (line 1462): injection of `Hom(A_{i,j}/A′_{i,j}, A/J)` into an `Ext¹`; Urban Thm 3.5 (line 1057): Selmer length `≥ v_P` of the Eisenstein ideal | supports "adapted from"; no theorem number given (N01) |
| 8.6 *Needs:* quoted titles | Idelic headings at head | §1.4 (line 313) and §11.3 "Odd cocycles, class groups and Selmer groups of classes" (line 2131) match word for word | holds |
| Description: "It changes names only"; five `.lean` files, docstrings only; fifteen headings | word diff of this folder; diff of the family | 33 "class(es)" → "cocycle(s)", 2 "cocycles" dropped in "even and odd cocycles"; 30 heading lines changed (15 headings); 16 files, all in the family | holds |
| Headlines 2.8, 4.3, 6.5, 6.9, 7.3 | `Suggested.lean` at head | No declaration; the docstring names each as not statable with the missing carrier (unitary automorphic forms, `B_max`, cocycle modules) | unchanged |

- Source locators checked against the text: 3 (Greither1992 Theorem 3.2; BellaicheChenevier2009 Theorem 1.5.5; Urban2001 Theorem 3.5). Of the seeded sample, 6.1 and 6.5 fall in changed passages and were read; 1.1, 1.3, 1.4, 2.2, 3.4, 5.2, 6.6, 7.2, 8.1, 8.2, 8.5, 8.8, 8.9 are untouched, do not use `Sha_e` and cite none of §§10.1, 10.7, 11.3. The README flags no locator as unverified.
- Library declarations opened at the pin: 1 (`groupCohomologyIsoExt`, `Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean` line 202).
- Cross-roadmap citations resolved: Idelic §§1.4, 10.1, 10.7, 11.3 at this head; GaloisRepresentationsOfUnitaryEigenforms §9.2 on main (unchanged by this pull request). No cross-roadmap citation of the README is found nowhere.
- Residual uses: no "odd class" remains in the family's READMEs or Lean files at this head.
- Record: the 8 layers of the merge base keep their ids and titles; no heading, item or declaration is removed, retitled or added in this folder.
- Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (no declarations, so no `#check` comparison or one-tactic probe applies).
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists, ShortGRH (index) and IdelicReciprocityCountsAndCyclotomicClassGroups; `Sha_e(O, ν)` is owned by GaloisRepresentationsOfUnitaryEigenforms §9.2 and recalled in Idelic §10.1 and here in 4.1 (1) with both cited; nothing else shared by the change.

Source independence: changed passages only; 13 changed passages compared with 4 sources (BellaicheChenevier2009, Urban2001, Minguez2008, Greither1992), none shared; largest share [ShortProof], a code repository; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

Research link: 6.1 (a) is set against the minus parts of class groups given by the main conjecture (Mazur and Wiles 1984; Greither 1992, Theorem 3.2); 6.5 is an analogue of bounds of congruence ideals by Selmer lengths (Bellaïche and Chenevier 2009; Urban 2001). Rests on README 6.1, 6.5 and the texts read.

## Not verifiable

- Mazur and Wiles (1984), cited beside Greither in the *Origin* of 6.1: paywalled, not read; Greither's Theorem 3.2 was read instead.
- Chenevier and Harris (2013), *Origin* of 8.1: not among the texts held; no change bears on it.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References); the *Origin* lines of the headlines 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, lies outside this review of the change.
