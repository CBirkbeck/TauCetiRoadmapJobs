# Review of HermitianKTheoryOfPoincareCategories (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review finds no blocking finding. Since the previous review the folder changed only in its generated progress and status files, brought in by a merge of `main`; the pull request's own change to the roadmap is still three citation refinements, each of which resolves and states what is used. Two small corrections and two format notes remain, none blocking; nothing is left for a human beyond final approval.

## C01 — Untouched text: `TauCetiRoadmap/HermitianKTheoryOfPoincareCategories/README.md`, §8.3 lists two supplier sections after a singular sign

At lines 1251 and 1261, “GeometryOfNumbersAndQuadraticArithmetic §6.10b, 6.10.6” leaves the second id liable to be read as this roadmap's own if it later gains a section of that number, and the supplier edge would then be lost. Write “GeometryOfNumbersAndQuadraticArithmetic §§6.10b and 6.10.6”. The lines are unchanged from the merge base; the correction belongs in a separate pull request.

## C02 — Untouched text: `TauCetiRoadmap/HermitianKTheoryOfPoincareCategories/Suggested.lean`, the module docstring names a Tau Ceti commit that is not the pin

The docstring says the carriers are missing from “Mathlib `9a422c5` and Tau Ceti `f98bd9c`”. The manifest at this head pins Mathlib `9a422c5` and Tau Ceti `9843f4f`, so a reader takes the sentence for a statement about a library that is no longer the one built against. Naming “the pinned Mathlib and Tau Ceti” without commits would keep the sentence true across pin changes. The docstring is unchanged from the merge base; the correction belongs in a separate pull request.

## N01 — The supplier's proposed names look like existing declarations

In the supplier contracts (README line 1340), `eilenbergMacLane`, `moduleSpectra_equiv_derived` and `ClassicalDerived.enhancedCategory` are in code font. EnhancedDerivedSheaves §§E5:spectra-comparison.1 and 0.1 give them as proposed names in italics; the same notation here would tell a proposal from an available declaration.

## N02 — §5.3 still cites the whole layer that this pull request divides

The *Needs:* line of §5.3 (README line 846) reads “EnhancedDerivedSheaves §E5:spectra-comparison”, while §5.1a and the supplier contracts now name §E5:spectra-comparison.2 for the same use, the comparison of the concrete `ko` with the abstract spectra. The citation resolves, to the whole layer; naming the section used would match the other two.

## Previous findings

- No R-numbered finding was present at `5ec944d`.
- C01 — not repaired: §8.3, lines 1251 and 1261, still “§6.10b, 6.10.6” after a singular sign. Written again above as an untouched-text correction.
- N01 — not repaired: line 1340 still gives the supplier's proposed names in code font. Written again above.

## Verified sound

| Statement | Instances tried | One side | Other side | Result; change |
|---|---|---|---|---|
| §5.1a Check, cited with the changed *Needs:* line: the comparison `Σ²ko^{tC₂} → (Hℤ)^{tC₂}` is not onto on π₀ | degrees −4, −2, 0, 4 | `ko^{tC₂}` is a sum of `Σ^{4i}Hℤ̂₂`: values ℤ̂₂, 0, ℤ̂₂, ℤ̂₂; `π₀Σ²ko^{tC₂} = π₋₂ = 0` | `π₀(Hℤ)^{tC₂} = Ĥ⁰(C₂;ℤ) = ℤ/2` | 0 → ℤ/2 not onto; agrees; no change |
| EnhancedDerivedSheaves §E5:spectra-comparison.2 Check, the section the two changed citations name | R = ℤ, module ℤ/p | `H(ℤ/p) ∧_{Hℤ} H(ℤ/p)`: π₀ = π₁ = ℤ/p, nothing else | `Tor₀ = ℤ/p`, `Tor₁ = ℤ/p` from `0 → ℤ → ℤ → ℤ/p`, `Tor_{≥2} = 0` | agrees; no change |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1a | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this pull request's head | yes: concrete symmetric spectra identified with the abstract stabilization, with `HR` and module fibres | supplier README line 1947 |
| Supplier contracts, line 1340 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this pull request's head | yes: `Mod_{HR}(Sp) ≃ D(R)` for commutative R with the unit comparison | supplier README line 1931 |
| Supplier contracts, line 1342 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this pull request's head | yes: concrete-to-abstract symmetric monoidal comparison | supplier README line 1947 |

- Incremental diff since `5ec944d`: 61 lines, all in the generated `PROGRESS.md` and `STATUS.md`, identical to `main`'s; no README or Lean line changed. Diff against the merge base `47be388`: three citation refinements in the README, no heading, target, source or Lean declaration added or removed; `core = true` present.
- Pull request text: the sentence that this roadmap keeps `main`'s sections agrees with the diff; 91 READMEs and 15 `Suggested.lean` files changed against `main`, as the description says, and one file outside `TauCetiRoadmap/`, the fingerprint record. No supplier is added or dropped here.
- Sources: 0 new or changed locators; no seeded target lies in a changed passage, so their source checks were not repeated.
- Library: pins read from the manifest (Mathlib `9a422c5`, Tau Ceti `9843f4f`); `enhancedCategory` occurs in neither, consistent with N01.
- Automatic checks at this head: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check; none set aside. Elaboration of `Suggested.lean`: exit 0, no message, 0 declarations, so no signature comparison and no one-tactic probe applies.
- Dependency check rerun: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check rerun: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: the other open pull request that changes this roadmap merges cleanly with this one; no cited id is dropped by an open pull request and this one drops none. The two ids added twice to suppliers (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8) are not cited by this roadmap; the second to merge renumbers its addition and its citations.
- Filed text: none found.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic, GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields as the previous review did; nothing changed in ownership. GeometryOfNumbersAndQuadraticArithmetic owns the Poincaré foundations and the GW and L spectra, this roadmap their surgery and flavour comparisons, EnhancedDerivedSheaves the module and spectrum-model comparisons the three refined citations consume.

Source independence: changed passages only; 0 passages compared with sources, since the change since `5ec944d` adds no prose to the README or the Lean file. The previous report records paper-iii as the largest share, 91 named references. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §5.1a's Segal–Lin input is cited from Nikolaus–Scholze. Rests on the README summary and references.

Scope: mainstream mathematics — hermitian K-theory (math.KT). Headlines are the theorems of Calmès et al., Hermitian K-theory for stable ∞-categories III, Ann. of Math. (2) 204(1) (2026), 119–220, verified in Crossref by its DOI; Ranicki, Proc. London Math. Soc. 40 (1980), as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report could be made at this head, so the kinds the pull request's record gives were not assessed.

## Source issues

- none

## For the human reviewers

- none
