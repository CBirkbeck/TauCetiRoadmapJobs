# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 6 lines changed since `619b15a`: the sentence of 1.2 on killing polynomials now says what 4.1 needs, and the previous review's question about it is answered by an instance computed here. The title and description were read against this head and against the folder's change from main (313 lines); no sentence about this roadmap is contradicted. No finding. There is one small correction (the description states no order with #4629, whose head conflicts with this one in this README) and one format note carried over, neither blocking. Two facts are listed for the human reviewers.

## C01 — The description does not say how this pull request is ordered against #4629, whose head conflicts with it in this README

A reader of either pull request cannot tell which is rebased on which, and whoever merges second must redo the other's edits on rewritten lines. A trial merge of this head with the head of #4629 ("Divide the remaining large layers into sections", `3a74110`) conflicts in `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/README.md` (and in the READMEs of CrystallineRepresentationsAndKisinModules and IdelicReciprocityCountsAndCyclotomicClassGroups). In this README, #4629 changes only the spelling of citations of AutomorphicGaloisRepresentationsPartII (22 lines against main, for example `AG2.0` to `§AG2.0.8` on the *Needs* line of 10.2), on lines this pull request rewrites (the same *Needs* line loses `10.1` here; the derivation after 7.3 moves to 10.4). The description names neither #4629 nor an order.

One sentence in the description would settle it, for example: "This pull request conflicts with #4629 in the READMEs of CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms and IdelicReciprocityCountsAndCyclotomicClassGroups; the one that merges second is rebased on the other, and the section ids of #4629 are applied again to the lines rewritten here." No file of the folder changes.

## N01 — 8.4 reads `TauCeti.inertiaKummerCharacter` "for the local field `E_w` with algebraic closure `ℚ̄_p`", but the declaration takes values in `AlgebraicClosure K`

Carried over unchanged (line 1550). The declaration is `inertiaSubgroup K →* rootsOfUnity m (AlgebraicClosure K)` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`). A clause saying that the value is transported along an `E_w`-isomorphism `ℚ̄_p ≅ AlgebraicClosure E_w`, on which it does not depend (it is `σ(α)/α`), would tell an implementer what to formalise.

## Previous findings

- none: the previous report (of `619b15a`) had no finding (no R01).
- Its C01 — repaired: "a monic polynomial of degree `n` that kills `r(s)` is forced to be the characteristic polynomial of `r(s)` only where `r(s)` is non-derogatory" (1.2, lines 206–207), the wording suggested.
- Its N01 — not repaired: "(`TauCeti.inertiaKummerCharacter`, for the local field `E_w` with algebraic closure `ℚ̄_p`)" (8.4, lines 1549–1550); written again above as N01.
- Its question for the author (is `r(s)` derogatory at infinitely many places under the hypotheses of 4.1?) is answered by the second row of the table; it is not asked again.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
|---|---|---|---|---|
| 1.2, *In standard terms*, changed sentence: killing forces the charpoly only at non-derogatory `r(s)` | `I₂`; `[[1,1],[0,1]]`; general `n` | `I₂`: `(X−1)²` and `(X−1)(X−2)` both kill, minpoly degree 1; unipotent block: minpoly `(X−1)²`, only degree-2 monic killer | true both ways: forced iff minpoly has degree `n` | none |
| 1.2, same sentence: "need not hold at all but finitely many places" | `E` CM, `r = ψ ⊕ ψ^c`, `ψ ≠ ψ^c`, `w = cw` | `ψ^c(Frob_w) = ψ(Frob_{cw}) = ψ(Frob_w)`: `r(Frob_w)` scalar; infinitely many such `w` (inert from `E⁺`), density 0; image spans diagonals | true; previous question settled | none |
| 1.2, same sentence: "an open condition on `s`" | `n = 2` | derogatory locus = scalars, Zariski closed (minors of `(1, x)` vanish); preimage under continuous `r` closed | true | none |
| 4.1 (cited by the sentence) | conclusion against the sentence | 4.1 concludes "for most Frobenius data", proof via "no factor of degree below `n` kills `r(s)`": the non-derogatory locus | consistent | none |
| 8.4 Kummer character (N01) | declaration at the pin | `inertiaKummerCharacter K m hm a : inertiaSubgroup K →* rootsOfUnity m (AlgebraicClosure K)`; value `σ α / α` | README's reading correct up to the transport | N01 |

The rows of the previous review for untouched statements stand as in that review, of `619b15a`.

- Source locators checked against a text: none; the change adds no locator, and no target of the seeded sample (1.3, 2.2, 4.2, 4.3, 4.4, 5.4, 5.6, 5.10, 5.11, 6.1, 6.3, 7.1, 9.2, 9.3, 10.1) lies in the changed passage.
- Library declarations opened at the pin (3): `TauCeti.inertiaKummerCharacter`, `TauCeti.coe_inertiaKummerCharacter_apply`, `TauCeti.inertiaKummerCharacter_eq_of_isUniformizer` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`).
- Citations resolved (4): 4.1, 6.4 (c) and 10.2 (c) of this README, cited by the changed sentence, exist and say what it uses; CongruencesOfTwistedThetaLifts 1.2 (3) at this head reads the tame exponent as that of §8.4 here, as the description says.
- The description against the head, for this roadmap: no roadmap cited at the merge base is dropped and none is added (per-section comparison of the cited roadmaps and of the *Needs* lines); the *Needs* lines of Layers 1–9 change in 6.3 (gains 2.1) and 8.4 (gains IdelicReciprocityCountsAndCyclotomicClassGroups §1.3 and three Tau Ceti declarations) only, so no proof section gains a dependency on Layer 10 or on a later section; the derivation after 7.3 stands in 10.4, as the description says; no heading removed or retitled; lettered statements only added (2.1 (f), (g)); `Suggested.lean` unchanged; 25 folders in the family; nothing changed outside the family's folder; this README no longer cites Layer 7 of CrystallineRepresentationsAndKisinModules.
- Record against the merge base: 10 layers, none removed, retitled or added.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 257 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing (its docstring says why), so no `#check` comparison and no one-tactic probe apply.
- Overlap check: read BaseChangeAndGaloisRepresentationsForUnitaryGroups, CrystallineRepresentationsAndKisinModules, CongruencesOfTwistedThetaLifts; nothing shared (as in the previous review; the change touches no owned object). #4629 conflicts in this README (C01); #4628 conflicts with this pull request only in another folder's README. No cited id dropped by an open pull request.

Source independence: changed passages only; 1 passage compared with 1 text (4.1 of this README, which it summarises), none shared; no literature locator added. Largest share `[ShortProof]`, most of the locators; its text was not read. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 6–8 adapt Chenevier–Harris (2013), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014) to definite unitary groups; Layer 10 derives the results from those standard theorems as assembled in BaseChangeAndGaloisRepresentationsForUnitaryGroups (README *Origin* lines of 6.4, 7.3, 8.2 and 10.4; README only).

## Not verifiable

- The literature locators of the seeded sample: none lies in the changed passage, and the sources cache holds no text for this roadmap.
- `[ShortProof]`, cited by source path in every section: no copy available, not opened.
- The description beyond the part quoted to this review (it is cut after the first bullet of "How it was checked").

## Source issues

- none

## For the human reviewers

- Scope: the route is `[ShortProof]`, a machine-checked proof cited by source path in every section (Conventions), not a refereed publication; the stated goal is the Riemann hypothesis for Dirichlet `L`-functions (README, first sentence). Unchanged by this pull request.
- Not tested: `[ShortProof]`, the source with the largest share of locators, was not read; the change adds or reorders no layer, so the arrangement check did not apply.
