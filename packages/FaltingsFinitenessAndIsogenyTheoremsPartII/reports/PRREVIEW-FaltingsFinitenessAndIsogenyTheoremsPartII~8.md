# Review of FaltingsFinitenessAndIsogenyTheoremsPartII (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `efa4dca`. The symmetric-power slope bound is now taken from RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §4.5 (b2) with the quotient norms of its §1.3a, stated with that section's constant, and the gap formerly addressed to ArakelovGeometryAndAbelianHeights is gone from the contract and from the three lines that named it; the description now states the new supplier. Accepted with no findings and no small corrections; one format note is repeated, not blocking. Nothing is left for a human to decide.

## N01 — Untouched text: locators given as extraction line numbers, and library declarations given with file line numbers

Not repaired. Fifteen paragraphs of the README still carry locators of the form "bost95 lines 553–567" (one of them in the rewritten *Needs* line of §2.3, not added by this change), and 13 library declarations are followed by a file line number (for example "`Mathlib/Analysis/Matrix/Normed.lean`, line 657" under From Mathlib). A reader cannot resolve the first kind and the second goes stale with the next commit; each already carries the theorem and printed page, or the declaration's name and file, so the line numbers can simply be dropped.

## Previous findings

The previous report had no finding (R); its two small corrections and its format note are accounted for.

- C01 — repaired: the contract reads "SlopesOfHermitianVectorBundles §4.5 (b2) gives … μ̂_max(SymⁿĒ)≤n(μ̂_max(Ē)+log r+(r(r−1)/2)log 2)"; §2.3, §2.4 and the Layer 2 dependencies cite §§1.3a and 4.5; no gap remains.
- C02 — repaired: the description says the roadmap "closes five slope and tangent-metric gaps and gains a supplier", names SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.5, 4.5 and explains the constant.
- N01 — not repaired: repeated above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Contract: μ̂_max(SymⁿĒ)≤n(μ̂_max(Ē)+log r+(r(r−1)/2)log 2) (Slopes §4.5 (b2), norms of §1.3a) | n=0; r=1; r=2; r=3; Sym²(ℤ², standard metric) | 0≤0; constant 0, equality nμ̂ on lines; 1.386=2 log 2; 3.178 against 2 log 3=2.197; line e₁e₂ has ‖·‖²=½, slope ½ log 2=0.347≤2·1.386=2.77 | Agrees with §4.5 (b2) verbatim; a positive constant is needed (0.347>0) |
| "equals 2 log r for r≤2" (contract, line 1149) | r=1, 2, 3 | 0=0; log 2+log 2=2 log 2; log 3+3 log 2≠2 log 3 | True; same sentence in §4.5 (b2) |
| §2.3 and §2.4 *Needs*, Layer 2 dependencies: §§1.3a, 4.5 added, symmetric-power gap dropped | sections opened at this head | §1.3a "Symmetric powers" (quotient metrics, Sym⁰=Ō_K, Sym¹=Ē); §4.5 "Symmetric powers" (a), (b1), (b2), stated for nonzero Ē, n≥0 | Citations resolve; hypotheses (r≥1, n≥0) match |
| From Mathlib: `Submodule.IsFullLattice` "finite integral generation and full rational span" | definition at the pin | `IsFullLattice` extends `IsLattice` (fields `fg`, `linearIndepOn`) with `span_eq_top`; `IsLattice` alone is declared not full | Renaming is the correct one |

The rows of the previous review for untouched statements stand as in the previous review, of `efa4dca`.

- Source locators checked against the text: 1 in the changed passages, bost95 Proposition A.4, p. 149 (bost95 lines 827–828, read in the previous round; the constant there depends on the rank only).
- Library declarations opened at the pin: `Submodule.IsLattice` (`Mathlib/Algebra/Module/Lattice/Basic.lean`), `Submodule.IsFullLattice` (`Mathlib/Algebra/Module/Lattice/Full.lean`). `Suggested.lean` uses neither.
- Cross-roadmap citations resolved at this head: SlopesOfHermitianVectorBundles §1.3a, §4.5 (b2); its overview and Downstream consumers paragraph, rewritten by this pull request, say the same as the contract. No README in the tree still names the dropped gap.
- Dependency check: `depcheck: 34 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 47, 68), nothing else. The diff changes no Lean.
- Automatic checks: all passed; the bare `import Mathlib` note is not raised.
- Record against the merge-base README: no layer or item removed or retitled (8 layers, none missing).
- Overlap check: read ArakelovGeometryAndAbelianHeights, SlopesOfHermitianVectorBundles, FaltingsFinitenessAndIsogenyTheorems. Maximal slope, slope inequality, rescaling and the symmetric-power slope bound: owner SlopesOfHermitianVectorBundles §§2.1–2.4, 4.5, cited. Semistable Hermitian tangent bundle: owner ArakelovGeometryAndAbelianHeights §3.7, cited. FaltingsFinitenessAndIsogenyTheorems shares no slope object.

Source independence: changed passages only; 2 passages compared with 1 source (bost95), none shared; largest share mw95, 40 citations by source id; contents not compared (no layer added, removed or reordered).

Research link: Layer 2 is Bost's proof (bost95, 1996) of the Masser–Wüstholz period theorem; later layers are the Masser–Wüstholz isogeny and endomorphism estimates (mw93-isog-preprint, mw94-preprint, mw95), used by Richard–Yafaev (ry25, 2025) through the uniform integral Tate bounds of Layers 7–8. Rests on the README's summary and references.

## Not verifiable

- mw93-periods and mw95-refine (waived), igusa and fw84 (uncertified): no changed passage adds a locator into them.
- The seeded sample targets all lie in untouched text the change does not affect and were not re-read this round.

Automatic checks set aside as false positives: the overlap report that SuccessiveMinima §1.5 is defined only by an open revision (on `main`, 1.5 is a numbered item of Layer 1 without its own heading, so the citation resolves); the citation report that AutomorphicBundles has no B4.2 (that README maps B4 to Layer 11, so the old id is kept); the report that the name `ScalarFourierJacobi.torsorDescription` is found nowhere (it is the name AutomorphicBundles' README gives its own target B5.1a, cited here as that supplier's).

## Source issues

- none

## For the human reviewers

- none
