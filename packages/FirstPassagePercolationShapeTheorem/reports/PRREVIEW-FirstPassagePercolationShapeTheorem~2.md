# Review of FirstPassagePercolationShapeTheorem (pull request #6081 at 024021b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three remarks of the previous review are repaired (the new target 1.3 identifies the almost sure and `L¹` limit in each lattice direction with the infimum of means; 2.2 now names the lattice graph and proves the edge bijection; the outside formalisations carry their commits). Every statement of 1.1–3.5, the new 1.3 included, was recomputed on its degenerate cases and every route followed step by step without finding a false sentence; all locators into Auffinger–Damron–Hanson and Cerf–Théret were read at the text. There is no small correction and one format note, not blocking; one licence point is left for the human reviewers.

## N01 — Three of the copied definitions are named nowhere in the README

`stepVec`, `pathEnd` and `pathWeight` of `Suggested.lean` appear in the README only as "lattice paths (lists of unit steps), their travel times" (Conventions, "Paths and passage times"); naming them there, as SubadditiveAndMultiplicativeErgodicTheorems §7.2 does, would let a reader match each copy to the declaration it is to be replaced by.

## Verified sound

Previous review (at c64ad18), remark by remark:

- C01 (no target identified `μ` on lattice points with the almost sure limit of SubadditiveAndMultiplicativeErgodicTheorems §7.2): repaired. 1.3 now reads "almost surely, for every `x ∈ ℤ^d` at once, `T(0, n x) / n` converges to `(timeConstantAt ν x).toReal`", with §2.1, §2.4, §7.2 on its `*Needs:*` line and the Lean statement `tendsto_passageTime_div_timeConstantAt`; step 1 of 3.2 cites it.
- C02 (the lattice graph used in 2.2 was not listed): repaired through the library declaration. The `*Needs:*` line of 2.2 lists "Tau Ceti `TauCeti.latticeGraph`, `TauCeti.latticeGraph_adj_iff_exists`", and step 1 says "Sending the edge `(i, z)` to the graph edge `{z, z + eᵢ}` is a bijection onto the edges of that graph", with the argument.
- N01 (no commits for the outside formalisations): repaired; each of the five bullets of "Prior formalization" carries a commit.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `passageTime`, `timeConstant` (copies) | compared with the supplier's `Suggested.lean` on main | five bodies identical; `[NeZero d]` absent from the first four there too | agree | none |
| `timeConstantAt`, `timeConstantFun` | `x = e₀`; `x = 0`; `d = 1` with `E τ = ∞`; `n = 0` term | same infimum as `timeConstant`; `x = 0`: `0`; `d = 1`: `E τ·\|x\|`, `∞·0 = 0` at `x = 0`; `n = 0`: `0/0 = 0`, no effect on the limit | sound | none |
| 1.1 seminorm | route steps 3–6; point mass `c`; `d = 1` | `\|m⌊ny⌋ᵢ − n⌊my⌋ᵢ\| < max(m, n)`; Cauchy bound `d μ(e₀)(1/n + 1/m)`; `⌊n(y+y')⌋−⌊ny⌋−⌊ny'⌋ ∈ {0,1}`; point mass: `c‖y‖₁` | true | none |
| 1.2 zero or a norm | point mass `c`, `d = 2`, `y = e₀`, `e₀ + e₁`; `d = 1` | `c ≤ c ≤ c`; `c < 2c ≤ 2c`; `d = 1`: both sides `E τ·\|y\|`; `2\|yᵢ\| μ(e₀) = μ(y − y') ≤ 2 μ(y)` | true | none |
| 1.3 limit in lattice directions | `x = 0`; `d = 1`; `E Y = ∞` with `P(τ > t) = t^(−1/4)`, `d = 2` | `x = 0`: `0 → 0`; `d = 1`: strong law, limit `E τ·\|x\|`; `P(Y > t) = t^(−1)`, `E Y = ∞`, `toReal` gives `0` while `limsup = ∞` | true; hypothesis needed | none |
| 2.1 Hammersley–Welsh | point mass; `d = 1`; uniform on `{1, 2}`, `a = 1`, `b = 2`, `n = 3` | `c = c`; `d = 1`: equality; `n > 2a/(b−a) = 2`; probability `2⁻³·2⁻⁵ = 1/256`; `6` against `5`; bound `3/2 − 1/768` | true; both hypotheses needed | none |
| 2.2 positivity | `δ₀`; `d = 1`; `(δ₀ + 3δ₁)/4` on `ℤ²` | `(2d−1)·1 ≥ 1`; `3φ(λ) = 3/4 + (9/4)e^(−λ) < 1 ⇔ λ > log 9`; tail sum `(2d/(2d−1)) rⁿ/(1−r)`; `P(Y > 0) = (1−ν{0})^(2d)` | true | none |
| 3.1 local bound | point mass; pair `x = y = 0`; Chernoff exponent | `c‖y−x‖₁ ≤ cε‖x‖₁`; pair `(0,0)` has probability `1` but is one term; `−(1+log M)ε‖x‖₁ + k log M ≤ −ε‖x‖₁` | true | none |
| 3.2 uniform convergence | point mass; `d = 1`; `x = 0`; estimate of step 2 | quotient `0`; `0/0 = 0` at `x = 0`; `‖yₙ − y'ₙ‖₁ ≤ o(‖yₙ‖₁) + η‖yₙ‖₁ + ‖z'‖₁ ≤ 3η‖yₙ‖₁`; total `(3C + 1 + 3μ(e₀)) η` | true | none |
| `limitShape`, `wetRegion` | `t < 0`; point mass `c > 0` | empty; `{‖y‖₁ ≤ 1/c}` and `{c‖⌊y⌋‖₁ ≤ t}` | sound | none |
| 3.3 shape theorem | `ε = 3`, point mass; `μ ≡ 0`, `d ≥ 2`; both inclusions | `c⌊2t/c⌋ > 2t − c ≥ t` for `t ≥ c`; a path into a block of weight-1 edges of radius `t + 1` costs `≥ ⌊t+1⌋ > t`; `μ(ty)/t ≤ 1/(1 − dδ/μ(e₀)) + dμ(e₀)/t` | true; `ε < 1`, `μ(e₀) > 0` needed | none |
| 3.4 zero time constant | `δ₀`; `M < 0`; route constant | `B(t) = ℝ^d`; empty ball; `(tM + 1)/(2(M + 1)) ≤ t` for `t ≥ 1` | true | none |
| 3.5 necessity | `d = 2`, `P(τ > t) = t^(−1/2)`; `d = 0`; `C < 0`; count | `P(Y > t) = t⁻²`, `E Y = 2`, `E Y² = 1 + ∫ 2/t = ∞`; `d = 0`: integrand `0⁰ = 1`, hypothesis false; even integers in `(−a, a)`: `2⌈a/2⌉ − 1 ≥ a − 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes, on main | yes | definitions, `passageTime_le_add`, `passageTime_translate`, finiteness under `E T(0, e₀) < ∞` |
| 1.3 | SubadditiveAndMultiplicativeErgodicTheorems §2.1 | yes | yes | `IsSubadditiveProcess`, terms `n ≥ 1`, any map |
| 1.3 | SubadditiveAndMultiplicativeErgodicTheorems §2.4 | yes | yes | `IsSubadditiveProcess.tendsto_L1` is declared in its `Suggested.lean`: integrable terms, rate above `⊥`, `∫ g` equals the rate |
| 1.3 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | prose target "Other directions" (limit almost surely constant) under `E T(0, e₀) < ∞`; "Moment condition" for the Check |
| 2.1 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions; its `d = 1` Check |
| 2.2 | BernoulliPercolation §5.1 | yes | yes | `card_isPath_length_le`, `n ≥ 1`, bound `2d(2d−1)^(n−1)`, in the graph of its §1.1 |
| 2.2 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions only |
| 3.1 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions only |
| 3.2 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | triangle inequality |
| 3.5 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions; moment condition for `d ≥ 2` in the Check |
| Scope | BernoulliPercolation §5.2 | yes | yes | `one_div_le_criticalProb`; uniqueness of the infinite cluster listed there as not treated |

- Source locators read at the text: 15. ADH (arXiv v2; printed page equals the page of the file): condition (2.1), ADH line 225, p. 8; Theorem 2.4 with proof, lines 324–331, p. 10; Theorem 2.5, (2.4), the list after it and Theorem 2.6, lines 338–358, p. 11; Theorem 2.16 and Remark 2.17, lines 518–528, p. 15; Remark 2.18, lines 531–544, p. 16; proof of Theorem 2.16, lines 594–681, pp. 17–19. CT (arXiv v2): §1.2, CT lines 148–215, pp. 4–5; Proposition 1, line 498, p. 11; Lemma 1, line 684, p. 16; Lemma 2 and proof, lines 725–791, pp. 16–18; proof of Theorem 3 (ii), lines 792–852, p. 18; Propositions 4 and 5, lines 1108 and 1150, pp. 24–25.
- Library declarations opened at the pins: 17 in Mathlib, each in the file the README names (`Measure.infinitePi_pi`, `Measure.map_infinitePi_infinitePi_of_inj`, `iIndepFun_infinitePi`, `Subadditive.tendsto_lim`, `measure_ge_le_exp_mul_mgf`, `iIndepFun.mgf_sum`, the three Borel–Cantelli lemmas, `Walk.bypass`, `bypass_isPath`, `edges_bypass_subset_edges`, `Measurable.iInf`, `Seminorm`, `Filter.limUnder`, `Measure.infinitePi`); `TauCeti.latticeGraph` and `TauCeti.latticeGraph_adj_iff_exists` in `TauCeti/Combinatorics/SimpleGraph/LatticeGraph.lean`. The pinned Tau Ceti and Mathlib have no passage time, time constant, subadditive process, wet region or limit shape.
- Cross-roadmap citations resolved on main: 11 rows above, all found. §2.1, §2.4 and §7.2 of the supplier keep their ids and text at the two open pull requests that change it.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder changes.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `trivial`): none of the ten theorems closes. Elaborated types compared with the README: the four copied definitions, 3.1, 3.2, 3.5, `limitShape` and `wetRegion` carry no `NeZero d`, as their statements need none; nothing changed.
- Downstream use: the shape theorem (3.3; named by "Downstream consumers" of SubadditiveAndMultiplicativeErgodicTheorems), 6 clauses: i.i.d. weights → Mathlib `Measure.infinitePi`; passage time → SubadditiveAndMultiplicativeErgodicTheorems §7.2; exponential moment → Conventions, Mathlib `Integrable`; `μ(e₀) > 0` → `timeConstant` (§7.2 there), sufficient condition 2.2; `B_μ` → `limitShape`, 1.1–1.2; `B(t)` → `wetRegion`. Stated as `shape_theorem`; it elaborates.
- Downstream use: the time constant as the limit in every lattice direction (1.3 with 1.1; ADH (2.4)), 4 clauses: weights and passage time as above; `E T(0, e₀) < ∞` → Conventions; limit value → `timeConstantAt`, 1.1; almost sure constancy → SubadditiveAndMultiplicativeErgodicTheorems §7.2 "Other directions". Stated as `tendsto_passageTime_div_timeConstantAt`.

Overlap check: read SubadditiveAndMultiplicativeErgodicTheorems, BernoulliPercolation, BranchingProcessesAndRandomGraphs; the passage time, the axial time constant and the almost sure constancy of the limit in a lattice direction are owned by SubadditiveAndMultiplicativeErgodicTheorems §7.2 (which lists the shape theorem and Kesten's theorem as beyond it), the mean-defined extension to `ℝ^d`, the identification 1.3, the bounds and the shape theorems by this roadmap; the lattice graph and the path count by BernoulliPercolation §1.1, §5.1; nothing shared with BranchingProcessesAndRandomGraphs.

Source independence: 15 passages compared with 2 sources, none shared (the route of 3.2 keeps CT's letters `yₙ`, `z'`, `hₙ` for the same argument, with no sentence in common; 3.3 argues directly where CT argue by contradiction); largest share ADH, 11 of 18 locators; contents compared with ADH: independent (Layers 1 and 2 both draw on its §2.1 in another order, its §2.2 is absent, and Layer 3 follows Layer 1 by the `*Needs:*` lines of 3.2–3.4).

Research link: The headline is the Cox–Durrett shape theorem (1981) under an exponential moment, with the Hammersley–Welsh bound (1965) and the necessity of the Cox–Durrett moment condition; Kesten (1986), Cerf–Théret (2016) and the survey of Auffinger–Damron–Hanson (2017) build on these. Rests on ADH §§2.1, 2.3 and CT §§1.2, 3.1, both read.

## Not verifiable

- Hammersley–Welsh 1965, Cox–Durrett 1981 and Kesten 1986: cited through ADH only; not opened (no locator of the README points into them).
- The descriptions of the five outside formalisations in "Prior formalization", and the description's sentence that Tau Ceti main has first-passage and Kingman developments after the pin: the repositories were not opened in this round.
- The value `E T(0, 3 e₀) = 36801/8192` in the pull request's description was not recomputed; the README uses only the bound `9/2 − 1/256`, which was.

## Source issues

- **Gap** in ADH at Theorem 2.4, p. 10: the source says the strict inequality holds whenever the weight law is not trivial, naming no dimension or moment; it should be assumed that `d ≥ 2` and the mean is finite (in `d = 1` equality holds); affects a stated result.
- **Gap** in ADH at Theorem 2.1 and its proof, pp. 8–9: the source says a finite mean of the least of `2d` weights suffices, through `2d` disjoint paths from the origin to its neighbour; it should be restricted to `d ≥ 2` (in `d = 1` there is one such path and the weight itself needs a finite mean); affects a stated result.
- **Gap** in ADH at Remark 2.18, p. 16: the source says the sum over all lattice points diverges and that the minima over the even sublattice are independent; it should be the divergence of the sum over the even sublattice that feeds the second Borel–Cantelli lemma; affects the proof.

## For the human reviewers

- Licence: the README credits five outside formalisations ("Prior formalization" in `TauCetiRoadmap/FirstPassagePercolationShapeTheorem/README.md`); three (random-fields/percolation, amardeepsarkar/visibility-fpp-dynamics, facebookresearch/atlas-lean) have no licence stated there. Only the name `limitShape` coincides with one the README attributes to atlas-lean.
