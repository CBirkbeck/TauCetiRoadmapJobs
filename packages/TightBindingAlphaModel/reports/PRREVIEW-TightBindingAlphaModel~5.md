# Review of TightBindingAlphaModel (pull request #4632 at f4faf29)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review puts `2 ≤ d` into the definition of `bitsAvailable`, drops the undefined consumer name and removes the two unlocated citations, and none of this makes a statement false (the only statement that uses the changed definition, the availability equivalence at `d = 4`, still holds). One small correction remains, not blocking: the new scope sentence calls the bit area and the de Sitter horizon area "definitions proposed in this roadmap", which contradicts the supplier attribution two lines above it. The scope question (a framework the README declares its own proposal, with no external source) is left to the human reviewers.

## C01 — The new scope sentence attributes the bit area and the horizon area to this roadmap, against the README's own supplier lines

The last bullet of "Scope and ownership" (line 57) reads: "The bit-area and horizon-area definitions (`cosmologicalConstantBits`, `12 π / Λ = N (4 ℓ² log 2)`) are definitions proposed in this roadmap (no external source)." A reader is misled three ways. The bit area `4 ℓ² log 2` is the supplier's: the bullet above (line 56) and the `*Needs:*` line of 2.2 give it to `HorizonThermodynamicsAndUnruh` (`bitAreaOfLength`, `bitArea`), and that roadmap, at its open head, cites Bekenstein 1973 §III–IV for it in its 2.1. The value `12 π / Λ` is the standard area of the de Sitter horizon of radius `√(3/Λ)` (`4π · 3/Λ`), which the Summary and the docstring of `horizonArea_cosmologicalConstantBits` still call "the de Sitter horizon area"; it is not this roadmap's proposal. And `12 π / Λ = N (4 ℓ² log 2)` is an identity proved in 2.2, not a definition.

What is this roadmap's own is `cosmologicalConstantBits`, that is, the choice of `Λ` for which the horizon area equals `N` bit areas. The sentence would be right as: "`cosmologicalConstantBits` is a definition proposed in this roadmap: the value of `Λ` for which the de Sitter horizon area `12 π / Λ` (standard) equals `N` times the bit area `4 ℓ² log 2` of `HorizonThermodynamicsAndUnruh`." The `*Source:*` line of 2.2 ("Definition proposed in this roadmap") is then accurate for the definition and needs no change.

## Previous findings

- C01 — repaired: Conventions and `Suggested.lean` now read "`if 2 ≤ d ∧ 0 < CM d then ⌊A / bitArea G hbar c⌋₊ else 0`"; the count is 0 at `d = 0, 1` (elaborated).
- C02 — repaired: the name `CadenaUnificada` is gone from the Summary and the scope section; the Summary now describes the interface in words.
- C03 — partly repaired: the two unlocated citations are removed, and the scope section now says "definitions proposed in this roadmap (no external source)" of the bit area and the horizon area, which is not so (C01 above).
- C04 — repaired: the description now says "`bitsAvailable` restricted to `2 ≤ d`", names `sphereNormalCurvature`, cites the supplier for the values at `d = 2, 3` and `d ≥ 4`, and no longer counts 11 theorems.
- N01 — repaired: "omitted pending source verification" occurs nowhere in the README.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `bitsAvailable` (definition changed) | d = 0, 1, 2, 3, 4 | CM 0 = 1 but 2 ≤ 0 false → 0; CM 1 = −1 → 0; CM 2 = CM 3 = 0 → 0; CM 4 ≈ 0.01703 → floor | matches Summary "restricted to `d ≥ 2`, vanishes at 2, 3, opens at 4" | none |
| 1.2 availability iff at `d = 4` (uses the changed definition) | A < 0; A = a₀; A = 2a₀ − ε; without `0 < CM 4` | floor 0 vs false; 1 vs true; 1 vs true; `simp` leaves `if 0 < CM 4 …` | true; proved in scratch from `0 < CM 4` (`Nat.one_le_floor_iff`, `le_div_iff₀`) | none |
| 1.1 cited values (text cited by the change) | d = 2, 3, 4 by hand | C²(2) = (8/3)(3/8) = 1; C²(3) = 2·(1/2) = 1; C²(4) ≈ 1.8335·0.5547 = 1.0170 | agree with supplier §3.1 | none |
| 2.2 horizon-area identity (source line changed) | N = 0; ℓ = 0; generic | Λ = 0, 12π/0 = 0 = 0; same; 12π·ℓ²N log 2/(3π) = 4ℓ²N log 2 | true for all N, ℓ; `12π/Λ` = 4π·(3/Λ), standard | C01 (attribution only) |

The rows for the untouched statements (the three limits, positivity of the constant, the soft-coupling bounds, positive semidefiniteness) stand as in the previous review, of `ed5a268`.

- Source locators checked against the text: 0 (the README has no source locator at this head; the six sampled sections cite suppliers, Mathlib, or the roadmap itself).
- Library declarations opened at the pin: 2 used in the scratch proof (`Nat.one_le_floor_iff`, `le_div_iff₀`); the three named in the References were opened at the previous review and the lines naming them did not change.
- Cross-roadmap citations resolved at the suppliers' open heads: `TightBindingAlphaModelDimensionlessConstants` Conventions, §3.1 (`CoherenceConstantSq_two`, `_three`, `_four_eq`), §3.2 (`geometricGap_four_pos`, `CoherenceConstantSq_strictMonoOn`); `HorizonThermodynamicsAndUnruh` Conventions (`bitAreaOfLength`, `planckLengthSq`, `bitArea`), Layer 3. All present; `Nreal`, `theta`, `CoherenceConstantSq`, `planckLengthSq`, `bitArea` agree term by term with the redeclarations here.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Elaboration of `Suggested.lean`: 8 `sorry` warnings, nothing else. `#check @bitsAvailable : ℝ → ℝ → ℝ → ℕ → ℝ → ℕ` and `#check @one_le_bitsAvailable_four_iff` equal the README statements; no section variables.
- One-tactic probe on the statement the change touches: `one_le_bitsAvailable_four_iff` does not close by `simp [bitsAvailable]` (it needs the supplier's `0 < CM 4`).
- Pull request text: title and description read against this head; no sentence contradicted.
- Overlap check: read HorizonThermodynamicsAndUnruh, TightBindingAlphaModelDimensionlessConstants (no roadmap on main is close); shared objects `Nreal`, `theta`, `CoherenceConstantSq` and its values (owner: TightBindingAlphaModelDimensionlessConstants, cited), `planckLengthSq`, `bitArea`, `bitAreaOfLength` (owner: HorizonThermodynamicsAndUnruh, cited). No other roadmap, open or on main, mentions `bitsAvailable`, `cosmologicalConstantBits` or `darkRingTransfer`.

Source independence: changed passages only; 0 passages compared with 0 sources (the README cites no external source at this head; the change removed the two articles); largest share: none; the diff adds, removes or reorders no layer, so contents were not compared again.

Research link: none found. The README states that the framework and its definitions are proposed by this roadmap with no external source (scope note; 2.2; scope section); its References list Mathlib declarations only.

## Not verifiable

- The standard value `12 π / Λ` of the de Sitter horizon area was checked by computation (radius `√(3/Λ)`), not against Gibbons and Hawking 1977, of which no legal copy was found at the earlier reviews.

Automatic checks set aside as false positives: four names in code font in 1.1 (the supplier's values of `CoherenceConstantSq` at 2, 3, 4 and its monotonicity) were read as claims that this roadmap's Lean file declares them; the sentence attributes them to the supplier roadmap by name and section, where they are declared.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; scope section, line 57) says its definitions and results are "proposed by this roadmap" with "no external source"; the References list only Mathlib declarations, and I found no refereed statement or later theory using them.
- **Scope.** Six of the eight statements are marked sanity checks by the README itself; the two suppliers are open pull requests by the same author, and no consumer is named.
- **Not tested.** The README cites no external source at this head, so wording and arrangement were compared with no source.
