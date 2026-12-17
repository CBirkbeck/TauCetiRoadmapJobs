# Review of SpectralPointsOfPlacedTensors (pull request #6836 at 4b144f0)

**Verdict:** accepted

**Summary.** Accepted, with no findings: this is an incremental re-review of the 19 README lines changed since 0f8f2e4, and the repairs to 3.4, 7.2 and 8.1 are correct, each new Tau Ceti citation existing at the pin and stating what the route uses. The description now lists the headline theorems and the suppliers and agrees with the head, apart from one small correction on the border-rank bullet; two format notes of the previous review are still open. The questions for the human reviewers are unchanged.

## C01 — The description's border-restriction bullet states the border-rank bound with no condition on the number of parties

The bullet "*Border restriction* (3.3, 3.4)" ends "so spectral points are monotone under degeneration and bounded by the border rank", and the description never says that a spectral point is one on at least two parties, which the README's Summary does say and `le_borderRank` assumes (`2 ≤ Fintype.card ι`). Without it the sentence fails: with no party tensors are scalars, the scalar 1/2 has border rank 0 (no natural number of terms gives it, so the infimum is that of the empty set) and the identity sends it to 1/2 > 0, the control the README itself gives in 3.4. Adding "on at least two parties" after "every spectral point F over K", as the normalisation bullet already does, makes the bullet exact.

## N01 — Two supplier uses are missing from a Dependencies line and a Needs line

Carried from the previous review. The Layer 1 Dependencies line (README line 148) gives 1.1 only AsymptoticSpectra 3.1, while the Needs line of 1.1 and its flattening-rank bullet use 3.2 as well. The first Check of 3.2 uses W of BilinearComplexityAndBorderRank 2.3, and the supplier list says 2.3 is "used in 3.2 and 3.4", but the Needs line of 3.2 (README line 226) does not list it. Adding "and 3.2" to the first and "BilinearComplexityAndBorderRank 2.3 (Check only)" to the second would settle both.

## N02 — The Needs line of 1.2 attributes `Nat.unaryCast` to Tau Ceti

Carried from the previous review. README line 61 reads "Tau Ceti `Nat.unaryCast` as the unit tensor"; `Nat.unaryCast` is Mathlib's (Mathlib/Data/Nat/Cast/Defs.lean), as the README's own Mathlib list says. Writing "Mathlib `Nat.unaryCast`, the unit tensor by Tau Ceti `TauCeti.CoordTensor.coeff_unaryCast`" would be exact.

## Previous findings

- none: the previous report (of 0f8f2e4) had no findings (R). Its other remarks at this head:
- C01 (description lead-ins and contradicted sentence) — repaired: the description now has the seven headline bullets, "Suppliers, all on main: AsymptoticSpectra 1.1–1.3 and 3.1–3.3; …" and "The other roadmaps named in the Scope section supply nothing".
- C02 (3.4 and 8.1 take proved facts from sorried targets) — repaired: 3.4 now cites `TauCeti.CoordTensor.borderRank_le_iff` and says the two border ranks have the same bodies; 8.1 and "From Tau Ceti" name the four library declarations.
- C03 (7.2(b) step 2 applied 5.2 to a subset) — repaired: "by 4.2 applied to the price H_S (5.1)", with 4.2 added to the Needs line and to the Layer 7 Dependencies.
- N01 — not repaired: written again above.
- N02 — not repaired: written again above.

## Verified sound

| target | claim tested | value on the README's side | value computed here | result |
|---|---|---|---|---|
| 3.4 (changed route) | a decomposition with r = borderRank T terms exists, one party or more | F(T) ≤ borderRank T via `borderRank_le_iff` | at the pin: `borderRank_le_iff [Nonempty ι]`, r := borderRank gives ∃ h; no party: 1/2 has sInf ∅ = 0 < 1/2, excluded | holds |
| 3.4 (new sentence) | the roadmap border rank of W is the Tau Ceti one | bodies agree | both `sInf {r \| ∃ h, … h r}` with ∃ A, coeff h = t x ∧ ∀ j < h, coeff j = 0; carriers both `dim`, `coeff`; value 2 transfers | holds |
| 7.2(b) step 2 | H on finite S is δ(S)·log₂ of a spectral point or zero | 4.2 on the price H_S of 5.1 | S ⊇ I ∪ {z}, r ≥ 2, so ≥ 3 ≥ 2 sites; scale = H_S(Δ_S(2)) = δ(S); δ(S) = 0 gives zero | holds |
| 8.1 (changed Needs) | library facts cover the route | mean width = 2·average support function, additive; support functions add; motion invariance | pin hypotheses: bounded; nonempty bounded; nonempty, bounded above in u; every set. Hulls of finite nonempty sets satisfy all. Segment: c₁ = 2, ∫h = ‖a−b‖/2, W = ‖a−b‖ | holds |
| description, border bullet (C01) | bound without a party count | "bounded by the border rank" | no party: F = id, F(1/2) = 1/2 > 0 = border rank | needs "at least two parties" |
| 1.1, 3.2, 1.2 (N01, N02) | Needs and Dependencies lines | unchanged lines 61, 148, 226 | Dependencies lacks 3.2; 3.2 Needs lacks 2.3; `Nat.unaryCast` is Mathlib's | form only |

The rows for the untouched statements stand as in the previous review, of 0f8f2e4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | BilinearComplexityAndBorderRank 2.1 (`IsBorderDecomp`, `isBorderDecomp_spec`) | yes, on main | yes | first clause is `borderRank F t ≤ r ↔ ∃ e, IsBorderDecomp F t e r`, with `[Nonempty ι]` |
| 3.4 | BilinearComplexityAndBorderRank 2.3 (`tensorRank_wTensor`) | yes, on main | yes | border rank 2 for the roadmap's `borderRank`, same body as Tau Ceti's |
| 3.4 | AsymptoticSpectra 3.1 (coordinate tensors) | yes, on main | yes | the carrier BilinearComplexityAndBorderRank copies; fields `dim`, `coeff` as at the pin |
| 8.1 | IntegralGeometryOfConvexBodies 1.2, 1.3, 1.4, 2.1, 5.2, 5.3 | yes, on main | yes | unchanged citations, as in the previous review |
| 8.1 | MeanWidthAndCauchyFormulas §1.1 (`realSupportFunction_spec`), §3.1 (`meanWidth_spec`) | yes, on main | yes | `meanWidth` and `realSupportFunction` there have the bodies of `Set.meanWidth`, `Set.realSupportFunction` at the pin |

- Library declarations opened at the pin: `TauCeti.CoordTensor.HasBorderDecomposition`, `borderRank`, `borderRank_le_iff` (TauCeti/LinearAlgebra/CoordTensor/BorderRank.lean); `Set.meanWidth`, `Set.meanWidth_eq_two_mul_integral_realSupportFunction`, `Set.meanWidth_add` (TauCeti/Analysis/Convex/MeanWidth.lean); `Set.realSupportFunction`, `Set.realSupportFunction_add_of_bddAbove` (TauCeti/Analysis/Convex/SupportFunction.lean); `TauCeti.intrinsicVolume_image_affineIsometryEquiv` (TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean); `TauCeti.CoordTensor` (TauCeti/LinearAlgebra/CoordTensor/Basic.lean). All nine exist with the hypotheses the README states.
- Cross-roadmap citations resolved: the five rows above, in `TauCetiRoadmap/BilinearComplexityAndBorderRank/Suggested.lean` and `TauCetiRoadmap/MeanWidthAndCauchyFormulas/Suggested.lean` on main.
- Source locators: the diff adds or changes none; the seeded sample does not fall in a changed passage beyond the Needs lines.
- Description checked against the head: adds a roadmap (1266 lines, 59 headings, 22 declarations); suppliers as in the README's four supplier lists; ContinuumRandomTrees, CATZeroSpaces, MatroidOptimization on main; the three open roadmaps named only in Scope; no file changed outside the folder.
- Elaboration: `Suggested.lean` exits 0 with nine `sorry` warnings and nothing else; the file is unchanged since 0f8f2e4.
- Dependency check: `depcheck: 37 roadmaps, 134 edges, 0 problem(s)`. Automatic checks: all passed.

Overlap check: read BilinearComplexityAndBorderRank, AsymptoticSpectra, LowRankRandomizedAndTensorApproximation; shared objects, all cited and owned elsewhere: border rank and W (Tau Ceti, BilinearComplexityAndBorderRank 2.1–2.3), flattening ranks and `mmTensor` (AsymptoticSpectra 3.2–3.3), intrinsic volumes (IntegralGeometryOfConvexBodies 1.2). The change adds no object.

Source independence: changed passages only; 6 changed passages compared, none cites or restates a source text (they name library declarations and sections of this roadmap); the arrangement was not compared again, since the diff adds, removes and reorders no layer; largest share OAI26, 32 of 65 locator mentions, as in the previous review.

Research link: Layers 2–3 sharpen Strassen's spectral theorem (Strassen 1987, 1988; Fritz 2021) and the Zariski-closure theorem of Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam (2025); Layers 4–8 state the price laws and the first-intrinsic-volume theorem of OpenAI (2026, unrefereed). Rests on the README and the sources read.

## Not verifiable

- The licence of the repository holding OAI26 and OAI26lib was not read in this review.
- The description's count of review and red-team rounds on the job board was not checked.

## Source issues

- none

## For the human reviewers

- Scope: OAI26, the source of 32 of 65 locator mentions, is an unrefereed preprint dated 2026-11-24 with a machine-written library; Layers 2–3 rest on refereed sources (Str87, Str88, Fri21, CHNVZ25, CVZ23).
- Scope: 1.6, 6.1–6.5, 9.1, 9.2 and the route of 3.3 cite no published source (README Conventions, "Sources"); the headline statements (R10), 6.5 and 9.2 are stated and proved only here. They were recomputed in the previous review.
- Licence: OAI26 and OAI26lib are read from the authors' repository openai/math; its licence was not checked here. The routes of 7.2(b) and 8.2 keep the step order of OAI26 Proposition 5.2 and Lemma 5.4, in different words.
- Formalisation: OAI26lib, file EuclideanPrice.lean, has a structure `DiagonalPriceLawsOn` with the five laws of `eq_firstIntrinsicVolume`; names, binders and form differ.
- Merge order: the generated depends-on block makes this pull request wait for L1MetricsAndTheCutCone, InjectiveMetricSpacesAndTightSpans and HyperbolicGroups, which README line 838 names only as supplying nothing; the description now says so.
