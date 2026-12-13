# Review of ArithmeticStatisticsPartI (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three citations that now read EllipticCurves §8.1 and §8.2 resolve at this head, where the same pull request divides EllipticCurves Layer 8 into sections. §8.1 defines the minimal pair as this README describes it, and §8.2 records the failure of bounded-height finiteness on rational short models; no statement, locator, layer or Lean declaration changes, and the previous review raised no finding. Accepted, with three small corrections and no format note, none blocking: one on the changed sentence of §0.4, and two on untouched text of §0.4 for a separate pull request. Nothing is left for a human to decide.

## C01 — The changed sentence of §0.4 names EllipticCurves once and then cites its objects as bare "Layer 8", although each of them now has its own section

In the first unit of §0.4 (README line 699), only the first citation of the sentence was repointed. The citation in the sense of EllipticCurves §8.1 is followed by "By Layer 8's `exists_minimalPairModel` and `minimalPairModel_unique`", "Layer 8's shortEquationHeight" and "Layer 8's bounded-height finiteness". This README has only a Layer 0, so a reader of this line alone has to infer whose Layer 8 is meant. All three objects now lie in one section each: existence and uniqueness are in EllipticCurves §8.1, and the height and the finiteness theorem are in §8.2. The description's rule that "Citations elsewhere that name a single section's title or object now name that section" is therefore not yet met in this folder. Would "EllipticCurves §8.1's `exists_minimalPairModel` and `minimalPairModel_unique`", "§8.2's shortEquationHeight" and "§8.2's bounded-height finiteness" do? The untouched paragraph and API bullets after it (lines 701–725) use the same bare "Layer 8" and can take the same repair whenever that text is next edited.

## C02 — Untouched text: the *Needs:* line of "Elliptic curves over q ordered by height" (§0.4, README line 727) lists no EllipticCurves section

The unit's statement takes its carrier, its height and its Northcott property from EllipticCurves: the minimal-pair predicate, existence and uniqueness (§8.1), and the height and bounded-height finiteness (§8.2). Its *Needs:* line, however, lists only §0.1, §0.3 and five Mathlib declarations. Elsewhere this README lists the sections of other roadmaps in its *Needs:* lines (for example §0.8 at line 1147 and §0.18 at line 1861), so a reader who goes by the *Needs:* line misses this supplier. The repair is to add "EllipticCurves §§8.1–8.2" to that line.

## C03 — Untouched text: "(requested from Layer 8)" in the proof route of §0.4 (README line 725) is out of date

The proof route calls the finiteness of minimal-pair equations of bounded height "requested from Layer 8", which reads as if nobody yet owns it. EllipticCurves §8.2 states that theorem at this head, with the same three conditions (minimal pair, elliptic over `ℚ`, bounded `max(4|a₄|³, 27a₆²)`). Tau Ceti at the pin proves a stronger form, `WeierstrassCurve.finite_minimalPairEquations_bounded_height` in `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, which drops the ellipticity condition and so contains this route's set. The parenthesis would read "(EllipticCurves §8.2; in Tau Ceti `WeierstrassCurve.finite_minimalPairEquations_bounded_height`)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 Check, line 101: rational Weierstrass equations break finiteness (EllipticCurves §8.2) | minimal pair `(−16, 16)`, rescaled by `u = 2, 3` | `H = max(16384, 6912) = 16384`; `u=2`: `(−1, 1/4)`, `H = 4 = 16384/2¹²`; `u=3`: `16384/3¹² ≈ 0.031`; infinitely many models with `H ≤ 4` | true; §8.2 states it | none |
| §0.1 Check, line 101: `x ↦ |x|` on `ℚ` not Northcott | `{x ∈ ℚ : |x| ≤ 1}` | contains every `1/n`, `n ≥ 1`: infinite | true | none |
| §0.4 line 699: carrier = minimal pairs (EllipticCurves §8.1) | `(16, 64)`, `(−1, 0)`, `(0, 64)`, `(0, 0)` | `2⁴∣16, 2⁶∣64`: not minimal, gives `(1,1)`, `H = 27`; `(−1,0)` minimal; `(0,64)` → `(0,1)`; `(0,0)` fails minimality and `Δ ≠ 0` | agrees with §8.1, Tau Ceti `IsMinimalPairNF` | none |
| §0.4 line 699: `4I³ − J² = −27(4A³ + 27B²)`, `Δ(I,J) = Δ_E/16` | `y² = x³ − x`: `(A,B) = (−1,0)` | `(I,J) = (3,0)`; `4·27 − 0 = 108 = −27·(−4)`; `Δ(I,J) = 4`; Mathlib `Δ_E = −16·(−4) = 64 = 16·4` | true | none |
| §0.4 line 699: invariants eligible, case (a) | `(3,0)`, `(0,−27)` | `3 ∣ 3`, `27 ∣ 0`; `3 ∣ 0`, `27 ∣ −27`: [1] Thm 1.7(a) | true | none |
| §0.4 line 807: `27·H(E) = 4·H(ofCurve E)` | `y²=x³+1`; `y²=x³+x` | `27·27 = 729 = 4·729/4`; `27·4 = 108 = 4·27` (with `|I|³`; `I³` gives `max(−27,0) = 0`) | true; absolute value needed | none |
| §0.4 line 807: Prop 2.10 sign split | `Δ > 0` vs `Δ < 0` | [1] Prop 2.10(a) counts positive, (b) negative discriminant; `Δ > 0` ⇔ 0 or 4 real roots | agrees | none |
| §0.4 locators of the changed units | [1] arXiv v3 | §1.1 printed p. 1 (minimal pair, `H`); (48)–(49) p. 22; (3)–(6) p. 7; Thm 1.7 pp. 4–5; Lemma 2.9 and Prop 2.10 p. 14 | all found as cited | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 Checks (line 101) | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: rescaling divides `H` by `|u|¹²`, finiteness false on bare rational short models | added by this pull request in EllipticCurves |
| §0.4 elliptic curves over ℚ ordered by height (line 699) | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: `IsShortNF` and no prime with `ℓ⁴ ∣ a₄`, `ℓ⁶ ∣ a₆`; existence and uniqueness | same |
| same unit, "Layer 8's" height and finiteness | EllipticCurves Layer 8 (§8.2) | yes | yes: `shortEquationHeight`, finiteness with `IsMinimalPairNF ∧ IsElliptic ∧ H ≤ X` | C01 |
| §0.4 invariants height and eligible pairs (line 807) | EllipticCurves §8.1 | yes | yes: the minimal pair `(A, B)` | none |

- Source locators: 9 checked against [1] (arXiv:1006.1002v3), at the printed pages, for the two changed units of §0.4; the other seeded targets (§§0.5–0.8, 0.12, 0.13, 0.17–0.19, 0.21–0.24) lie outside the changed text and were not reopened; the README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean` (`shortEquationHeight` :108, `IsMinimalPairNF` :196, `MinimalPairModel` :292, `exists_minimalPairModel` :341, `minimalPairModel_unique` :402, `naiveHeight_variableChange` :444, `finite_minimalPairEquations_bounded_height` :477); Mathlib `Mathlib/AlgebraicGeometry/EllipticCurve/NormalForms.lean` (`Δ_of_isShortNF` :216, `exists_variableChange_isShortNF` :271).
- Cross-roadmap citations resolved: the 4 changed ones above. Main has not changed EllipticCurves since the merge base, and no roadmap on main cites EllipticCurves §8.1 or §8.2 in another sense. The only other pull request changing this roadmap (#5417) leaves its README identical to main, so the two do not conflict.
- Record: merge base and head have the same headings (Layer 0, §§0.1–0.24, Supporting constructions); no layer, item or id removed or retitled; the diff changes three citation strings only.
- Automatic checks: every check passed; the only note is the bare `import Mathlib`, which is form and not raised. Changes outside the folder: the 86 other changed READMEs all belong to folders this pull request owns, and no other file changes.
- Dependency check output: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` exits 0 with 13 `declaration uses sorry` warnings and nothing else. `Suggested.lean` is not in the diff, so its signatures, headlines and padding stand as in the previous reviews.
- Pull request text: the folder's change is covered by the sentence on citations (see C01); "against `main` it changes 87 READMEs" matches the 87 changed files. No section is removed or renumbered here, and no headline or supplier is added or dropped.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (each cites Part I as the owner of families, invariant heights, the binary-quartic interface, the cubic supplier conventions and squarefree residue counts).

Source independence: changed passages only; 3 changed lines compared with 1 source ([1] §1.1, p. 1 and §3, p. 22): they share only the formulas and the standard terms "minimal pair" and "height". Largest share [1], 36 of about 153 locators. No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height, the invariants `(−3A, −27B)` and the height `H′`. Bhargava–Shankar (2015) use exactly these to prove that the average size of the 2-Selmer group is 3 over every large family (their Theorem 3.1). Based on the README's summary and [1] §3.

## Not verifiable

- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages, which were checked.

## Source issues

- **Misprint** in [1] at §3, the display after (48), printed p. 22: the source writes the curve height as `4/27` times the maximum of `I(E)³` and `J(E)²/4`, without an absolute value; it should be `|I(E)|³`, as in (49) on the next line (for `A = 1`, `B = 0` the printed form gives 0, not 4); affects nothing.

## For the human reviewers

- none
