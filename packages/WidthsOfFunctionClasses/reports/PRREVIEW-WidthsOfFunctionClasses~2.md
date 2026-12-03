# Review of WidthsOfFunctionClasses (pull request #3500 at af2fe09)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine remarks of the previous review are repaired at this head, and the whole roadmap was reviewed again: every stated result was recomputed on small and degenerate instances, the eighteen Lean statements agree with the README, and none closes by one tactic. There are two small corrections and two format notes, none blocking. Pinkus 1985 and Foucart–Rauhut 2013 are behind a paywall, so their locators (most of the seeded sample) were not checked against the text; that and the copied SNumbers definitions are left to the human reviewers.

## C01 — The existence of the decreasing enumeration in 3.0 needs `d ≥ 1`

In the rearrangement target of 3.0 (README lines 328–330) the text says that for `sobolevWeight d s` and `mixedWeight d s` a bijection `e : ℕ ≃ (Fin d → ℤ)` with `|w (e i)|` nonincreasing exists. Both symbols are defined for every `d : ℕ`, and for `d = 0` the frequency set `Fin 0 → ℤ` has one element, so there is no such bijection (there `a₀ = 1` and `aₙ = 0` for `n ≥ 1`). Every headline that uses the rearrangement carries `1 ≤ d` or is the circle, so no stated result is affected, but an implementer who formalizes the sentence as written cannot prove it. Add "for `d ≥ 1`" to the sentence.

## C02 — Scope says 2.3 is routed through the pinned Tau Ceti declarations, but 2.3 names none

The Scope bullet on the pinned Tau Ceti (README lines 536–539) lists the approximation numbers, `lp.diagonalCLM`, `lp.singularValue_diagonalCLM` and the circle Sobolev spaces and says "the prose targets of 2.3 and 3.0 are routed through them". That is right for 3.0, whose route and `*Needs:*` line use `lp.singularValue_diagonalCLM` and `ContinuousLinearMap.singularValue_comp_linearIsometryEquiv` (the second is missing from the bullet). The route of 2.3 (lines 230–236) is a column-by-column best approximation, and its `*Needs:*` line names only SNumbers SN-A11 and SN-B01; of the listed declarations it uses only the definition of the approximation numbers. Say "the prose target of 3.0 is routed through them" and, if wanted, add the isometry invariance to the list. The description's sentence "Both steps are prose targets here (2.3, 3.0), routed through the pinned results above" has the same slip.

## N01 — "the matching lower bound" in Beyond this roadmap matches in order only

In the bullet on Theorem 10.2.2 of Dũng–Temlyakov–Ullrich (README lines 620–623): the lower bound there has another constant, `((3/d!)(2/(2 + ln 12))ᵈ)ˢ`, not `((3√2)ᵈ/(d−1)!)ˢ` (DTU2018 lines 7363–7371). "a lower bound of the same order" would be exact.

## N02 — The Check of 2.1 could give the value instead of a random search

The Check "a random search over 20000 hyperplanes gives `max ‖D x‖₁ ≥ 2.2490…`" (README lines 293–294) cannot be reproduced and only bounds the minimum from above. A direct minimization over hyperplane normals gives `c₁ = 2.2360680 = √5`, and the same for `d₁` over lines; the Check could say that.

## Verified sound

Adversarial table. "n.v." means the cited text could not be read (see Not verifiable); the mathematics was then checked independently, as the row says.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Tikhomirov, `kolmogorovNumber_subtypeL_eq_one` | `n = k = 0`; route | `d₀` = norm of inclusion = 1; Borsuk–Ulam supplier needs `finrank V < finrank M`: `n < n + 1`; gives `f(−x) = f(x)`, odd `P_ε` so `P_ε x = 0` | true; Pinkus n.v. | none |
| 1.2 `bₙ ≤ dₙ` | `id : ℓ₁³ → ℓ₂³`, `n = 1`; no `(n+1)`-dim subspace | `b₁ = 1/√2 = 0.70711` (equals `c₁`, hexagon section `x+y+z=0`), `d₁ = √(2/3) = 0.81650`; empty supremum `0 ≤ dₙ` | true; Pinkus n.v. | none |
| 1.3 `dₙ = bₙ` when `finrank X = n + 1` | non-injective `T`; `id : ℓ₂² → ℓ∞²`, `n = 1`; dim 2, `n = 0` | both 0; `γ = 1/√2` at `(1,1)/√2`; control `d₀ = ‖T‖` is the largest gain | true; Pinkus n.v. | none |
| 1.4 Carl | identity of `ℓ₂ᴹ`, `n = M` and `n = 1`; `n = 0`; route sums | `e_{M−1} ≥ 2^{−(M−1)/M} ≥ 1/2`; `n = 1`: `(M−1)^r/2` unbounded; vacuous; `R_j/ε_j = 4·2^r·2^{(J−j)(r+1)}`, radii sum `≤ 2B·2^{−Jr}` | true; DTU2018 line 4241, same `2ᵏ`-ball indexing (line 4178) | none |
| 2.0 `matrixCLM` | `[[1,1],[0,0]] : ℓ₁² → ℓ₂²`; `diagOp` | norm 1 (largest column), row norm `√2`; `diagOp p q σ = matrixCLM q p (diagonal σ)` from the two bodies | determines its object | none |
| 2.1 `kolmogorovNumber_diagOp` | `σ = (3,2,1)`, `ℓ₂ → ℓ₁`, `n = 1`; `id : ℓ∞² → ℓ₁²`; `id : ℓ₂² → ℓ₁²`; `n ≥ m` | `d₁ = 2.2360680` and `c₁ = 2.2360680` by direct minimization, `√5 = 2.2360680`; 1 = 1; 1 = 1; `0 = 0` | true; Pinkus n.v. | N02 |
| 2.1 Gelfand numbers (prose) | exponents under 2.4 | `diagOp q' p' σ`: `q' < p'`, `1/q' − 1/p' = 1/p − 1/q` | follows from 2.4 | none |
| 2.1 `singularValue_diagOp_top` | `m = 2`, `σ = 1`, `p = 1`, `n = 1` | `a₁ ≥ d₁ = 1`, truncation error 1 | true; SNumbers SN-E05 states `q < ∞` only | none |
| 2.2 `kolmogorovNumber_diagOp_one_two` | `σ = (3,2,1)`; `σ = (1, 0.3)`; `σ = 1`; `n = 0`; `σ = (1,0)` | minimization over lines: `1.6641006` = `6/√13`; `0.28735` = `0.3/√1.09`; `(M−n)/M` at `r = M`; `σ₀`; formula 1 against `d₁ = 0` | true; positivity needed; Pinkus n.v. | none |
| 2.3 `aₙ = dₙ` out of `ℓ₁ᴹ` (prose) | route; SN-A14 | `‖A − R‖ = max_j dist(A e_j, V) ≤ ‖π_V A‖`; SN-A14 is `dₙ(T) = aₙ(T ∘ Q_X)` | true; Pinkus n.v. | C02 |
| 2.4 transpose duality | types; `p = 1, q = ∞`; `N = 0` | `Aᵀ : ℓ_{q'}ᴺ → ℓ_{p'}ᴹ`, its dual is `A : ℓ_pᴹ → ℓ_qᴺ`; SN-C13 `dₙ(T') = cₙ(T)` for every `T`; both 0 | true; Pinkus, Foucart–Rauhut n.v. | none |
| 2.5 Pinkus's lower bound | `n = 0`; `n = 1`; `n = M − 1`; `M = 10, n = 3`; route | `1 ≤ 1`; `1/2` (line `(1,…,1)` gives `d₁ ≤ 1/2`); `1/M` (hyperplane `∑x = 0`); `0.3373864 > 0.2645751`; `M/(M−n) − 1 = n/(M−n)` | true; Pinkus n.v. | none |
| 2.6 `kolmogorovNumber_id_top_asymp` | `N = 2m`, `p = 2`, `m = 1, 10, 1000`; `m = N − 1`; exponent | `1`, `0.41148`, `0.041148`; `N^{−1/p}`; `1 − 1/p' = 1/p`; supplier 6.5 (`1 ≤ p' ≤ ∞`, `1 ≤ m < N`), 6.6 (`p' ≤ 2`, `m ≥ 1`) | true; Foucart–Rauhut n.v. | none |
| 3.0 multipliers and rearrangement | symbol 1; indicator of `S`; `d = 0` | `aₙ = 1`; 1 for `n < #S`, 0 after; one frequency, no `ℕ ≃ (Fin 0 → ℤ)` | sound for `d ≥ 1` | C01 |
| 3.1 circle | `n = 0..3`; `s = 0` | sorted `1 + k²`: 1, 2, 2, 5; `(n+1)/2` = 0, 1, 1, 2; all 1 | true; Pinkus n.v. | none |
| 3.2 two-sided bounds | `d = 1, 2, 3` enumerated; `d = 1` by hand; `n = 0`; `s = 0` | upper ratio min `2.2500006` (`n = 3998`), `2.7` (`n = 20`), `3.3932` (`n = 80`); lower ratio min `4`, `3`, `3.1748` at `n = 1`; `1 + ⌈n/2⌉² ≥ n²/9`; `0 < 1` | true | none |
| 3.3 sharp constant | `d = 1, 2, 3` | `n/value^{d/2}` = `1.99999975`, `3.14119`, `4.18550` against `2`, `π`, `4π/3`; Mathlib needs `F(rx) = r^{finrank} F(x)`: holds for `‖·‖^d` | true | none |
| 3.4 entropy order | lower constant; `s = 0`; scalars | `(1+d)^{−s/2} 2^{−s/d}/2`; `1/2 ≤ eₙ ≤ 1`; real `d_{2n} ≤` complex `dₙ = aₙ`; SN-D12 over `RCLike` | true; DTU2018 line 4329 (univariate) | none |
| 4.0 `hyperbolicCross`, `mixedWeight` | `N = 0`; `d = 0`; box; `Γ̃` at `N = 1` | empty; one point iff `N ≥ 1`; product `≤ N` forces `|k_j| ≤ N`; 9 against 1 | DTU2018 lines 922–931, 7383–7390 | none |
| 4.1 `card_hyperbolicCross` | brute force `d ≤ 3`, `0 ≤ N ≤ 12`; `d = 2`, `N = 0..6` | equal in all 52 cases; 0, 9, 21, 33, 49, 61, 81 | true | none |
| 4.1 bound (prose) and `tendsto_card_hyperbolicCross` | `d ≤ 3`, `N < 200`; `d = 1`; `d = 2` at `10³, 10⁴, 10⁵, 2·10⁵` | ratio to bound `≤ 1`, equal at `N = 1`; `(2N+1)/N → 2`; `4.6726`, `4.5023`, `4.4011`, `4.3783` | true; DTU2018 line 958 (order only) | none |
| 4.2 `tendsto_singularValue_mixedMultiplier` | `d = 1`; `s = 0`; `d = 2`, `s = 1` counted | limit `2ˢ` = 3.3 at `d = 1`; `1 → 1`; `m aₘ/log m` = `2.987`, `3.096`, `3.182`, `3.205` at `m` = 3.8·10⁵ … 1.2·10⁸, rising towards 4 | true; DTU2018 lines 7345, 7353 | none |
| Beyond: Theorems 10.2.2, 10.2.3, 6.1.3 | text | `m ≥ 27ᵈ`, `m > (12e²)ᵈ`; `d ≥ 2`, `2 ≤ m ≤ (d/2)4ᵈ`; three ranges, `0 < p < q ≤ ∞` | DTU2018 lines 7362–7378, 4207–4221 | N01 |

- Previous review, remark by remark: the `notes/` pointer is gone ("every number in them follows from the definitions by direct computation"): repaired. 2.3 now reads "a consequence of SNumbers SN-A14 … compose with the norm-one section": repaired. The module docstring names each prose target as a corollary "by one named input": repaired. Beyond now gives "`d ≥ 2` and `2 ≤ m ≤ (d/2) 4ᵈ`": repaired. The description says the post-pin declarations are "not named in the README", which the head confirms: repaired. The arXiv numbering is in References, the Scope bullet states only what the pinned Tau Ceti has, the two symbol bounds have docstrings and `matrixCLM` is `Matrix.toLpLin`, and the Check of 3.2 says "infimum `2.25`": all four notes repaired.
- Source locators checked against the text: 14 of Dũng–Temlyakov–Ullrich in the arXiv version, and the README's map between the two numberings (all eleven arXiv numbers exist with the stated content); 0 of about 22 for Pinkus and 0 of 3 for Foucart–Rauhut.
- Library declarations opened at the pin: `lp.singularValue_diagonalCLM` (`ApproximationNumber/Diagonal.lean:42`, antitone `‖d i‖` on `ℕ`), `ContinuousLinearMap.singularValue_comp_linearIsometryEquiv` (`ApproximationNumber/Isometry.lean:68`), `lp.diagonalCLM` (`Lp/Diagonal/Basic.lean:38`), `TauCeti.coveringNumber_le_of_subset_closedBall` (`CoveringNumber.lean:143`), `TauCeti.CircleSobolev.weight`, `inclusion` (`Sobolev/Circle/Basic.lean:88, 592`), Mathlib `ZLattice.covolume.tendsto_card_le_div'` (`ZLattice/Covolume.lean:374`), `Matrix.toLpLin` (`Normed/Lp/Matrix.lean:30`). The pinned Tau Ceti has no Kolmogorov, Gelfand, Bernstein or entropy numbers.
- Cross-roadmap citations resolved: 23 SNumbers ids on main (the five copied definitions have the bodies of its Lean file, which declares them in the namespace `ContinuousLinearMap`, so no name is shared); TopologicalCombinatorics §4.1; SieveMethodsAndPrimePatterns §1.1 (ordered-divisor majorant, `k ≥ 1`, `Z ≥ 1`); ArithmeticDirichletSeriesPartII §5.1; AnalyticNumberTheoryPartI §3.12a; QuasiMonteCarloSparseGridsAndTractability §4.1, §4.3, §4.4, Layer 6; MathematicalStatisticsAsymptotic §3.2; CompressedSensingRecovery §6.1, §6.5, §6.6 and ParametricApproximationAndModelReduction §1.1 at their open heads.
- Dependency check: `depcheck: 34 roadmaps, 259 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` with 18 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`, `le_rfl`, `aesop`) on a copy: closed 0 of 18.
- Elaborated signatures of the 33 declarations compared with the README statements: none lost a binder; the subtraction in 2.2 is in `ℝ`, the `d − 1` of 4.1 and 4.2 is guarded by `1 ≤ d`; no change.
- Headlines of the Summary: all stated in `Suggested.lean` except the Gelfand numbers of 2.1 and the bound `3ᵈ N (1 + log N)^(d−1)`, which the module docstring names as corollaries of stated headlines by 2.4 and by the supplier's divisor-sum bound.
- No change outside the roadmap folder; the description agrees with the head apart from the sentence in C02.

Overlap check: read SNumbers, CompressedSensingRecovery, OperatorIdeals (no folder of that name on main; nothing to read); nothing shared. SNumbers owns the definitions and the approximation numbers of diagonal maps (SN-E04, SN-E05 for `q < ∞`) and has neither `bₙ ≤ dₙ` (SN-B12 is for injective sequences) nor the Kolmogorov numbers of diagonal maps; CompressedSensingRecovery owns the Gelfand widths of `ℓ₁` balls, 2.6 only their dual; ParametricApproximationAndModelReduction owns widths of sets.

Source independence: 11 passages compared with 1 source (Dũng–Temlyakov–Ullrich, arXiv version), none shared beyond formulas; largest share Pinkus, about 22 of 39 locators; Pinkus's text and contents page could not be read, and by the chapter numbers the README itself cites (Layer 1 ↔ Ch. II with DTU §6.1, Layer 2 ↔ Ch. VI with Foucart–Rauhut, Layer 3 ↔ two citations of Ch. IV, Layer 4 ↔ DTU) the layers do not follow a run of its chapters.

Research link: The headlines are stated in Pinkus 1985 (Tikhomirov's theorem, widths of diagonal maps), Carl 1981, Foucart–Rauhut 2013 (Kashin–Garnaev–Gluskin widths) and Kühn–Sickel–Ullrich 2015 as reported in Dũng–Temlyakov–Ullrich 2018, a survey of hyperbolic cross approximation; rests on the README's sources and the DTU text read.

## Not verifiable

- Pinkus 1985, every locator (Ch. II §7, Thms 1.5, 2.1, 3.4, Prop. 1.6, Example 1; Ch. IV Thm 4.1, Cor. 4.3; Ch. VI Prop. 1.1, Thms 2.2, 2.7, 2.13, Lemmas 2.3, 2.4, 2.8, Cor. 2.11; Ch. VII Thms 1.1, 2.1), which covers the sampled targets 1.1, 1.2, 1.3, 2.3, 2.4, 2.5, 3.0, 3.1: Springer, paywalled; the sources service found no legal copy, and the publisher's page asks for a login.
- Foucart–Rauhut 2013, Theorems 10.14, 10.16 and Lemma 10.15 (sampled targets 2.4, 2.6): Birkhäuser, paywalled.
- Dũng–Temlyakov–Ullrich 2018, the book's page numbers and three-level numbering: only the arXiv version was readable; the statements were checked there.
- Carl 1981, Schütt 1984, Kühn–Sickel–Ullrich 2015: the README cites them through DTU and says they were not read; not opened.
- The description's claims about Tau Ceti after the pin: outside the pinned library, not checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Pinkus 1985 has the largest share of the locators (about 22 of 39) and its text and contents page could not be read; wording and arrangement were not compared with it, nor with Foucart–Rauhut 2013.
- **Licence.** `TauCetiRoadmap/WidthsOfFunctionClasses/Suggested.lean` lines 67–122 copy five definitions verbatim from `TauCetiRoadmap/SNumbers/Suggested.lean`; the section comment now credits Mario Ullrich and Apache 2.0. Whether that notice suffices is yours to decide.
