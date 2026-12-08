# Review of TightBindingAlphaModel (pull request #4632 at 4f9e0d5)

**Verdict:** accepted

**Summary.** Accepted: the one sentence changed since the previous review, the last bullet of "Scope and ownership", now attributes to this roadmap only the identification of the de Sitter horizon area with `N` bit areas and gives the bit area to its supplier, which agrees with the rest of the README and with the supplier's text. No finding, no small correction and no format note. The scope question (a framework the README declares its own proposal, with no external source) is left to the human reviewers.

## Previous findings

- C01 — repaired: line 57 now reads "The identification `12 π / Λ = N (4 ℓ² log 2)` (`cosmologicalConstantBits`) is proposed in this roadmap (no external source); the bit area `4 ℓ² log 2` is supplied by `HorizonThermodynamicsAndUnruh`."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 horizon-area identity `12π/Λ = N(4ℓ² log 2)` (cited by the changed sentence) | N = 0; ℓ = 0; N = 1, ℓ = 1; generic | Λ = 3π/0 = 0, 12π/0 = 0 = 0; same; Λ = 3π/log 2, 12π/Λ = 4 log 2 = 4 log 2; 12π·ℓ²N log 2/(3π) = 4ℓ²N log 2 | true for all N, ℓ, as the Lean statement has it | none |
| Bit area `4 ℓ² log 2` "supplied by `HorizonThermodynamicsAndUnruh`" (changed sentence) | supplier's open head, Conventions and `Suggested.lean` | `bitAreaOfLength ℓ = 4 * ℓ ^ 2 * Real.log 2` there; right side of 2.2 is `N * bitAreaOfLength ℓ` = supplier's `boundaryArea ℓ N` | attribution correct; agrees with line 56 and the `*Needs:*` of 2.2 | none |
| 2.2 positivity of `cosmologicalConstantBits` (same object) | N = 1, ℓ = ±1; N = 0; ℓ = 0 | 3π/log 2 ≈ 13.6 > 0 for both signs (ℓ²); N = 0 or ℓ = 0 gives 0, excluded by `1 ≤ N`, `ℓ ≠ 0` | true, hypotheses needed | none |

The rows for the untouched statements stand as in the previous review, of `f4faf29` (and, for the three limits, the soft-coupling bounds and positive semidefiniteness, as in the review it cites).

- Source locators checked against the text: 0 (the README has no source locator at this head; the six sampled sections cite suppliers, Mathlib, or the roadmap itself, and none of them changed).
- Library declarations opened at the pin: 0 new (no line naming one changed).
- Cross-roadmap citations resolved at the supplier's open head: `HorizonThermodynamicsAndUnruh` Conventions (`bitAreaOfLength`, README line 14; `Suggested.lean` declares it with `planckLengthSq` and `bitArea`, term by term as redeclared here).
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Elaboration of `Suggested.lean`: 8 `sorry` warnings, nothing else; the file did not change since `f4faf29`.
- Pull request text: title and description read against this head; no sentence contradicted, and the change (one scope sentence) alters nothing they describe.
- Overlap check: read HorizonThermodynamicsAndUnruh, TightBindingAlphaModelDimensionlessConstants (no roadmap on main is close); shared objects `Nreal`, `theta`, `CoherenceConstantSq` and its values (owner: TightBindingAlphaModelDimensionlessConstants, cited), `planckLengthSq`, `bitArea`, `bitAreaOfLength` (owner: HorizonThermodynamicsAndUnruh, cited).

Source independence: changed passages only; 1 passage compared with 0 sources (the README cites no external source at this head); largest share: none; the diff adds, removes or reorders no layer, so contents were not compared again.

Research link: none found. The README states that the framework and its definitions are proposed by this roadmap with no external source (scope note; 2.2; scope section); its References list Mathlib declarations only.

## Not verifiable

- The standard value `12 π / Λ` of the de Sitter horizon area was checked by computation (radius `√(3/Λ)`, area `4π · 3/Λ`), not against Gibbons and Hawking 1977, of which no legal copy was found at the earlier reviews.

Automatic checks set aside as false positives: four names in code font in 1.1 (the supplier's values of `CoherenceConstantSq` at 2, 3, 4 and its monotonicity) were read as claims that this roadmap's Lean file declares them; the sentence attributes them to the supplier roadmap by name and section, where they are declared.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; scope section, line 57) says its definitions and results are "proposed by this roadmap" with "no external source"; the References list only Mathlib declarations, and I found no refereed statement or later theory using them.
- **Scope.** Six of the eight statements are marked sanity checks by the README itself; the two suppliers are open pull requests by the same author, and no consumer is named.
- **Not tested.** The README cites no external source at this head, so wording and arrangement were compared with no source.
