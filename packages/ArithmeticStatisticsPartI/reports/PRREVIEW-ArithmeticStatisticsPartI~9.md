# Review of ArithmeticStatisticsPartI (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The three citations that now read EllipticCurves §8.1 and §8.2 were resolved against EllipticCurves at this head, where the same pull request divides Layer 8 into sections: §8.1 defines the minimal pair as this README describes it, and §8.2 states the height and records that bounded-height finiteness fails on rational short models. No statement, locator, layer or Lean declaration changes, and the previous review raised no finding. Accepted, with three small corrections and no format note, none blocking: one on the changed sentence of §0.4 and two on untouched text of §0.4, all three carried over unrepaired from the previous review. Nothing is left for a human to decide.

## C01 — The changed sentence of §0.4 names EllipticCurves once and then cites its objects as bare "Layer 8", although each of them now has its own section

In the first unit of §0.4 (README line 699), only the first citation of the sentence was repointed. After "in the sense of EllipticCurves §8.1" it goes on with "By Layer 8's `exists_minimalPairModel` and `minimalPairModel_unique`", "Layer 8's shortEquationHeight" and "Layer 8's bounded-height finiteness". This README has only a Layer 0, so a reader of this line has to infer whose Layer 8 is meant, and each of the three objects now lies in one section: existence and uniqueness in EllipticCurves §8.1, the height and the finiteness theorem in §8.2. The description's rule, "Citations elsewhere that name a single section's title or object now name that section", is therefore not yet met in this folder. Would "EllipticCurves §8.1's `exists_minimalPairModel` and `minimalPairModel_unique`", "§8.2's shortEquationHeight" and "§8.2's bounded-height finiteness" do? The untouched paragraph and API bullets after it (lines 701–725) use the same bare "Layer 8" and can take the same repair when that text is next edited.

## C02 — Untouched text: the *Needs:* line of "Elliptic curves over q ordered by height" (README §0.4, line 727) lists no EllipticCurves section

The unit takes its carrier, its height and its Northcott property from EllipticCurves: the minimal-pair predicate with existence and uniqueness (§8.1), and the height with bounded-height finiteness (§8.2). Its *Needs:* line lists only §0.1, §0.3 and five Mathlib declarations, while other units of this README do list the sections of other roadmaps they use (§0.8 at line 1147, §0.18 at line 1861). A reader who goes by the *Needs:* line misses this supplier. The repair is to add "EllipticCurves §§8.1–8.2" to that line.

## C03 — Untouched text: "(requested from Layer 8)" in the proof route of §0.4 (README line 725) is out of date

The proof route calls the finiteness of minimal-pair equations of bounded height "requested from Layer 8", which reads as if nobody yet states it. EllipticCurves §8.2 states that theorem at this head with the same three conditions (minimal pair, elliptic over `ℚ`, bounded `max(4|a₄|³, 27a₆²)`), and Tau Ceti at the pin proves a stronger form, `WeierstrassCurve.finite_minimalPairEquations_bounded_height` in `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, without the ellipticity condition. The parenthesis would read "(EllipticCurves §8.2; in Tau Ceti `WeierstrassCurve.finite_minimalPairEquations_bounded_height`)".

## Verified sound

Previous review (at 233ef48): no finding to repair. Its small corrections C01–C03 are not repaired at this head (the folder's text is the same as at 233ef48; the only change since is in AdicCoefficientsAndComparisons) and are carried above.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 Check, line 101: rational Weierstrass equations break finiteness (EllipticCurves §8.2) | minimal pair `(−16, 16)` rescaled by `u = 2, 3` | `H = max(4·4096, 27·256) = 16384`; `u=2`: `(−1, 1/4)`, `H = max(4, 27/16) = 4 = 16384/2¹²`; `u=3`: `16384/531441 ≈ 0.031` | true; §8.2 states it with the same example | none |
| §0.1 Check, line 101: `|x|` on `ℚ` not Northcott | `{x : |x| ≤ 1}` | contains all `1/n`: infinite | true | none |
| §0.4 line 699: carrier = minimal pairs (EllipticCurves §8.1) | `(−16, 0)`, `(−1, 0)`, `(0, 64)`, `(0, 0)` | `2⁴∣16, 2⁶∣0`: not minimal, reduces to `(−1,0)`; `(0,64)` → `(0,1)`; `(0,0)`: every `ℓ` divides, and `Δ = 0` | agrees with §8.1 and Tau Ceti `IsMinimalPairNF` | none |
| §0.4 line 699: `4I³ − J² = −27(4A³+27B²)`, `Δ(I,J) = Δ_E/16` | `(A,B) = (−1,0)`; `(0,1)` | `(3,0)`: `108 = −27·(−4)`, `Δ(I,J) = 4`, `Δ_E = 64`; `(0,−27)`: `−729 = −27·27`, `Δ(I,J) = −27`, `Δ_E = −432` | true | none |
| §0.4 line 699: invariants eligible, Theorem 1.7(a) | `(3,0)`, `(0,−27)` | `3∣I`, `27∣J` in both | true | none |
| §0.4 line 807: `27·H(E) = 4·H(ofCurve E)` | `y²=x³+1`; `y²=x³+x` | `27·27 = 729 = 4·(729/4)`; `27·4 = 108 = 4·27` (needs `|I|³`: `I = −3`) | true | none |
| §0.4 line 807: sign split of Proposition 2.10 | `Δ > 0`, `Δ < 0` | [1] Prop. 2.10 counts `N⁺` and `N⁻` of eligible pairs by sign of discriminant | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 Checks (line 101) | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: rescaling divides the height by `|u|¹²`; finiteness false on bare rational short models | section added by this pull request |
| §0.4 Elliptic curves over ℚ ordered by height (line 699) | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: `IsShortNF` and no prime with `ℓ⁴ ∣ a₄`, `ℓ⁶ ∣ a₆`; existence and uniqueness | same |
| same unit, "Layer 8's" height and finiteness | EllipticCurves Layer 8 (§8.2) | yes | yes: `shortEquationHeight`; finiteness for `IsMinimalPairNF ∧ IsElliptic ∧ H ≤ X` | C01 |
| §0.4 Invariants height and eligible pairs (line 807) | EllipticCurves §8.1 | yes | yes: the minimal pair `(A, B)` | none |

- Source locators: 6 checked in [1] (arXiv:1006.1002v3; BS10 lines 195, 718, 720, 1205–1215): Theorem 1.7 p. 4, Lemma 2.9 and Proposition 2.10 p. 14, (47)–(49) and `27H = 4H′` p. 22. Of the seeded sample, §0.1 and §0.4 contain changed text and were checked there; the other targets (§§0.6, 0.8–0.11, 0.13–0.16, 0.20, 0.21, 0.23, 0.24) are untouched and unaffected. The README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean` (`shortEquationHeight`, `IsMinimalPairNF`, `exists_minimalPairModel`, `minimalPairModel_unique`, `naiveHeight_variableChange`, `finite_minimalPairEquations_bounded_height`); Mathlib `Mathlib/AlgebraicGeometry/EllipticCurve/NormalForms.lean` (`exists_variableChange_isShortNF`).
- Cross-roadmap citations resolved: the 4 above, at this head. Main has not changed EllipticCurves or this folder since the merge base; a trial merge of main into this head is clean. The other open pull request changing this roadmap (#5417) merges cleanly with this one.
- Record: merge base and head have the same layer and headings; nothing removed, retitled or renumbered; the diff changes three citation strings.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Changes outside the folder: 86 other READMEs, all in folders that are this pull request's own.
- Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else. The file is not in the diff, so headlines, signatures and padding stand as accepted on main.
- Pull request text: the folder's change falls under the sentence on citations (see C01); "against `main` it changes 87 READMEs" matches the 87 changed files; no section, headline or supplier is added or dropped here.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (each names Part I as owner of the families, invariant heights, eligibility classification, cubic conventions and squarefree residue counts it uses; Part II names Part I §0.4 as owner of the elliptic-family height).

Source independence: changed passages only; 3 changed lines compared with 1 source ([1] §1.1 and §3, p. 22): only formulas and the standard terms "minimal" and "height" are shared. Largest share [1], 36 of about 153 locators (count of the previous round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

## Not verifiable

- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages, which were checked.

## Source issues

- **Misprint** in [1] at §3, the display between (48) and (49), printed p. 22: the source writes the curve height as `4/27` times the maximum of `I(E)³` and `J(E)²/4`, with no absolute value; it should be `|I(E)|³`, as in (49) (for `A = 1`, `B = 0` the printed form gives 0, not 4); affects nothing.

## For the human reviewers

- none
