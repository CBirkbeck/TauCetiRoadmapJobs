# Review of SurfaceGroupCharacterVarieties (pull request #3797 at 4c8217a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 110 lines changed since `c5ac7ef`, and a check of the title and description against this head. The two small corrections of the previous review that lay in the folder are repaired: §0.7 now states the double-twist identities for every `k ∈ ℤ`, and §0.5 says that its sources give the complex case. The general identities, the new definitions `doubleTwistElem` and `doubleTwistPhi`, the odd-`k` Check and the steps of the new proof sketch were recomputed and hold; the title and description agree with the head. The folder is accepted, with no small correction and one format note; nothing is left for a human to decide beyond the final approval.

## N01 — `README.md` §1.3, line 615, still gives the locator "Definition 1.1.1 and the paragraph after it"

Untouched text. Lines 1091, 2108 and 2122 and the docstring of `exists_outAction_iff_commute` say "the remark after it"; the same wording would do here.

## Deferred findings

- D01 — resolved: the description as it stands on the pull request has no `depends-on` block; its prose names the three consumers as merging after this pull request.

## Previous findings

- C01 — repaired: "For `k ∈ ℤ` and `m = ⌊k/2⌋` let `W_k = (v u⁻¹)ᵐ (v⁻¹ u)ᵐ` for even `k` and `W_k = (v u⁻¹)ᵐ v u (v⁻¹ u)ᵐ` for odd `k`"; the three items are stated for `W_k`, the closed forms kept as the case `k = 4`.
- C02 — not repaired: deferred (D01); see the line under Deferred findings.
- C03 — repaired: "The places cited state items 1–3 over `ℂ`; their integral form over every commutative ring is what the reduction of the proof sketch gives".
- N01 — not repaired: line 615 still reads "Definition 1.1.1 and the paragraph after it" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| `doubleTwistPhi` against MPvL Definition 3.2 | `k = −4, 3, 5, 2`; Lean probe | `Φ₋₄ = S₋₃ = −X` and `Φ₃ = X − 1` proved in Lean; `Ψ₄ = X² − 2X`; `Φ₂ = S₀ = 1`; `f_j = S_{j−1}` | holds | none |
| Lean `k / 2`, `k % 2` on `ℤ` at negative `k` | `k = −3` | `(−3)/2 = −2`, `(−3) % 2 = 1` by `decide`: floor, as `m = ⌊k/2⌋` | holds | none |
| `doubleTwistElem` | `k = 4` in Lean; `k = 1, 3` at the Check pair | `W₄ = (v u⁻¹)²(v⁻¹u)²` by `simp`; `W₁ = v u = [[1,1],[−2,−1]]`; `W₃ = [[7,9],[−18,−23]]` | holds | none |
| `trSL_doubleTwist` | 100 random equal-trace pairs in `SL₂(𝔽_p)`, `p = 1000003`, `k = −9,…,9`; Check pair over `ℤ`, `k = −6,…,6` | both sides equal in 1900 of 1900 cases; `k = 3`: `−16 = 2 + 3·3·(−2)`; `k = 4`: `66 = 2 + 16·2·2` | holds | none |
| `doubleTwist_mul_sub_mul` | same pairs and `k` | 1900 of 1900; `k = 3`: `[[0,7],[14,0]] = 7(u − v)`, `7 = 1 − 3·1·(−2)`; `k = 4`: `q = −23` | holds | none |
| `doubleTwist_zpow_mul_sub_mul` | same pairs, `k = −9,…,9`, `n = −5,…,5` | all 1900 `k`-cases hold for all 11 `n` | holds | none |
| Hypothesis `tr u = tr v` | random pair with unequal traces, `k = 3, 4` | all three items fail | needed | none |
| Odd-`k` Check, last clause | `u v` in place of `v u`, Check pair | `v u⁻¹ · u v · v⁻¹ u = v u`, trace `0 ≠ −16` | holds; tells the two apart | none |
| Proof sketch, second item | 100 random equal-trace pairs | `M ↦ M u − v M` sends `1`, `X+Y`, `XY`, `vu`, `Xvu + vuY`, `XvuY` to multiples of `u − v` in 100 of 100; `X` alone and `Xvu` alone in 0 of 100; `S_{m−1}² − S_m S_{m−2} = 1` for `m = −4,…,4` | holds | none |
| §0.7 against MPvL Lemma 3.6, Proposition 3.7 | text at the locators | `y − r = c² − 2 − t` (`y = tr A²`, `r = tr A⁻¹B`, `A = v`, `B = u`); `F_{k,1} = 1 − Φ₋ₖΦ_{k−1}(y − r) = q_k`; `F_{k,n} = f_n F_{k,1} − f_{n−1}` | locators right | none |
| §0.5 sentence on the integral form | Goldman2009 Theorem A, §5.7 as read for the previous review | sources state `ℂ`; the reduction uses §§0.1, 0.3, 0.4 and the four-matrix identity, all with integer coefficients | holds | none |

The rows for the untouched statements stand as in the previous review, of `c5ac7ef`.

- Source locators checked against the text: MacasiebPetersenVanLuijk2011 (arXiv v1) equation (5), Definitions 3.1–3.2, Lemma 3.5, Lemma 3.6 with its proof (equations (7), (8)), Proposition 3.7 with (9), (10) and its proof (MacasiebPetersenVanLuijk2011 lines 418–422, 614–620, 634–750).
- Seeded sample: of its targets only §0.7 lies in the changed passages; checked as above. No locator of the README is flagged as unverified.
- Library: `doubleTwist` occurs nowhere in the pinned Mathlib or Tau Ceti; Mathlib `Polynomial.Chebyshev.S_sub_one`, `S_neg_two` used in the probe.
- Cross-roadmap citations resolved: TanglesLongKnotsAndSatellites §6.2 (its `wₖ = (ab⁻¹)ᵐ(a⁻¹b)ᵐ`, odd `(ab⁻¹)ᵐ ab (a⁻¹b)ᵐ`, equals `W_k` at `a ↦ v`, `b ↦ u`) and §6.4 item 5; GeometricTopologyPartII §7.2 (uses §0.7 at `k = 4`, as Downstream consumers says). Neither states `Φ_k` or the coordinate-free identities.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the folder changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 29 warnings, all ``declaration uses `sorry` ``, no error. `#check @name` on the five new or restated declarations: `R`, `[CommRing R]`, `h : trSL u = trSL v`, `k`, `n` all present, as in the README. One-tactic probe (`simp` with the unfoldings, `rfl`) closes none of the three theorems.
- Pull request text: title and description read against the head and the change against the base (a revision adding Layer 0, 21 declarations added, none removed, suppliers on main): every sentence agrees, including the general-`k` formulas, the two new definitions and the consumers.

Overlap check: read GeometricTopologyPartII and TanglesLongKnotsAndSatellites (open heads) for the changed passages; MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, MordellLawrenceVenkatesh, NonabelianLevelStructures (main) and SchurWeyl stand as read in the previous review, the change touching nothing they share. For the changed passages, the words `w_k` and Riley's polynomial are TanglesLongKnotsAndSatellites §§6.2–6.4's and cited, the polynomials `Φ_k` and the coordinate-free identities are owned here only. Nothing else is shared.

Source independence: changed passages only. 6 passages compared with 2 sources (MacasiebPetersenVanLuijk2011, Goldman2009), none shared beyond formulas; largest share of the changed locators MacasiebPetersenVanLuijk2011, 6 of 6; the diff adds, removes and reorders no layer, so the arrangement was not compared again (previous review: independent of Goldman2009).

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889 and Fricke, surveyed by Goldman 2009 for trace coordinates on Fricke spaces; §0.7 is the coordinate-free form, for every `k`, of Macasieb–Petersen–van Luijk 2011, Lemma 3.6 and Proposition 3.7, on character varieties of double twist knots. Rests on the README and on the three sources as read.

## Not verifiable

- The attributions "Fricke–Vogt" and "Horowitz" in the overview and in §0.5 carry no locator of their own (untouched text; as in the previous review).

## Source issues

- none

## For the human reviewers

- none
