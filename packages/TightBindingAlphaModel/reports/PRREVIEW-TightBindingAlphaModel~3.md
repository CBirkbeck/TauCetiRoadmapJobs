# Review of TightBindingAlphaModel (pull request #4632 at ed5a268)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired (Layer 1.1 now cites the supplier for the three values instead of restating them, and `2 / n` is called the normal curvature), and the repairs introduce no false statement. Four small corrections and one format note remain, none blocking: the restriction to `d ≥ 2` is in the Summary but not in the definition, the consumer `CadenaUnificada` is defined nowhere, the two articles still have no locator, and the pull request's description describes the earlier head. The scope question (a framework the README itself declares new, with no refereed source for its results) is left to the human reviewers.

## C01 — The Summary restricts the boundary-bit count to `d ≥ 2`, but `bitsAvailable` is defined for every `d : ℕ` and is nonzero at `d = 0` for large `A`

A reader of the Summary ("restricted to spatial dimensions `d ≥ 2`") expects the count to be 0, or undefined, below 2. The definition in the Conventions and in `Suggested.lean` has no such restriction, and `CM 0 = 1` (at `d = 0`, `θ = π`, so `CoherenceConstantSq 0 = (−2)·(−1) = 2`; I proved `CM 0 = 1` by elaboration), so `bitsAvailable G hbar c 0 A = ⌊A / bitArea G hbar c⌋₊`. No stated result is affected: every statement here is at `d = 2, 3` or `d ≥ 4`. Either say in the Conventions that `d ≥ 2` is the intended range and that the values at `d = 0, 1` are not used, or put `2 ≤ d` into the condition of the definition.

## C02 — The consumer `CadenaUnificada` is defined nowhere

The Summary and "Scope and ownership" say the definitions are "consumed by the unified discrete-lattice / horizon model (`CadenaUnificada`)". No roadmap on main, no open roadmap pull request and no other sentence of this README defines or states anything under that name (a search of all of them finds only these two lines), so a reader still cannot tell which statement needs `bitsAvailable`, the three limits and `darkRingTransfer` together. Say that the combined chain is outside this roadmap and not yet planned, and state in one sentence the result it would prove from these objects; or drop the name.

## C03 — The bit area and the de Sitter horizon area are still cited without a locator

Layer 2.2 and the References now say the locators are omitted. The supplier `HorizonThermodynamicsAndUnruh` (its 2.1) cites Bekenstein 1973 at §III–IV for the `log 2` bit; using the same locator here would keep the two roadmaps consistent. I could not open either article, so I do not say which equation is right; both values are correct by computation (`S = A / (4ℓ²)` with one bit `= log 2` gives `4 ℓ² log 2`; horizon radius `√(3/Λ)` gives `12 π / Λ`).

## C04 — The pull request's description describes the earlier head

Three of its sentences no longer hold. "Layer 2 … `sphereGeodesicCurvature`": the definition is now `sphereNormalCurvature`. "Hermitian symmetry and positive semidefiniteness (`darkRingTransfer_posSemidef`)": the statement is now `(darkRingTransfer N κ v).PosSemidef` alone. "All 11 target theorems in `Suggested.lean`": the file has 8; `CM 2 = 0`, `CM 3 = 0` and `0 < CM 4` are no longer targets here but are cited from `TightBindingAlphaModelDimensionlessConstants` §3.1–§3.2, which the Layer 1 bullet should say.

## N01 — "omitted pending source verification" is process narrative

It appears twice in 2.2 and twice in the References. Once the locators are given (C03) the phrase goes; until then, cite the article alone.

## Previous findings

- R01 — repaired: 1.1 reads "By `TightBindingAlphaModelDimensionlessConstants` §3.1 and §3.2 (…), `CM 2 = 0`, `CM 3 = 0`, and `0 < CM d` for all `d ≥ 4`"; the three theorems are gone from `Suggested.lean`.
- R02 — repaired: "`sphereNormalCurvature n = 2 / n` (principal / normal curvature of a 2-sphere of diameter `n`)"; no occurrence of "geodesic" remains in either file.
- C01 — partly repaired: the Summary now says "opens at `d = 4`" and cites the supplier for `d ≥ 4`; the restriction to `d ≥ 2` is stated only in the Summary (C01 above).
- C02 — repaired: the README and the docstrings mark the statements as sanity checks.
- C03 — repaired: `horizonArea_cosmologicalConstantBits (N : ℕ) (ℓ : ℝ)` has no hypotheses; 2.2 says they are the physical reading.
- C04 — repaired: 3.2 states `(darkRingTransfer N κ v).PosSemidef` and names the two Mathlib lemmas.
- C05 — repaired: the docstring reads "for `0 ≤ κ`, `0 < softCoupling κ ≤ 1`".
- C06 — repaired: `planckLengthSq` throughout; the scope section says the five definitions are the suppliers'.
- C07 — partly repaired: a consumer is named, `CadenaUnificada`, which nothing defines (C02 above).
- C08 — not repaired: "exact equation locator omitted pending source verification" (C03 and N01 above).
- N01 — repaired: supplier citations carry sections; 1.1, 1.2, 2.2 and 3.2 have `*Needs:*` lines.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `CM 2 = 0`, `CM 3 = 0`, `0 < CM d` for `d ≥ 4` (cited) | d = 2…1999 numerically; supplier §3.1, §3.2 opened | C² = 1, 1, 1.01703 (= (99−42√5)/5), 1.03704, 1.05622, …, 1.28858 < π²/3−2 = 1.28987; strictly increasing from d = 3 | true; follows from `StrictMonoOn … {d \| 3 ≤ d}` and C²(3) = 1 | none |
| `CM` below the stated range | d = 0, 1 | CM 0 = 1 (elaborated), CM 1 = −1 | `bitsAvailable` positive at d = 0 for large A | C01 |
| 1.2 availability iff (unchanged, cites 1.1) | A < 0; A = a₀ | floor 0 vs false; floor 1 vs true | true; needs `0 < CM 4` from supplier | none |
| 2.1 normal curvature (renamed) | r = n/2; n = 0 | 1/r = 2/n; 2/0 = 0; limit 0 | true; name now correct | none |
| 2.2 horizon area, hypotheses dropped | N = 0; ℓ = 0; generic | 12π/0 = 0 = 0·…; 0 = 0; 12π·ℓ²N log 2/(3π) = 4ℓ²N log 2 | true for all N, ℓ (proved by elaboration) | none |
| 3.2 `PosSemidef` on `softCoupling κ • vecMulVec v v` | N = 0; κ = 0; κ = −2 | trivial; `vecMulVec v v`, form (v·x)² ≥ 0; factor −1, form −(v·x)² < 0 | true; `0 ≤ κ` needed; proved from the two named lemmas | none |
| 3.1 soft-coupling bounds (docstring changed) | κ = 0; κ = −1 | 1; 1/0 = 0 | true | none |

The rows for the untouched statements (Gaussian curvature, chord step, positivity of the constant) stand as in the previous review, of `3639fa8`.

- Source locators checked against the text: 0 (the README gives none; C03).
- Library declarations opened at the pin: 3 (`tendsto_const_div_atTop_nhds_zero_nat`, `Mathlib/Analysis/SpecificLimits/Basic.lean`; `Matrix.posSemidef_vecMulVec_self_star` and `Matrix.PosSemidef.smul`, `Mathlib/LinearAlgebra/Matrix/PosDef.lean`).
- Cross-roadmap citations resolved at the suppliers' open heads: `TightBindingAlphaModelDimensionlessConstants` Conventions, §3.1 (`CoherenceConstantSq_two`, `_three`, `_four_eq`), §3.2 (`geometricGap_four_pos`, `CoherenceConstantSq_strictMonoOn`); `HorizonThermodynamicsAndUnruh` Conventions (`bitAreaOfLength`, `planckLengthSq`, `bitArea`) and Layer 3. All present with the cited content; the redeclared definitions agree term by term.
- Automatic checks: all pass except one, set aside below. Dependency check: `depcheck: 53 roadmaps, 233 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration of `Suggested.lean`: 8 `sorry` warnings, nothing else. `#check @name` on the changed statements: no section variables, signatures equal the README statements.
- One-tactic probe on the changed statement: `darkRingTransfer_posSemidef` does not close by `simp`; it closes in three lines from the two lemmas the README names, and is marked a sanity check.
- Overlap check: read HorizonThermodynamicsAndUnruh, TightBindingAlphaModelDimensionlessConstants (no roadmap on main is close); shared objects `Nreal`, `theta`, `CoherenceConstantSq` and its values (owner: TightBindingAlphaModelDimensionlessConstants, now cited), `planckLengthSq`, `bitArea`, `bitAreaOfLength` (owner: HorizonThermodynamicsAndUnruh, cited).

Source independence: changed passages only; 0 passages compared with 0 sources (the README has no source locators; neither cited article could be read); largest share: none; the diff adds, removes or reorders no layer, so contents were not compared again.

Research link: none found. The README states that the framework, its definitions and its results are introduced by this roadmap; the two articles cited (Bekenstein 1973; Gibbons and Hawking 1977) are background for the constants `4 ℓ² log 2` and `12 π / Λ` only (README, scope note and References).

## Not verifiable

- Bekenstein, Phys. Rev. D 7 (1973) 2333–2346, and Gibbons and Hawking, Phys. Rev. D 15 (1977) 2738–2751: no legal copy found at the previous review (publisher's paywalled pages only); the two constants were checked by computation.
- The description's sentence that the theorems were proved locally: no proof is in the pull request.

Automatic checks set aside as false positives: four names in code font in 1.1 (the supplier's values of `CoherenceConstantSq` at 2, 3, 4 and its monotonicity) were read as claims that this roadmap's Lean file declares them; the sentence attributes them to the supplier roadmap by name and section, where they are declared.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5) says the framework and its results are "new definitions and results introduced by this roadmap"; no target cites a published source, and I found no refereed statement or later theory using them.
- **Scope.** Six of the eight statements are marked sanity checks by the README itself; the two suppliers are open pull requests by the same author, and the named consumer `CadenaUnificada` exists nowhere.
- **Not tested.** Neither cited article could be read, and the README has no source locators, so wording and arrangement were compared with no source.
