# FIX-RT-ArithmeticTensorProductFormulaPartIII~1

Repair of red-team round 1 (passes a and b) on `packages/ArithmeticTensorProductFormulaPartIII`. Pass a has one finding (F01, P2), four small corrections and two format notes. Pass b has no finding, one small correction and three format notes. Two pairs overlap: a/C02 = b/N02 and a/C03 = b/C01. Each pair is settled once below.

## RT-ArithmeticTensorProductFormulaPartIII~1a/F01 (P2) — applied

15.3(d) takes no flat, and its carriers are declared. Added `exists_isExactPrice_isThermalFamily_of_finrank_le_two`: for a number field K and 1 ≤ dim E ≤ 2, some exact H has thermal families for every k dense at infinity and every t > 0. Docstring and Conventions: 15.3 moves from "not statable" to "stated"; 15.3 gains a "Lean:" line, the Summary a planar clause.

## RT-ArithmeticTensorProductFormulaPartIII~1a/C01 (small correction) — applied

The filed §3 Needs cites "LD §6.1 (the count of types)", so the citation stays. 3.2 route step 2 proves the count (a ↦ a injects the types into {0, …, n}^I) and says it is the count in the route of LargeDeviations §6.1, whose stated targets are unused. Contract and Summary: "method of types" → "count of types".

## RT-ArithmeticTensorProductFormulaPartIII~1a/C02, RT-ArithmeticTensorProductFormulaPartIII~1b/N02 (small correction) — applied

`NumberField.InfinitePlace.Completion.denseRange_coe` → `AbsoluteValue.Completion.denseRange_coe`, at three places: 1.1 (text), the 1.1 *Needs:* line, and the Mathlib contracts.

- A scratch `#check` at the pin warns that only this name of the README's Mathlib list is deprecated.
- `NumberField.InfinitePlace.Completion v` is an abbreviation of `v.1.Completion` there (Mathlib/NumberTheory/NumberField/Completion/InfinitePlace.lean), so the new lemma applies at the place's absolute value.

## RT-ArithmeticTensorProductFormulaPartIII~1a/C03, RT-ArithmeticTensorProductFormulaPartIII~1b/C01 (small correction) — applied

Downstream consumers: Parts VIII–X move under "The planned Parts VIII–X of the family are to cite it as follows:", and "uses" → "is to use". Parts IV and V are unchanged (filed texts on the board). The verb stays between name and "Layer": without it, `roadmaps resolve` read "ArithmeticTensorProductFormulaPartIX Layers 1" as a citation.

## RT-ArithmeticTensorProductFormulaPartIII~1a/C04 (small correction) — applied

Conventions, "Units and values": "as in ArithmeticTensorProductFormula 2.3" → "as in the Conventions of ArithmeticTensorProductFormula ("Units")". At the open head, Part I defines soft_w in its "**Units.**" bullet; the bullet is "Units", not "Units and values".

Same pattern: the module docstring of Suggested.lean listed `soft` among restatements of "1.1 and 2.1–2.3". It now reads "1.1, 2.1–2.3 and its Conventions (`soft`)".

## RT-ArithmeticTensorProductFormulaPartIII~1a/N01 (format note) — applied

8.1, "Known or new": "a preordered semiring with a power universal element" → "a preordered semiring with 1 > 0 and a power universal element" (FritzVS2 Theorem 2.4, p. 10; FritzVS2 line 385).

Same pattern: the FritzVS2 `version_note` in `sources.toml` gets the same two words.

## RT-ArithmeticTensorProductFormulaPartIII~1a/N02 (format note) — applied

The second Check of 7.2 is retitled from "*Dimension 0 is excluded.*" to "*Dimension 0 needs no flat.*". Its text is unchanged.

## RT-ArithmeticTensorProductFormulaPartIII~1b/N01 (format note) — disputed

§11.4, §1.5 and §3.9 exist only through this package's additions, which `gate --sections` does not apply. A scratch copy citing them on these *Needs:* lines gave three blocking lines: `UNRESOLVED: …:328: ArithmeticTensorPrices §11.4`, `…:668: PadicFunctionalAnalysis §1.5: not in the README`, `…:832: ConvexAnalysisAndDuality §3.9: not in the README`. Dependencies and contracts already cite the ids.

## RT-ArithmeticTensorProductFormulaPartIII~1b/N03 (format note) — disputed

`sources.toml` already records the commit:
- `url` and `fetched_from` are `raw.githubusercontent.com/openai/math/25d68c071b48…/lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean`;
- the `version_note` says that the files fetched from `main` have the same sha256 as at 25d68c0.

The cache's header names `main`, but its sha256 (6ccf1637…) is the one the manifest records for the commit. No edit makes the locator more reproducible.

## Checks

**Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartIII/Suggested.lean`, run from the content checkout, exits 0 with no error. It prints four warnings, one "declaration uses `sorry`" for each theorem, at lines 264, 286, 494 and 509.

**`#check` pass.** A scratch copy of the file had `#check @…` appended for all 43 declarations (the 42 of before and the new theorem). It elaborates with exit 0. The new theorem's type is `∀ {K : Type} [Field K] [NumberField K] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E], 1 ≤ Module.finrank ℝ E → Module.finrank ℝ E ≤ 2 → ∃ H, IsExactPrice H ∧ ∀ (k : CoeffFamily K), k.DenseAtInfinity → ∀ (t : ℝ) (ht : 0 < t), ∃ μ, IsThermalFamily H k t ht μ`. That is README 15.3(d): no binder lost, and the generality equals the README's. The other 42 declarations changed only in docstrings.

**Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 73 roadmaps, 265 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 050d535bf60b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`): only the package's own additions are listed (PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9). Lean names found nowhere: none.

**Additions.** `additions.package_problems` on the package gives `[]`. The additions are unchanged.

**Gate failures listed in the brief.** None.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 15.3(d) / `exists_isExactPrice_isThermalFamily_of_finrank_le_two` | dim E = 1 (E = ℝ); dim E = 2; dim E = 0 | dim 1: the flat comes from (F_2) along t ↦ (t, 0), a wire 0–3 costing 3·log₂ q as on ℝ (2.1 Check). dim 0: the statement still holds (zero-price anchor, 7.2 Check, then 14.1), so hE₁ is unneeded but harmless; kept to match the README | true as typed | added |
| same | K = ℚ(√−3), E = ℝ², ℂ-family; K = ℚ(√2), ℂ-family; K = ℚ, completions | ℚ(√−3): totally complex, so the ℂ-family is dense and the statement applies (Check of 15.3). ℚ(√2): ℂ-family has image in ℝ at the real places, not dense, so not quantified. ℚ: the completions are dense | agrees with 1.1 and 14.1 | none |
| same, non-vacuity | product clause for x = 1 + i over ℚ(i) at one element | the upper bound forces Σ_v n_v·(P° − H°) ≤ t·Σ_v n_v·ln‖x‖_v = t·ln √2 − t·ln √2 = 0. So "∃ H" is not met by a trivial H: it needs prices tight at every place, i.e. 14.1 | not vacuous | none |
| 3.2 route, count of types | n = 0; \|I\| = 1; \|I\| = 2, n = 2; LargeDeviations at size n + 1 | 1 ≤ 1^\|I\|; 1 ≤ n + 1; types (2,0), (1,1), (0,2): 3 ≤ 9; (n + 2)^\|α\| is the same count at m = n + 1 | true | reworded |
| 1.1 density citation | `AbsoluteValue.Completion.denseRange_coe` at v.1 | the type `DenseRange ((↑) : WithAbs v.1 → v.1.Completion)` is the old lemma's (the old name is a deprecated alias of it) | same content | renamed |
| 8.1 comparison | FritzVS2 Theorem 2.4 with 1 > 0 | the witness p(g^n) = 0 (n ≥ 1) still has dominated eigenvalue 0, and still has no power universal element | comparison unchanged | reworded |
| Conventions soft_w | Part I, Conventions "Units" (open head) | soft_1(0, 0) = ln 2 in both | pointer only | reworded |

## Filed text

| filed section | where | status |
|---|---|---|
| §1 (coefficient fields …) | 1.1 | same (a cited Mathlib name renamed, C02) |
| §3 (books and the recognition …) | 3.2 | same: statement unchanged; the filed citation "LD §6.1 (the count of types)" kept and made exact (C01) |
| §7 (exact prices …; anchors) | 7.2 | same (a Check's title only, N02) |
| §8 (a common eigenvector lemma) | 8.1 | same (the FritzVS2 comparison, beyond the filed text, gained "1 > 0", N01) |
| §15 (the arithmetic statements given flats) | 15.1–15.3 | same: 15.1 and 15.2 untouched; 15.3, beyond the filed text, gained its Lean statement (F01) |

## Beyond the filed text

- The Lean statement `exists_isExactPrice_isThermalFamily_of_finrank_le_two` of 15.3(d), and its clause in the Summary.
- The elementary injection proof of the count of types in 3.2.

## For the maintainer

- **Ownership.** The new declaration lies in this roadmap's namespace. I searched by object the heads of ArithmeticTensorProductFormula (#7719), ArithmeticTensorPricesPartII (#6991) and PlanarPricesInPositiveCharacteristic (#7654) and main's ArithmeticTensorPrices. None states thermal families in the plane over every number field. No other roadmap cites a name changed here.
- **After the port.** The *Needs:* lines of 4.3, 10.1 and 13.2 can be sharpened to ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9. That can only happen once those sections are on main (b/N01).
- **Part I.** ArithmeticTensorProductFormula (open head) cites LargeDeviations §6.1 for the count of types the same way, on its 4.3 *Needs:* line. The remark of a/C01 applies there too.
- **Supplier dependency.** 15.3 and its new Lean statement rest on ArithmeticTensorPricesPartII §8.4(d), as before. If that section changes, this headline changes with it.
