# Review of WidthsOfFunctionClasses (pull request #3500 at 145d65d)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 64 lines changed since `0df9a56`: the three small corrections and two format notes of the previous review are all repaired, the two new route sentences (the flat vector of SNumbers SN-C20 in 2.1, the Schur–Horn theorem of Tau Ceti in 2.2) were checked against the supplier section and the pinned declaration and recomputed on small instances, and the file elaborates with its 18 `sorry` warnings only. Pinkus 1985 and Foucart–Rauhut 2013 remain unreadable behind a paywall, which, with the copied SNumbers definition, is left to the human reviewers.

## Previous findings

The previous review (of `0df9a56`) had no finding (no R-numbered remark). Its small corrections and format notes at this head:

- C01 — repaired: the route of 2.2 now reads "This is the Schur–Horn theorem of Tau Ceti, `LinearMap.IsSymmetric.exists_orthonormalBasis_re_inner_apply_self_eq_iff`, applied to a rank-`n` projection", and the declaration is in the `*Needs:*` line and under *From Tau Ceti*.
- C02 — repaired: the `*Needs:*` line of 2.1 reads "§2.4; SNumbers SN-C20 (the flat vector), SN-E05", with an SN-C20 entry under *From SNumbers*.
- C03 — repaired: the Check of Layer 4 reads "`#Γ₁(N) = 2N + 1` for `N ≥ 1`".
- N01 — repaired: the module docstring reads "which no statement below needs; some of them are declared in the modules imported above, the others are cited by module path".
- N02 — repaired: *From Mathlib* now lists `Real.inner_le_Lp_mul_Lq`, `Matrix.PosSemidef`, `Fintype.card_piFinset` and `Int.card_Icc`.

No repair introduced a new problem.

## Verified sound

Adversarial table, for the statements the changed text touches.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.1 route, flat vector (SN-C20) | `x+y+z=0` in `ℝ³` (`d = 2`, codimension 1); span of `(1,2,3)`; `d = 0` | `(1,−1,0)`: two coordinates `±1`, one off, `≤ n = 1`; `(1/3, 2/3, 1)`: one; zero vector: none needed | true; codimension `n` in `ℝᴹ` gives `d = M − n`, so at most `n` off `±1` | none |
| 2.2 route, Horn's lemma from Schur–Horn | `M = 2`, `n = 1`, `λ = (0.3, 0.7)`; `λ = (1.2, −0.2)`; `σ = (1,1)`, `n = 1` | prefix sums `0.7 ≤ 1`, `1 = 1`; projection on `(√0.3, √0.7)` has diagonal `(0.3, 0.7)`; `1.2 > 1` excluded on both sides; formula `(1/2)^(1/2)`, `λ = (½, ½)` gives `0.7071` | true; `j` largest entries `≤ min(j, n)` is the prefix condition of the declaration | none |
| 4.0 Check, `#Γ₁(N)` | `N = 0, 1, 2, 3` | count `0, 3, 5, 7`; `2N + 1` = `1, 3, 5, 7` | true with `N ≥ 1` | none |

The rows for the untouched statements stand as in the previous review, of `0df9a56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SNumbers SN-C20 | yes, on main | yes | in its proof: an `(n+1)`-dimensional subspace has a vector with all moduli `≤ 1`, at least `n + 1` equal to `1` (Pietsch 1974, Lemma 7.1); the README's `d = 0` case is trivial |
| 2.1 | SNumbers SN-E05 | yes, on main | yes | `aₙ` for `p < q < ∞`; its own route cites the flat vector of SN-C20 |

- Source locators checked against the text: 0 new; the changed passages cite Pinkus 1985 (Lemmas 2.3, 2.4, 2.8), not readable, and Pietsch 1974, Lemma 7.1, as SNumbers SN-C20 gives it. Of the seeded sample, 2.1 and 4.0 fall in the changed passages; their mathematics was recomputed (table).
- Library declarations opened at the pin (Tau Ceti f98bd9c, Mathlib 9a422c5, both unchanged): `LinearMap.IsSymmetric.exists_orthonormalBasis_re_inner_apply_self_eq_iff` (`TauCeti/Analysis/InnerProductSpace/SchurHorn.lean`): for symmetric `T` with `finrank 𝕜 E = n` and `d : Fin n → ℝ`, an orthonormal basis with diagonal `d` exists iff the prefix sums of the decreasing rearrangement of `d` are at most those of the eigenvalues and the sums agree; `Real.inner_le_Lp_mul_Lq`, `Matrix.PosSemidef`, `Fintype.card_piFinset`, `Int.card_Icc` resolved by the file's `#check` lines.
- Cross-roadmap citations resolved: 2 (table), in SNumbers on main; no open pull request drops SN-C20 or SN-E05.
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is checked as placed after its last supplier.
- Automatic checks: all passed apart from that placement notice. Elaboration: `Suggested.lean` with 18 `sorry` warnings and no other warning or error. No Lean statement changed (only the module docstring), so the one-tactic probe and the signature comparison of the previous review stand.
- Pull request text: the description already names SN-C20, the Schur–Horn declaration and the four Mathlib declarations; pins, counts (18 headlines, 8 definitions, 2 proved lemmas, 1 copy) and suppliers agree with the head. No change outside the roadmap folder against the base.

Overlap check: read SNumbers, CompressedSensingRecovery, OperatorIdeals; nothing shared. As in the previous review: SNumbers owns the definitions, the comparisons, the flat vector (SN-C20) and `aₙ` of diagonal maps for `q < ∞` (SN-E05), which 2.1 now cites; the change adds no object.

Source independence: changed passages only; 4 passages compared with 0 readable sources (the two added route sentences, the two added contract entries; set beside SNumbers SN-C20 and the docstring of the Tau Ceti declaration, own wording); largest share Pinkus 1985, about 22 of 39 locators, text and contents page not readable; no layer added, removed or reordered.

Research link: The headlines are stated in Pinkus 1985 (Tikhomirov's theorem, widths of diagonal maps), Carl 1981, Foucart–Rauhut 2013 (Kashin–Garnaev–Gluskin widths) and Kühn–Sickel–Ullrich 2015 as reported in Dũng–Temlyakov–Ullrich 2018, a survey of hyperbolic cross approximation; rests on the README's sources and the DTU text read.

## Not verifiable

- Pinkus 1985, every locator, including Chapter VI Lemmas 2.3, 2.4 and 2.8 of the changed routes of 2.1 and 2.2: Springer, paywalled.
- Foucart–Rauhut 2013, Theorems 10.14, 10.16 and Lemma 10.15: Birkhäuser, paywalled.
- Pietsch 1974, Lemma 7.1: cited through SNumbers SN-C20; not opened.

## Source issues

- **Misprint** in DTU2018 at §10.2, the sentence before (10.2.1) (arXiv v3: before (10.1), p. 150): the source says "Theorem (10.1)" for the theorem it contrasts with; it should be the theorem number of that section, without parentheses; affects nothing.

## For the human reviewers

- **Not tested.** Pinkus 1985 has the largest share of the locators (about 22 of 39) and its text and contents page could not be read; wording and arrangement were not compared with it, nor with Foucart–Rauhut 2013.
- **Licence.** `TauCetiRoadmap/WidthsOfFunctionClasses/Suggested.lean` lines 82–100 copy the definition `diagOp` verbatim from `TauCetiRoadmap/SNumbers/Suggested.lean`; the section comment credits Mario Ullrich and Apache 2.0. Whether that notice suffices is yours to decide.
