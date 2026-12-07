# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 3 lines changed since `619b15a`, together with the pull request's title and description. The one change, in the *Needs* of 6.5, names the library's statement that `K` is dense in the finite adeles; the declaration exists at the pinned Tau Ceti with the hypotheses the route of 6.5 (b) and (d) has, and both small corrections of the previous review are repaired. No finding, no small correction, one format note. The texts that could not be read (cited by untouched sections) are left to the human reviewers.

## N01 — The list of what the library provides has the compactness of `Ô` but not the density of `K`

"What the library already provides" (README line 1662) lists `IsDedekindDomain.FiniteAdeleRing.isCompact_integralAdeles`, which 5.3 uses, and not `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`, which the *Needs* of 6.5 now names. A bullet "`K` is dense in the finite adeles: `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`" would keep the two places in step.

## Previous findings

The previous review, of `619b15a`, raised no finding (no R-numbered point). Its two small corrections:

- C01 — repaired: the description now says "6.4 (f) makes EllipticCohomology Layer 1 (the height strata of elliptic formal groups) a new supplier: the roadmap did not cite EllipticCohomology before".
- C02 — repaired: the *Needs* of 6.5 (README lines 1578–1579) now ends "Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`K` is dense in `𝔸_{K,f}`)". The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| *Needs* of 6.5: Tau Ceti density of `K` in `𝔸_{K,f}` | declaration at the pin; `R = 𝒪_K`, `K = ℚ(√−d)` | "`K` is dense in `𝔸_{K,f}`", named `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` | `DenseRange (algebraMap K (FiniteAdeleRing R K))` under `[IsDedekindDomain R] [IsFractionRing R K]`; both hold for `𝒪_K ⊂ K` | agrees | none |
| 6.5 (d): existence of `s″ ∈ K` with `s″ − κ^{−1}s ∈ κ^{−1}Ô` (cites the changed line) | `K = ℚ`, `κ = 1`, `s = 1/2`; `κ` a general idele | "such `s″` exist, `K` being dense" | `κ^{−1}s + κ^{−1}Ô` is open and nonempty (`Ô` open, `κ` a unit of `𝔸_{K,f}`), so it meets `K`; instance: `s″ = 1/2`, difference `0 ∈ Ẑ` | holds | none |
| 6.5 (b): `x′ ∈ K ∩ U` (cites the same fact) | `U` open in `𝔸_{K,f}`, contains `βx` | "`K` is dense in `𝔸_{K,f}`" | a dense subset meets every nonempty open set; `U ∋ βx` is nonempty | holds | none |
| The edge added creates no upward supply | Tau Ceti at the pin | a library declaration, not a roadmap | file `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean` exists at the pin; dependency check: 0 problems | sound | none |

The rows for the untouched statements stand as in the previous review, of `619b15a`.

- Library declarations opened at the pin, 1: Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`), with its `variable` block (`IsDedekindDomain R`, `IsFractionRing R K`).
- Source locators checked, 0: the diff changes no locator and no statement with a source; the seeded sample falls in no changed passage.
- Cross-roadmap citations: the diff adds none; the other citations on the changed *Needs* line (ShimuraVarieties §5.10, ComplexMultiplicationAndExplicitReciprocity §2.2, ModularCurvesPartII §1.2) are unchanged since `619b15a`.
- The pull request's text, read against the head and the folder's change against the base (115 lines, README only; no heading, layer or Lean declaration removed, added or retitled): the description names 6.4 (f), 6.5 (d) and the one new supplier roadmap, EllipticCohomology Layer 1, in the comparison layer; its paragraph on *In standard terms* covers the paragraphs added in 1.1, 4.1 and 5.3; no sentence about this roadmap is contradicted by the head. Compared at the merge base: EllipticCohomology is the only roadmap the head cites that the base did not (EllipticCurves, ComplexMultiplicationAndExplicitReciprocity, ShimuraVarieties, ModularCurvesPartII were cited already). The quoted description is cut; what follows the cut was not read.
- Dependency check on this head: `depcheck: 51 roadmaps, 253 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. No file outside `TauCetiRoadmap/ShortGRH/` changes; the files changed since `619b15a` outside this folder are in sibling folders of the family, each with its own review, and none is a supplier section this roadmap cites on the changed line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning at line 47. The file is unchanged since the merge base; its one headline and its binders were not redone.
- Downstream use: not repeated (an incremental re-review; the headline and `Suggested.lean` are unchanged).

Overlap check: read DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, EllipticFunctionsLiouvilleTheory; nothing shared. The change adds no owned object: the density statement belongs to the pinned Tau Ceti and is cited, not restated. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 1 passage compared (the added clause of the *Needs* of 6.5, a library name and a seven-word gloss) with 1 source (MilneCM, the source of 6.5); none shared. Largest share [ShortProof], as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–6 place the route's results in the classical theory of CM elliptic curves: the main theorem of complex multiplication (Shimura 1971; Milne 2020, Thm 9.17), Deuring's criterion (Blake, Thm 1.1), Siegel units (Kubert–Lang) and the Chowla–Selberg formula (Selberg–Chowla 1967), used by the family's zero-free-region argument. Rests on the README's summary, MilneCM and Blake.

## Not verifiable

- Kubert and Lang, *Modular Units* (2.2, 3.1); Shimura 1971, Thm 5.4 (5.3, 6.5); Selberg–Chowla 1967 and Siegel 1961 (5.1, 5.4, 6.6); Lubin–Tate (4.1): no open copy; untouched by the change, as in the previous review.
- The part of the description after the cut of the quoted text: not read.

## Source issues

- none

## For the human reviewers

- Texts cited by untouched sections could not be read: Shimura 1971 (5.3, 6.5), Selberg–Chowla 1967 and Siegel 1961 (5.1, 6.6), Kubert–Lang (2.2, 3.1). The changed passages were compared with MilneCM, Blake and Bluher only.
