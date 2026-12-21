# Review of ArithmeticTensorPrices (pull request #7654 at 36ed10d)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 20 changed lines since `be383f1`. The new proof route incorrectly asserts scalar equivalence when the site space is empty; a separate empty-space argument repairs it without weakening the theorem. A second finding remains because the added section depends on SpectralPointsOfPlacedTensors, which is not on main. Two small corrections and one format note remain; supplier merge sequencing needs human attention.

## R01 (P2) — The addition extends a dependency from a roadmap on main to a supplier that is still open.

The prerequisites of §9.4 are unavailable on main. In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, line 676 cites “SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1”; line 698 repeats that dependency. Those sections exist at the head of #6836, but `TauCetiRoadmap/SpectralPointsOfPlacedTensors` is absent from both this checkout and the content repository's main tree, including Completed. The dependency check confirms the upward edge, also present in older sections. Its presence in untouched text does not exempt an upward supplier from this review.

Merge SpectralPointsOfPlacedTensors first, as the description already proposes, and recheck this head against main. Alternatively, place the new statement in PlanarPricesInPositiveCharacteristic with its intended ownership in ArithmeticTensorPrices Layer 9 recorded there, leaving this supplier folder unchanged. No mathematical weakening is needed.

## R02 (P2) — Nonzero scalar multiplication need not preserve restriction equivalence when there are no sites.

Step 2 of §9.4 asserts “For c ≠ 0, cT ≈ T” in `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, line 681, but the statement allows an empty site space. Take K = ℚ, X empty and the tensor with no legs and scalar coefficient 1; take c = 2. A restriction has no local matrices, its empty Kronecker product is the identity, and its coefficient stays 1. Thus the scalar 2 is not a restriction of 1. This follows directly from `CoordTensor.restrictLE` and `coeff_eq_of_restrictLE_of_isEmpty` in `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`, lines 251 and 298; a Lean probe of this counterexample elaborates without warnings.

Keep the stated generality and split this sentence: when X is empty, the price system is zero on scalar tensors, so F is 0 on nonzero scalars and the scaling rule follows immediately. Otherwise pad to a nonempty finite set of sites and use cT ≈ T there. This repairs the route; the local-price conclusion itself survives the empty case.

## C01 — Section 9.4 falls outside the Conventions' stated exceptions but has no source locator.

The Sources convention at README line 28 says “Elsewhere ATG or ACT locates a statement”, after an explicit list that omits §9.4. The new section supplies its own derivation but no locator. Add in §9.4: “Locator: ACT Theorem A.1 (1), p. 6, for the geometric functional's direct-sum rule; the general price-system form is derived here.” That locator already occurs in §9.3 and supports the stated special case, without attributing the general theorem to ACT.

## C02 — Four changed fingerprints have no classification.

The addition changes the fingerprints of Layer 9 and §§9.1–9.3 through the layer's Dependencies text, but the pull request contains no record under `goals/fingerprint-changes/`. The statements of §§9.1–9.3 are unchanged; the layer gains §9.4. Record the transitions with `tauceti-roadmap fingerprints --pr 7654 --kinds FILE`, assigning each kind from the change rather than from the desired check result.

## N01 — The supplier and consumer lists omit the new use of §9.4.

The SpectralPointsOfPlacedTensors supplier list still says “5.1: price systems on pseudometric spaces, used in 9.3.” The downstream list omits PlanarPricesInPositiveCharacteristic, whose §§1.4 and 5.1 use §9.4. Appended usage sentences would complete these lists.

## Verified sound

Previous review, finding by finding: R01 is not repaired: line 676 still cites “SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1”, and the supplier remains absent on main. C01 is not repaired: “Elsewhere ATG or ACT locates a statement” still excludes no §9.4, which still has no locator. C02 is not repaired: there is still no fingerprint record. N01 is not repaired: the supplier entry still ends “used in 9.3”, and the consumer remains unlisted. There is no change since the preceding reviewed head. Its previously resolved description issue stays resolved: the description names “a new section, §9.4” and the added Dependencies sentence.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4 width and pair values | Cut across {a} on {a,b,c}, g=1 | δ({a})=0; δ({a,b})=1=d(a,b); δ({b,c})=0=d(b,c); δ({a,b,c})=1 | nonnegative; correct pairs | none |
| 9.4 flexible-price product | I₂ and I₃ over ℚ and 𝔽₂, unit cut | rank(I₂⊗I₃)=6; log₂6=1+log₂3≈2.585 | additive in both characteristics | none |
| 9.4 scaling, zero and monotonicity | I₂; nonzero c; c=0; rank-one projection | F(cI₂)=1=log₂1+1; F(0)=−∞; projected value 0≤1 | correct | none |
| 9.4 padding | I₂ padded at c with dimension 1 | rank before=2=rank after; F=1 on both | invariant | none |
| 9.4 block/direct-sum equivalence | e₀⊗e₀, e₁⊗e₁ | Ordinary sum=I₂; direct sum of rank-one blocks has rank 2; selectors recover both blocks | both restrictions | none |
| 9.4 positive-width sum | Disjoint rank-2 and rank-1 blocks, g=1 | F(I₃)=log₂3≈1.585; soft₁(1,0)=log₂(2+1) | equality | none |
| 9.4 block hypothesis | e₀⊗e₀, e₀⊗e₁ | Sum rank=1, F=0; soft₁(0,0)=1; repeated first index violates block condition | excluded counterexample | none |
| 9.4 zero-width sum | Two points at distance 0; disjoint unit blocks | F(I₂)=0=max(0,0) | equality | none |
| 9.4 one site and unused site | e₀,e₁ at one site; extra site without legs | F(e₀+e₁)=0=max(0,0); extra empty index forces at most one nonzero member | equality; no cancellation | none |
| 9.4 empty/all-zero families | m=0; two zero tensors; widths 0 and 1 | Sum=0; F(sum)=−∞; soft(∅)=soft(−∞,−∞)=−∞ | equality | none |
| 9.4 empty space | Scalar tensor 1 or 0 on no sites | H(1)=H(0)=0; F(1)=0, F(0)=−∞; δ(∅)=0; no nonempty S | flexible laws hold; sum law vacuous | none |
| 9.4 converse to 9.3(b) | Cut system, including zero tensors | H′(I₂)=1=H(I₂); H′(0)=0=H(0); dδ(a,a)=0=d(a,a) | original system recovered | none |
| 9.4 first Check | E_ab(2),0 at g=1 | Wrong zero value gives log₂3≈1.585≠1; −∞ gives log₂2=1 | distinguishes conventions | none |
| 9.4 second Check | Distance 0 and two simple blocks | δ=0; F(E_ab(2))=0=max(0,0) | correct | none |
| 9.4 third Check | Three-party binary label, unit cut | Flattening rank=2; F=1=soft₁(0,0)=δ(S) | correct | none |
| Added Dependencies sentence | Compare line 698 with line 676 | Four own sections 8.1–8.4, plus 9.3; five external sections; identical lists | prerequisites only | none |
| R02: scalar equivalence | K=ℚ, X=∅, T=1, c=2 | Empty Kronecker matrix=[1]; restriction output=1; desired output=2; 1≠2 | claimed equivalence false | R02 |
| R01 | Supplier availability | 0 folders on main or this head; 1 at open head #6836 | upward dependency | R01 |
| C01 | Convention exceptions and new section | 0 occurrences of 9.4 in exceptions; 0 source locators in 9.4 | commentary mismatch | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 | SpectralPointsOfPlacedTensors §1.3 | yes, #6836 at ccb2323 | yes | Grouping products and sums; first two API bullets. |
| 9.4 | SpectralPointsOfPlacedTensors §1.4 | yes, same head | yes | Part (c): ordinary sum restricts from direct sum on nonempty parties. |
| 9.4 | SpectralPointsOfPlacedTensors §4.1 | yes, same head | yes | Nonnegativity, equivalence invariance, monotonicity and product additivity. |
| 9.4 | SpectralPointsOfPlacedTensors §4.2 | yes, same head | yes | Positive-scale spectral representation; vanishing at scale zero. |
| 9.4 | SpectralPointsOfPlacedTensors §5.1 | yes, same head | yes | Padding, wire distance, singleton and zero values; δ(∅)=0. |

- Diff: 20 insertions, no deletions; all old sections and layer ids retained; only §9.4 and its dependency sentence added; no changes outside the two authorised folders; `core = true` present.
- Sources: ACT Theorem A.1 (1), printed p. 6, and the direct-sum argument, pp. 24–25, opened; the general statement follows from the five cited supplier sections, not from ACT alone.
- Library: opened `CoordTensor`, direct sum, product and `restrictLE` in `TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99,132,142,251`, and `AbsoluteValue.trivial` in `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:304`; object searches found no price-system/local-price theory at either pin.
- Lean: unchanged file elaborates with ten `sorry` warnings only; a scratch copy checks all 31 elaborated signatures. The Layer 8 definitions retain the field and other binders their statements need; no changed declaration or new headline requires a padding probe. A separate empty-site counterexample probe elaborates without warnings (R02).
- Headline coverage: the unchanged ten theorem declarations cover the four overview groups (geometry of numbers; two-error ranks; forced values and cut prices; product-formula bounds). Section 9.4 is a Layer 9 law; that layer's laws are explicitly omitted from Suggested.lean, and the pin lacks the price-system carrier.
- Sample: the seeded targets are untouched; §§8.3 and 9.2–9.3 were read as inputs and compatibility checks for §9.4. The other sampled statements are outside this change review. Five external citations and five internal sections resolved; the three citation-search leads are declarations in Suggested.lean itself.
- Automatic checks: only the dependency check failed in the worker's results; independently repeated dependency and section checks below, and direct Lean elaboration. The targeted build and supplier-gap check have no reported failure; four fingerprint transitions remain unclassified.
- Filed text: none found.

Downstream use: PlanarPricesInPositiveCharacteristic §1.4, four clauses: price system of a dual-test price → its §1.2; flexible price → §9.4 step 2; exact block-sum law → §9.4 steps 3–4; pair width equals wire distance → §9.4 step 1. Its §5.1 uses precisely this conversion before applying ArithmeticTensorPricesPartII §1.1.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, RankTestsAndBlockApproximation, GaussianModelsFromPlanarPricesPartII, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, LowRankRandomizedAndTensorApproximation, BilinearComplexityAndBorderRank and GlobalFields, plus the consumer PlanarPricesInPositiveCharacteristic. Price systems belong to SpectralPointsOfPlacedTensors §5.1; local prices to ArithmeticTensorPrices §8.4; their general conversion to §9.4. ArithmeticTensorPricesPartII §9.0 treats tight conic profiles over ℂ, not arbitrary price systems. The remaining scopes supply no second owner of this conversion. The description already specifies shared-folder sequencing for #5447 and #7134; no dropped id or competing §9.4 is reported.

Dependency check output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#515) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 66 roadmaps, 234 edges, 1 problem(s)

Section check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
    sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: eight passages (statement, four route steps, three Checks) compared with ACT A1 and A8, one source; no copied expression identified. The addition contains no external source locators (0 total), so no source has a largest share within the diff. No layer was added, removed or reordered; arrangement comparison is inapplicable to this change.

Research link: The README develops the tensor prices and arithmetic comparison questions of OpenAI's ATG and ACT (2026). Section 9.4 supplies the general price-system version of ACT Theorem A.1 (1)'s direct-sum law, used by PlanarPricesInPositiveCharacteristic §§1.4 and 5.1. This rests on the README, the consumer and ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance. Here it does so for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). The added 9.4 generalises ACT Theorem A.1 (1) and is used by PlanarPricesInPositiveCharacteristic. Field: number theory and tensor rank. The author matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 remain settled as uncertified; no changed passage depends on opening them.

## Source issues

- none

## For the human reviewers

- SpectralPointsOfPlacedTensors #6836 remains open. The description orders it before this pull request; the upward supplier finding can be rechecked once it reaches main.
