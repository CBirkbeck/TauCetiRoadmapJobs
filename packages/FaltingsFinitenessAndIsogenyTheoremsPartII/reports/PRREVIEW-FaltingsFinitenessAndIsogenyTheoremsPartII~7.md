# Review of FaltingsFinitenessAndIsogenyTheoremsPartII (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `7d85c93`. The folder is the same as at the head the previous review read, so I rechecked the four rewritten slope and tangent-metric contracts and the citations of §2.3, §2.4 and the Layer 2 dependencies against RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §§1.3, 1.7, 2.1, 2.2, 2.4, 3.5 and ArakelovGeometryAndAbelianHeights §3.7 as they stand at this head; the normalizations, signs and scalings agree and the bost95 and gr14 locators in the rewritten lines are right. Accepted with no findings; the two small corrections and the format note of the previous review are not repaired and are repeated, none blocking. Nothing is left for a human to decide.

## C01 — The symmetric-power gap still asks ArakelovGeometryAndAbelianHeights for a bound on μ̂_max, which that roadmap does not define

Not repaired; the passage is unchanged. After this change three of the four slope statements of Bost's argument are taken from SlopesOfHermitianVectorBundles, while the fourth, `gap:hermitian-symmetric-power-slope` (supplier contracts, line 1149, named by the rewritten *Needs* lines of §2.3 at line 290, §2.4 at line 307 and the Layer 2 dependencies at line 436), is still addressed to ArakelovGeometryAndAbelianHeights. That README never defines `μ̂_max`: the symbol does not occur in it, and its new §3.7 gives the tangent bundle and its symmetric powers, not a slope bound. The owner of `μ̂_max` (§2.1) and of symmetric-power bounds (§4.5) is SlopesOfHermitianVectorBundles, which itself builds on ArakelovGeometryAndAbelianHeights, so the addressee could answer the gap only by defining a second `μ̂_max` or by consuming its own consumer.

The requested constant `2 log r` is also sharper than anything this roadmap states: §2.3 and §2.4 carry only unspecified `C_g` and `C_(g,d)`, and Bost's route needs a constant depending on the rank alone (bost95 Proposition A.4, p. 149, bost95 lines 827–828). SlopesOfHermitianVectorBundles §4.5 (b2) gives `log r + (r(r−1)/2)·log 2` for every rank, equal to `2 log r` for `r ≤ 2` and 3.18 against 2.20 at `r = 3`. Either cite §4.5 (b2) in the contract and the three *Needs* lines and drop the gap, or, if the constant of gr14 §6.8 (p. 377) is wanted, address the gap to SlopesOfHermitianVectorBundles §4.5.

## C02 — The description does not say that this roadmap gains a supplier

Not repaired. The description's list of new dependencies between roadmaps names, on the consumer side, only AnticyclotomicLocalUnits and ArithmeticDynamics. At the merge base this README does not cite SlopesOfHermitianVectorBundles; at this head that roadmap supplies §2.3, §2.4 and Layer 2. The description's "Five gaps looked at here are not closed" also omits a sixth that the pull request examines and keeps, `gap:hermitian-symmetric-power-slope` (its edit to the downstream-consumers paragraph of SlopesOfHermitianVectorBundles says why). A sentence that would be right, adjusted to however C01 is settled: "FaltingsFinitenessAndIsogenyTheoremsPartII now takes the maximal slope, the morphism inequality and metric rescaling from RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §§1.3, 1.7, 2.1, 2.2, 2.4, 3.5 (a new supplier, on `main`) and the semistable tangent bundle from ArakelovGeometryAndAbelianHeights §3.7; its gap:hermitian-symmetric-power-slope stays declared, since SlopesOfHermitianVectorBundles 4.5 (b2) gives the constant 2 log r only for r ≤ 2."

## N01 — Untouched text: README, throughout: locators given as extraction line numbers, and library declarations given with file line numbers

The README has some seventy locators of the form "bost95 lines 598–603" (four in the rewritten lines 286 and 290 of §2.3, none added by this change) and 13 library declarations followed by a file line number (for example "`Mathlib/MeasureTheory/Group/GeometryOfNumbers.lean`, line 65" under From Mathlib). A reader cannot resolve the first kind and the second goes stale with the next commit; each already carries the theorem and printed page, or the declaration's name and file, so the line numbers can simply be dropped.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Contract: μ̂_max attained, −h(e)≤μ̂_max, invariant under finite extension (Slopes §2.1, §3.5) | ℤ⊕(ℤ,e^(−c)\|·\|), c>0; e₁, e₂; ideal (1+i) | μ̂_max=c on ℚe₂; −h(e₂)=c≤c, −h(e₁)=0≤c; normalized degree −½ log 2 over ℚ(i) and over a quadratic extension | Agrees with §2.1 and §3.5 |
| Contract: μ̂_min(Ē)≤μ̂_max(F̄)+h(φ), μ̂_min=−μ̂_max(Ē∨) (Slopes §2.4 (a), §2.2, §1.3) | ×2 on Ō_ℚ; identity Ō_ℚ→(ℤ,2\|·\|); Ē=ℤ⊕(ℤ,e^(−c)\|·\|) and its dual | h=log 2+log ½=0: 0≤0; h=log 2: 0≤−log 2+log 2; μ̂_max(Ē∨)=0=−μ̂_min(Ē) | Agrees; finite places needed (else h=log 2 for ×2) |
| Contract: squared norms ×c₀ shift μ̂_max by −½ log c₀ (Slopes §2.1; Arakelov §1.3 law) | trivial line, c₀=4; c₀=2 | norm ×2 is c=−log 2 in the e^(−c) law: degree −log 2=−½ log 4; c₀=2: −½ log 2 | Agrees, sign included |
| Contract: semistable Néron tangent bundle with Riemann metric, isometric base change (Arakelov §3.7) | ℂ/(ℤ+iℤ), L=O([0]), L⁴; degree-two extension | ‖1‖²=1; L⁴: length 2, slope −log 2=−½ log 4; degree and [K′:ℚ] both double | Agrees; §3.7 covers every ample L and g≥0 |
| §2.3 symmetrization sentence (Slopes §§1.7, 2.1) | E, L=O([0]), L⊗[−1]*L=O(2[0]) | Riemann form 2H; ‖γ‖²: 1→2; Δ: 1→2=2¹; tangent slope −½ log 2 by t̄(L²)=t̄(L)(−½ log 2) | Agrees |
| §2.3 h(W) through §3.7 | W=0; rank-b subspace under L→L⁴ | h(0)=0; normalized degree −b log 2, so h rises by b log 2 | Consistent with the section's Checks |
| §2.4 period theorem, Needs rewritten | G=E, L=O([0]), ω≠0, reduction to symmetric L | d: 1→2; q→2q; Δ(G_ω): 1→2, absorbed in C_(g,2^g d) | Reduction valid; every cited section exists |
| Kept gap: μ̂_max(SymⁿĒ)≤n(μ̂_max(Ē)+2 log r) (C01) | n=0; r=1; r=2, 3; Sym³(ℤ³) | 0≤0; equality nμ̂; (b2) constant 1.386, 3.178 against 2 log r 1.386, 2.197; ½ log 6=0.896≤6.59≤9.53 | Gap true and precise; mis-addressed (C01) |

- Source locators checked against the text: 8. bost95 §4.2 remark (p. 130, lines 450–453), §5.1.1 (pp. 132–133), Proposition 5.3 (pp. 134–135, lines 553–567), Lemma 5.4 (pp. 136–137, lines 598–603), §5.3 opening (lines 624–628), Proposition A.4 (p. 149, lines 827–828); gr14 §3.2 (line 607), §6.8 (p. 377, lines 1432–1442). Printed page = file page + 113 for bost95.
- Cross-roadmap citations resolved at this head and on `main`: SlopesOfHermitianVectorBundles §§1.3, 1.7, 2.1, 2.2, 2.4 (a), 3.5, 4.5 (its only difference from `main` is the two consumer paragraphs this pull request rewrites); ArakelovGeometryAndAbelianHeights §§1.3, 3.7 (§3.7 added by this pull request; two source lines added to it since the previous review, no statement changed); SuccessiveMinima 1.5 and AutomorphicBundles B4.2 (kept by that README's B4 = Layer 11 mapping) on `main`.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. SlopesOfHermitianVectorBundles is on `main` and names this roadmap only as a downstream consumer.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 47, 68), nothing else. The diff changes no Lean; the three elaborated signatures lose no binder.
- Automatic checks: all passed; the bare `import Mathlib` note is not raised.
- Record against the merge-base README: no layer or item removed or retitled; the one renamed heading is a supplier-contract heading without a section tag, linked from no other roadmap.
- Previous review: no finding to repair; C01, C02 and N01 stand unrepaired (folder and description unchanged in those places).
- Overlap check: read ArakelovGeometryAndAbelianHeights, SlopesOfHermitianVectorBundles, FaltingsFinitenessAndIsogenyTheorems. Maximal slope, slope inequality and rescaling: owner SlopesOfHermitianVectorBundles §§2.1–2.4, cited. Semistable Hermitian tangent bundle: owner ArakelovGeometryAndAbelianHeights §3.7, cited. Symmetric-power slope bound: owner SlopesOfHermitianVectorBundles §4.5, requested from ArakelovGeometryAndAbelianHeights (C01). FaltingsFinitenessAndIsogenyTheorems shares no slope object.

Source independence: changed passages only; 6 passages compared with 2 sources (bost95, gr14), none shared; largest share mw95, 40 citations by source id; contents not compared (no layer added, removed or reordered).

Research link: Layer 2 is Bost's proof (bost95, 1996) of the Masser–Wüstholz period theorem; later layers are the Masser–Wüstholz isogeny and endomorphism estimates (mw93-isog-preprint, mw94-preprint, mw95), used by Richard–Yafaev (ry25, 2025) through the uniform integral Tate bounds of Layers 7–8. Rests on the README's summary and references.

## Not verifiable

- mw93-periods and mw95-refine (waived), igusa and fw84 (uncertified): no changed passage adds a locator into them.
- The Gaudron–Rémond paper on slopes of tensor powers that gr14 §6.8 cites for the constant 2 log g was not read; C01 rests only on bost95 Proposition A.4 and SlopesOfHermitianVectorBundles §4.5.
- The seeded sample targets all lie in untouched text the change does not affect and were not re-read this round.

Automatic checks set aside as false positives: the overlap report that SuccessiveMinima §1.5 is defined only by an open revision (on `main`, 1.5 is a numbered item of Layer 1 without its own heading, so the citation resolves); the citation report that AutomorphicBundles has no B4.2 (that README maps B4 to Layer 11, so the old id is kept).

## Source issues

- none

## For the human reviewers

- none
