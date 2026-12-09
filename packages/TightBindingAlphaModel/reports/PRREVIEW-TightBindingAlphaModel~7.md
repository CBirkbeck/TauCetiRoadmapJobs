# Review of TightBindingAlphaModel (pull request #4632 at 0e40733)

**Verdict:** needs changes

**Summary.** Needs changes: the supplier this head now cites, `TightBindingDiscreteLatticeAlphaModelDimensionlessGap`, itself defines and owns the quantity `coherenceConstantSq d - 1` (its `massConstantSq`, §5.2) and proves there the three facts that 1.1 states for `CM`, so `CM` has two owners and 1.1 cites the wrong sections for it. There is one finding and one small correction (the supplier's declaration names are spelled differently from the names cited here, and it has no `Nreal`); no format note. The scope question is left to the human reviewers as before.

## R01 (P2) — `CM` is the supplier's `massConstantSq`, which the supplier owns, yet this roadmap claims to own it and derives its values again from §3.1–§3.2

Two roadmaps would each declare and own the same real function, and an implementer of 1.1 would prove again what the supplier already lists as targets. The supplier at its open head defines `massConstantSq d = coherenceConstantSq d - 1` (Conventions, fourth bullet; `Suggested.lean`), states in §5.2 `massConstantSq 2 = 0`, `massConstantSq 3 = 0` and `0 < massConstantSq d` for `4 ≤ d` (`massConstantSq_two`, `massConstantSq_three`, `massConstantSq_pos`), lists `massConstantSq` among the objects it owns, and says of this roadmap "its `CM` is `massConstantSq` of 5.2". Here, 1.1 (line 18) says "Define `CM d := CoherenceConstantSq d - 1`" and obtains the same three facts from §3.1 and §3.2, and the first bullet of "Scope and ownership" (line 55) lists `CM` among what "this roadmap owns"; the scope note (line 5) calls `CM` a new definition proposed by this roadmap.

The smallest change: in 1.1 say that `CM` is the supplier's `massConstantSq` (§5.2) and cite §5.2 for `CM 2 = 0`, `CM 3 = 0` and `0 < CM d` for `d ≥ 4`; add §5.2 to the `*Needs:*` lines of 1.1 and 1.2; move `CM` from the first scope bullet (and from the list in the scope note) to the second bullet, with the supplier definitions that `Suggested.lean` repeats only so that it elaborates, and say so in its docstring. `bitsAvailable` and 1.2 are unaffected. The pull request's description then cites §5.2 as well.

## C01 — The supplier's declarations are spelled `coherenceConstantSq…`, and it has no `Nreal`

A reader who searches the supplier for the names cited in 1.1 finds none of four of them. At the supplier's head the function is `coherenceConstantSq` and the results are `coherenceConstantSq_two`, `coherenceConstantSq_three`, `coherenceConstantSq_four_eq` and `coherenceConstantSq_strictMonoOn` (lower-case initial; `geometricGap_four_pos` is as cited), while 1.1 (line 18) cites `CoherenceConstantSq_two`, `CoherenceConstantSq_three`, `CoherenceConstantSq_four_eq` and `CoherenceConstantSq_strictMonoOn`. The supplier's Conventions write `(d : ℝ) + 1` in full and define no `Nreal`, so the Conventions bullet (line 9, "from `TightBindingDiscreteLatticeAlphaModelDimensionlessGap`, Conventions"), the second scope bullet (line 56) and the docstring of `Nreal` in `Suggested.lean` ("supplier: …") attribute to it a definition it does not make. The formulas agree (`Nreal d = d + 1` substituted gives the supplier's expression term by term), so no statement changes.

Cite the four results under the supplier's spelling, and say that `Nreal` is a local abbreviation for `d + 1` and that the local `CoherenceConstantSq` is the supplier's `coherenceConstantSq` (or rename the local copy to match).

## Previous findings

- none: the previous report (of `4f9e0d5`) had no finding, small correction or format note; its only earlier point, C01, was recorded there as repaired, and the sentence it concerned (line 57) is unchanged at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `CM 2 = 0`, `CM 3 = 0` (changed citation) | d = 2; d = 3 | d=2: θ=π/3, (2·1/(3·¼))·((11/6)·¾ − 1) = (8/3)(3/8) = 1, CM = 0. d=3: θ=π/4, 2·(3·½ − 1) = 1, CM = 0 | true; supplier §5.2 states both as `massConstantSq_two/three` | R01 |
| 1.1 `0 < CM d` for `d ≥ 4` (changed citation) | d = 4; route for d ≥ 4 | `(99 − 42√5)/5` ≈ 1.01703, CM 4 ≈ 0.01703 = supplier's `(94 − 42√5)/5`; d ≥ 4: supplier 3.2 gives `1 < coherenceConstantSq d` | true; supplier §5.2 `massConstantSq_pos` is this statement | R01 |
| Local `CoherenceConstantSq` against supplier's `coherenceConstantSq` (changed attribution) | substitute `Nreal d = d + 1` | local `2(d−1)/(Nreal·cos²θ)·((Nreal²+2)/6·sin²θ − 1)` = supplier's with `(d+1)`; `theta` identical; junk d=0: 2, d=1: 0 on both | same function; names differ | C01 |
| 1.2 `1 ≤ bitsAvailable G hbar c 4 A ↔ bitArea ≤ A` (changed `*Needs:*`) | A = bitArea; A = bitArea/2; A < 0 | gate open at d=4 (CM 4 ≈ 0.017 > 0, 2 ≤ 4); ⌊1⌋₊ = 1 ≥ 1 and bitArea ≤ A; ⌊½⌋₊ = 0, false both sides; ⌊A/b⌋₊ = 0, false both sides | true for `0 < G, hbar, c` | none |

The rows for the untouched statements stand as in the previous review, of `4f9e0d5`.

- Source locators checked against the text: 0 (the README cites no external source; the sampled sections 1.1 and 1.2 cite the renamed supplier, read at its open head; 2.1–3.2 did not change).
- Cross-roadmap citations resolved at the supplier's open head: Conventions (third and fourth bullets), §3.1, §3.2, §5.2, "Scope and ownership"; five cited declaration names, of which one (`geometricGap_four_pos`) exists as spelled.
- Library declarations opened at the pin: 0 new (no line naming one changed).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Elaboration of `Suggested.lean`: 8 `sorry` warnings, nothing else; the change to it is three docstrings.
- Pull request text: title and description read against this head; they name the supplier under its new name with Conventions and §3.1–§3.2, as the head does; no sentence contradicted.
- Overlap check: read TightBindingDiscreteLatticeAlphaModelDimensionlessGap, HorizonThermodynamicsAndUnruh (no roadmap on main is close); shared objects: `coherenceConstantSq`, `theta` (owner: TightBindingDiscreteLatticeAlphaModelDimensionlessGap, cited), `massConstantSq` = `CM` (owner: TightBindingDiscreteLatticeAlphaModelDimensionlessGap §5.2; claimed here, R01), `planckLengthSq`, `bitArea` (owner: HorizonThermodynamicsAndUnruh, cited).

Source independence: changed passages only; 6 changed passages compared with 0 sources (the README cites no external source); against the supplier's text they share only the formula and the roadmap's name; largest share: none; the diff adds, removes or reorders no layer, so contents were not compared again.

Research link: none found. The README states that the framework and its definitions are proposed by this roadmap with no external source (scope note; 2.2; scope section); its References list Mathlib declarations only.

## Not verifiable

- The standard value `12 π / Λ` of the de Sitter horizon area was checked by computation (radius `√(3/Λ)`, area `4π · 3/Λ`), not against Gibbons and Hawking 1977, of which no legal copy was found at the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; scope section, line 57) says its definitions and results are "proposed by this roadmap" with "no external source"; the References list only Mathlib declarations, and I found no refereed statement or later theory using them.
- **Scope.** Six of the eight statements are marked sanity checks by the README itself; the two suppliers are open pull requests by the same author, and no consumer is named.
- **Not tested.** The README cites no external source at this head, so wording and arrangement were compared with no source.
