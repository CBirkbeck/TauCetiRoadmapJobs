# Review of ArithmeticTensorPrices (pull request #7833 at da1e5c2)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 39 changed lines since `8ad636a`. I checked the added §11.4 and its declaration `AdelicHeightInequality`. The predicate reads the same in the README and in Lean, both implications to the predicates of 11.1 hold, and both Checks are true. I also proved the implication to the archimedean obstruction in Lean, against the file. I found no error in the mathematics. The one finding is the upward supply that main already has: ArithmeticTensorPrices names SpectralPointsOfPlacedTensors, which is not on main, as a supplier. The change adds no citation of it and needs no text change for it, only the merge order the description already gives. There are four small corrections and two format notes, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main but names SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A reader of main who follows the needs of Layers 3–12 cannot open the sections they cite. A roadmap on main may consume only Mathlib, Tau Ceti and roadmaps on main. The README names SpectralPointsOfPlacedTensors on 51 lines, among them:

- the needs lines of 3.4, 4.1, 4.2 and 5.1 (lines 293, 332, 345, 374);
- the Dependencies of Layers 3 and 4 (lines 324, 366).

No folder of that name is on main, now or in its history; the roadmap is open as #6836. The added 11.4 cites only 2.1, 8.3 and 11.1, so the change adds no such edge.

The smallest repair changes no text: this pull request merges after #6836, as its merge-order paragraph already says. Rewriting the citations would touch every layer from Layer 3 on, and is not asked.

## C01 — 11.4 cites no source, so the Conventions' claim that ATG or ACT locates every statement outside its list (line 28) is untrue of it, although the openai/math library states the predicate.

Line 28 lists the sections that cite no published source and adds "Elsewhere ATG or ACT locates a statement". 11.4 is not on that list, and it cites neither ATG nor ACT. The formal library of the same repository has the predicate as the `height` field of `Anchor` in HeckeWeil/T/Exact/Anchor.lean, which I read at openai/math commit 25d68c0. It has the same parts: a finite set of places containing the infinite ones, rates b_v, δ > 0, approximations for frequently many n at every place of s with value at most n(H(T) − δ), and the conclusion Σ_v weight·b_v ≥ 0. It is stated for exact prices, with tariff masses in place of ‖·‖_v. ArithmeticTensorProductFormulaPartIII 4.1 already gives this locator.

One sentence in 11.4 would do: "No published source is cited; OAI26lib (HeckeWeil/T/Exact/Anchor.lean, the height field of an anchor) states the predicate for exact prices, as context only." A sentence at the end of the OAI26lib entry of the References would name that folder, which the entry does not list. Line 28 is old text that a supplier addition leaves alone; its list can take 11.4 at the roadmap's next revision.

## C02 — Scope and ownership still says that implications among the predicates of Layer 11 are not in this roadmap, while 11.4 proves two.

Line 932 lists "implications among the predicates of Layers 11 and 12" under "Not in this roadmap, and treated in ArithmeticTensorPricesPartII". 11.4 now proves here that the adelic height inequality implies both predicates of 11.1. A reader planning from the Scope section would look for those two implications in Part II. Part II does not have them: it has no adelic predicate, and its §2.1 is obstruction ⇒ height inequality.

The Scope section opens no list, so a supplier addition cannot change it. A clause in 11.4 would keep the text consistent: "These two implications are proved here; the other implications among the predicates of 11.1 and 12.1 are those Scope and ownership leaves to ArithmeticTensorPricesPartII." Line 932 can follow at the next revision.

## C03 — The Check "The added infinite rate" is over ℚ, where the one infinite place has weight 1, so it cannot tell the rate a_w from the Lean rate β_w = n_w·a_w.

Over ℚ, a_∞ = log₂‖T‖_∞ and arch(T) = 1·log₂‖T‖_∞ coincide by definition. So the Check passes even if the rate is mistakenly weighted, which is the slip the Lean normalisation invites.

A version that can fail: over ℚ(√2), T = (1, 1) has ‖T‖_w = √2 at both real places, each of weight 1/2. The rates a_w = 1/2 give Σ_w n_w·a_w = 1/2 = arch(T). Rates already multiplied by the weights, a_w = n_w·log₂‖T‖_w = 1/4, would give 1/4.

## C04 — The description says nothing outside the new folder changes and nothing else in the supplier folders changes, but this folder gains a section and a Lean declaration.

The validation sentence counts no changed file outside the new roadmap's folder, although the pull request changes three other roadmaps' folders. The supplier paragraph says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". In this folder the pull request adds §11.4 to the README and appends `AdelicHeightInequality` to `Suggested.lean`. A reader who trusts the count would not look at the Lean file.

This text would be right: "Supplier additions: ArithmeticTensorPrices §11.4, with its declaration `AdelicHeightInequality` at the end of that roadmap's Lean file; [the other two folders]. Outside the new folder only these additions change."

## N01 — The README's lists do not record 11.4.

The Dependencies of Layer 11 (line 822) stop at 11.3. The downstream consumers (lines 904–916) do not name ArithmeticTensorProductFormulaPartIII, which cites §§2.1, 8.3, 9.2, 11.1 and 11.4. A sentence at the end of each list would do.

## N02 — `AdelicHeightInequality` is a definition that no statement of the Lean file uses.

So two old sentences no longer describe the file: the module docstring's "with the few definitions they need", and the Conventions' "Every headline statement is in the Lean file, with the definitions it needs, and nothing else is" (line 29). A clause in 11.4 saying that the predicate is stated in Lean for its consumers would keep the record straight. The old lines can follow at the next revision.

## Previous findings

The previous review read pull request #7719, which adds 8.6 and 8.7. This head does not contain those sections.

- R01 (the upward edge to SpectralPointsOfPlacedTensors): not repaired. The supplier is still not on main, and the six lines are unchanged. It is R01 above.
- C01 (no locator in 8.6), C02 (the empty-family Check of 8.7) and N01 (the lists for 8.6 and 8.7): not applicable here. That text belongs to #7719 and is not at this head.
- C03 (the description of #7719 said no file outside its folder changes): not applicable to this description. The same kind of sentence here is C04.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.4, definition | ℚ, T = 2 at one site, s = {∞, 2}, H flexible | H(T) = 0 (9.1) forces Z_v = 0; a_∞ ≥ 1, a_2 ≥ −1; least Σ n_v·a_v = 0 | holds, with equality | none |
| 11.4, s must contain ∞ (negative control) | ℚ, T = 2, s = {2} | Z = 0 with a_2 = −1 meets the hypothesis; Σ = −1 < 0 | the clause "containing all infinite places" is needed, and is stated | none |
| 11.4, not vacuous | H = 0 on nonzero tensors, −∞ at 0 (flexible; local at width 0) | δ > 0 forces Z_v = 0; Σ n_v·a_v ≥ Σ_(v∈s) n_v·log₂‖T‖_v ≥ 0 | H has it at every nonzero integral T | none |
| 11.4 on a matrix (consistency) | ℚ, M = ((5,2),(2,1)), cut price g = 1, s = {∞} | rank Z ≤ 2^(n(1−δ)) < 2^(n−1) ≤ #{σ_i ≥ 1} once nδ > 1; error ≥ 1, so a_∞ ≥ 0 | consistent (not claimed) | none |
| 11.4 ⇒ height inequality of 11.1 | ℚ(i), T = (1, 1), s₀ = {(1 + i)} | Z_w = 0, H(0) = −∞; a_w = log₂√2 = 1/2, n_w = 1; Σ_s = n_v·a_v + 1/2 = n_v·a_v + arch(T) | holds | none |
| 11.4 ⇒ archimedean obstruction | general α, γ > 0; Lean probe | Σ_w n_w·(−α) = −α, since Σ_w mult(w) = [K : ℚ]; probe `11.4 ⇒ HasArchObstruction` elaborates with no error | holds | none |
| Check "Z_v = 0 is consistent" | ℚ, T = (2, 3) and T = 6, s = {∞, 2, 3} | (2,3): log₂√13 = 1.850, finite terms 0 and 0; 6: 2.585 − 1 − 1.585 = 0 | holds | none |
| Check "The added infinite rate" | ℚ, T = (1,1); ℚ(√2), T = (1,1) | ℚ: a_∞ = 0.5 = arch(T); ℚ(√2): a_w = 0.5, Σ n_w·a_w = 0.5 = arch; weighted variant 0.25 | true; over ℚ it cannot separate the variant | C03 |
| `AdelicHeightInequality` against 11.4 | infinite and finite bounds, conclusion | ‖·‖_w^(n_w) ≤ 2^(k·n_w·a_w) ⇔ ‖·‖_w ≤ 2^(k·a_w) as n_w > 0; normAbs = abs_v^(n_v); Σ β_v = Σ n_v·a_v | agrees | none |
| R01, supply direction | README lines 293, 324, 332, 345, 366, 374 | supplier absent from main (and from its history); 51 lines name it at the merge base and at this head | upward edge real, pre-existing | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.4 | SpectralPointsOfPlacedTensors §1.3, through the Conventions (powers T^⊗n of placed tensors) | at its open head ccb2323; not on main | yes: products of placed tensors group to Kronecker products of grouped tensors | R01 |

- Change: 39 lines added, none removed. 11.4 stands after 11.3, at the end of Layer 11 before its Examples. No old unit's fingerprint changes, and no file outside the four folders the pull request names changes. The layers of the README at the merge base are all kept with their titles.
- Locators read: OAI26lib HeckeWeil/T/Exact/Anchor.lean (`Anchor`, fields `subadd` and `height`) at openai/math 25d68c0. Also OAI26lib ExtendedRiemannHypothesis/Price/Defs.lean, for `FlexPrice`. ATG and ACT were scanned against the added text for shared runs of six words: none.
- Library, at the pins:
  - Tau Ceti `GlobalNumberFields.Place` is the sum of `HeightOneSpectrum (𝓞 K)` and `InfinitePlace K` (Places/Basic.lean).
  - Tau Ceti `GlobalNumberFields.normAbs` is normalizedAbsValue^(1/[K:ℚ]) (same file).
  - Mathlib `NumberField.InfinitePlace.sum_mult_eq` (InfinitePlace/Basic.lean).
  - No height-inequality predicate exists in Mathlib or Tau Ceti.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else. `#check @AdelicHeightInequality` shows the binders the README states. A Lean probe against the file, proving 11.4 ⇒ `HasArchObstruction` at every α, γ > 0 elaborates with no error and no warning.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#519) at README lines [293, 324, 332, 345, 366, 374]` and `depcheck: 76 roadmaps, 271 edges, 1 problem(s)`. Here #519 is that roadmap's line in the merge order. Section check: `sections: 0 finding(s) against 8ad636a60614`. No other automatic check failed.
- Seeded sample: all fifteen sampled targets lie in untouched text that the change does not affect, so this review of the change did not re-check them.
- Downstream use: ArithmeticTensorProductFormulaPartIII 4.3(i) and the height field of its anchors 4.2, 6 clauses:
  - flexible price for the trivial absolute value → 8.3;
  - places, n_v, ‖·‖_w, |·|_v → Conventions and GlobalNumberFields Layer 0 (`normAbs`);
  - powers T^⊗n → SpectralPointsOfPlacedTensors §1.3 (`npowRec`);
  - the predicate → 11.4;
  - ⇒ height inequality → 11.4 with 11.1;
  - ⇒ obstruction at every rate → 11.4 with 11.1. Bits against nats only rescale the rates by ln 2 (PartIII 4.1).
- Filed text: none found.

Overlap check: I read ArithmeticTensorPricesPartII (its Layer 2 and §9.0), ArithmeticTensorProductFormulaPartIII (Layer 4), SpectralPointsOfPlacedTensors §1.3, and the versions of this README in PlanarPricesInPositiveCharacteristic (which adds 9.4) and ArithmeticTensorProductFormula (which adds 8.6–8.7). I searched every open roadmap and main for the adelic height inequality. One object is shared: the adelic height inequality. ArithmeticTensorProductFormulaPartIII 4.1 owns the form for functions on layouts. This roadmap owns the form for flexible prices of placed tensors (11.4), and PartIII 4.3 cites it. Part II's height property of 9.0 is a different predicate (embeddings and the places above 2, all large n). No id clashes with 11.4.

Source independence: changed passages only. I compared 7 passages (the definition, the two implication bullets, the closing remark, the two Checks, the Lean docstring) with 3 sources: ATG, ACT and OAI26lib Anchor.lean. None is shared; the library's text is Lean code. The changed passages carry no source locator, so there is no largest share. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra: transference after Banaszczyk 1993, the adelic Minkowski lemma, and elementary divisors over valuation rings. Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). The added 11.4 is the height field of the anchors in that collection's Lean library (HeckeWeil/T/Exact/Anchor.lean). This rests on the README and on the library file as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 11.4 is the `height` field of its `Anchor` (HeckeWeil/T/Exact/Anchor.lean). Field: number theory. CBirkbeck matches no cited author (OpenAI, Banaszczyk, Weil, Cassels).

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.
- The library near-match searches could not reach their services, so I searched the pinned Mathlib and Tau Ceti sources directly for the predicate instead.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 51 lines (R01). This change adds no such citation, and the description's merge order puts that supplier first. Whether to hold this pull request for it is yours to decide.
