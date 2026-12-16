# Review of RankOneConverse (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of 37 changed lines since `0bcebc6`. The folder's README and `Suggested.lean` are unchanged; the only change is that `main` was merged in, which brings the generated `STATUS.md` and `PROGRESS.md` (identical to `main`'s) and moves the library pins, at which `Suggested.lean` still elaborates. The mathematics is as accepted before: the three root numbers of GL2AutomorphicRepresentationsAndTransfer R17.4.18 that §§3.1, 4.2, 4.3 and 6.1 cite are unchanged at this head. The previous small correction is repaired (the description now states the order with #3403). Accepted, with two small corrections and no format note, none blocking; one licence question about untouched text is left for the human reviewers.

## C01 — Nine supplier requests that the README already has on `main` are still written as requests

A reader of §§1.2, 1.4, 2.1–2.4, 3.1, 4.3 and 6.1 meets *Needs:* items that name no section of the supplier, so cannot tell what is stated and what is still asked for. The nine are `gap:gl2-rational-kummer`, `gap:quadratic-abelian-sha`, `gap:ordinary-root-number-parity`, `gap:strict-anticyclotomic-control`, `gap:good-local-torsion-comparison` (SelmerIwasawaCohomology), `gap:unramified-augmentation-divisor` (PadicMeasuresIwasawaAlgebras), `gap:wan-period-dictionary` (GrossZagierAndArithmeticHeights), `gap:gl2-full-forward` (HeegnerPointEulerSystems) and `gap:gl2-analytic-products` (AutomorphicLFunctionsAndLocalFactors). All are on `main`; this pull request adds none and closes the tenth.

The same repair as for the one closed here would do: state each in its supplier as a new section at the end of the layer named in the request, and cite that section; `gap:quadratic-abelian-sha` is already answered by the SelmerIwasawaCohomology §2.12b that #3403 adds, as the description says.

## C02 — §1.1, and the linear-algebra cores of §0.1 and §1.4, do not name the Tau Ceti declarations that now realise them

With `main` merged, the pinned Tau Ceti contains what the folder's own `STATUS.md` reports as done, but the README items carry no `*In Tau Ceti:*` line, so the README does not record it. At the pin, `TauCeti/RankOneConverse/Localization.lean` has `TauCeti.IsRankOneLocalization`, `TauCeti.isRankOneLocalization_iff_ker_eq_bot` and `TauCeti.isRankOneLocalization_congr` (the definition and API of §1.1); `TauCeti/RankOneConverse/StrictKernel.lean` has `LinearMap.ker_eq_ker_of_finrank_map_comap_prod_eq_one`, `LinearMap.ker_prod_eq_ker_left_of_finrank_map_comap_prod_eq_one` and `LinearMap.injective_and_injective_of_finrank_comap_prod_eq_one` (the conjugation argument of §1.4 for abstract linear maps); `TauCeti/RepresentationTheory/Irreducible/UnipotentRestriction.lean` has `Representation.IsIrreducible.comp_subtype_of_isNilpotent_sub_one` (the group theory of §0.1).

A line after the statement of §1.1, `` *In Tau Ceti:* `TauCeti.IsRankOneLocalization`, … ``, would record it; for §0.1 and §1.4 a sentence saying that the abstract argument is realised by the declarations above and that the arithmetic instance remains. The statements stay as they are.

## Previous findings

- The previous report had no finding (no R item).
- C01 of the previous report — repaired: the description now says "RankOneConverse is also edited by #3403 (RationalTwoTorsionTwoConverse), on the *Needs:* lines of §§3.1, 4.3 and 6.1 … The second to merge gets main merged in and keeps both changes".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R17.4.18 as cited in §§3.1, 4.2, 4.3, 6.1 and the supplier contract | q=3; μ=1, μ=ξ; K₃ split, ℚ₃(i), ℚ₃(√3) | split (−μ(3))²=+1; unramified (μ∘N)(3)=μ(3)²=1 so −1; ramified −μ(3): −1, +1 | section text identical to the one read at `0bcebc6`; the README sentence states the same three values | none |
| §1.4 kernel comparison, against the pinned `LinearMap.ker_eq_ker_of_finrank_map_comap_prod_eq_one` (cited by the changed `STATUS.md`) | P₁=P₂=L², F_i=L·e₁, τ=id: diagonal image X=span((e₁,e₁),(e₂,e₂)); and X=span((a,0),(0,a)) for a=e₁, a=e₂ | diagonal X: X∩(F₁×F₂)=L·(e₁,e₁), dim 1, both projections injective on X, kernels equal. Axis X: intersection dim 2 (a=e₁) or 0 (a=e₂), never 1 | agrees with §1.4's "0 or 2" and with the pinned hypotheses (image of dimension 2, finite image of dimension 1) | none |
| §1.1 definition against the pinned `TauCeti.IsRankOneLocalization` | fields at the pin | finite source, `Module.finrank = 1`, injective; over a field this is dim 1 and injectivity | same object as §1.1 | C02 |
| `Suggested.lean` at the new pins | elaboration after the pin move | exit 0; `declaration uses sorry` at lines 69 and 84, nothing else | elaborates | none |

Statements not in the table are untouched and stand as in the previous review, of `0bcebc6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1, 4.2, 4.3, 6.1 | GL2AutomorphicRepresentationsAndTransfer R17.4.18 | yes, at this head | yes: +1, −1, −μ(q), any nontrivial additive character; q odd or 2 | unchanged since `0bcebc6` |
| 3.1, 4.3 (non-CM), 6.1 | GL2AutomorphicRepresentationsAndTransfer R16.3.2, R16.4.6 | yes | as in the previous review | headings present |
| 3.1, 6.1 | GrossZagierAndArithmeticHeights §§4.2, 8.3 | yes | as in the previous review | no heading of that README changed since `0bcebc6` |

- Change since `0bcebc6`: `STATUS.md` and `PROGRESS.md` only; both equal `main`'s copies. The folder differs from `main` by the same 18 README lines as before; 7 layers at the merge base and 7 at the head, no heading or Lean declaration removed or added.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 7, in `TauCeti/RankOneConverse/Localization.lean`, `TauCeti/RankOneConverse/StrictKernel.lean`, `TauCeti/RepresentationTheory/Irreducible/UnipotentRestriction.lean`; `StrictKernel.lean` is absent at the pin the previous review used.
- Source locators checked: 1 (skinner-2020 Lemma 2.3.2, line 417), for the row on §1.4.
- Cross-roadmap citations resolved: R17.4.18, R16.3.2, R16.3.6, R16.4.6, R17.4.3 and GrossZagierAndArithmeticHeights §§0.7, 4.2, 8.3, all present at this head.
- Dependency check: `depcheck: 38 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this folder; `import Mathlib` is a note only. Changes outside the folder against `main`: only folders that are this pull request's own.
- Pull request text: the paragraph on #3403 checked against that head: it changes the *Needs:* lines of §§3.1, 4.3 and 6.1 and the SelmerIwasawaCohomology contract; a trial merge conflicts in three hunks of this README, the three *Needs:* lines.

Overlap check: read RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems and RationalTwoTorsionTwoConverse (#3403); nothing shared. The local base-change root numbers are owned by GL2AutomorphicRepresentationsAndTransfer R17.4.18 and only cited here; #3403 conflicts textually and the description states the order.

Source independence: changed passages only; the diff changes no prose of the roadmap (two generated files), so 0 passages compared; largest share skinner-2020; no layer added, removed or reordered, so the arrangement was not compared; bfh-1990 could not be read.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); the root numbers now cited are the sign computation of Skinner's §2.1 that fixes the Heegner hypothesis of Theorem B. Rests on skinner-2020 and the README's references.

## Not verifiable

- bfh-1990: settled as uncertified; its text was not read. The change does not touch §4.1.
- The seeded sample targets lie outside the changed passages (no README line changed since `0bcebc6`) and were not reopened against their sources, except §1.4.

## Source issues

- **Misprint** in skinner-2020 at §2.1, printed p.336: the source says the special representation twisted by the unramified quadratic extension has root number +1; it should be twisted by the unramified quadratic character; affects nothing.

## For the human reviewers

- **Licence.** bsw-2026 (arXiv preprint, 2026) is unpublished; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.
