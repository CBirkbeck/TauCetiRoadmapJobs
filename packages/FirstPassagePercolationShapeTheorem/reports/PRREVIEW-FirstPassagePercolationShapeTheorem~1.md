# Review of FirstPassagePercolationShapeTheorem (pull request #6081 at c64ad18)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of 1.1–3.5 was recomputed on its degenerate cases (point masses, `d = 0`, `d = 1`, the two-point laws of the Checks) and every route was followed step by step without finding a false sentence; all source locators of Auffinger–Damron–Hanson and Cerf–Théret were read at the text and support the statements as written. There are two small corrections and one format note, none blocking. One point on outside formalisations is left for the human reviewers.

## C01 — The README never states that its `μ` on lattice points is the almost sure limit that SubadditiveAndMultiplicativeErgodicTheorems §7.2 calls `μ(x)`

A reader has two objects with one name: here `μ(x)` is `(timeConstantAt ν x).toReal`, an infimum of means (Conventions, "Time constants"), while the "Other directions" target of SubadditiveAndMultiplicativeErgodicTheorems §7.2 defines `μ(x)` as the almost sure limit of `T(0, n x) / n` and already states for it homogeneity, subadditivity and invariance under permutations and sign changes. The Summary says Kingman's `L¹` theorem "identifies those limits with infima of means", but the identification is a target nowhere: it appears only as step 1 of the route of 3.2 (line 296), under an exponential moment, although that step uses `E T(0, e₀) < ∞` alone. So someone who wants `T(0, n x) / n → timeConstantFun ν x` almost surely under the finite-mean hypothesis (ADH (2.4)) can cite neither roadmap for it, and step 3 of the route of 1.1 rederives for the mean-defined function the properties the supplier states for the limit without saying how the two relate.

The smallest change: add one sentence to 1.1 (or a short item after it) stating that, under `E T(0, e₀) < ∞`, for every `x ∈ ℤ^d` the almost sure limit of SubadditiveAndMultiplicativeErgodicTheorems §7.2 equals `(timeConstantAt ν x).toReal`, with step 1 of 3.2 as its route and §2.1, §2.4, §7.2 there on its `*Needs:*` line; 3.2 then cites it.

## C02 — The route of 2.2 uses the lattice graph of BernoulliPercolation, which its `*Needs:*` line does not list

Step 1 of the route (line 222) turns a lattice path, a list of unit steps, into a walk "in the lattice graph of BernoulliPercolation" and applies Mathlib's loop erasure there, and step 3 applies the count of §5.1, which is about paths of `latticeGraph d`. The `*Needs:*` line and the supplier contract name §5.1 only; the graph is BernoulliPercolation §1.1. An implementer also has to match the edge `(i, z)` of this roadmap with the edge `{z, z + eᵢ}` of that graph, so that distinct edges of a self-avoiding path are distinct coordinates of the configuration. Add "BernoulliPercolation §1.1 (`latticeGraph`)" to the `*Needs:*` line of 2.2 and to the contract, and say in step 1 that the map from edges `(i, z)` to edges of the graph is a bijection.

## N01 — The prior-formalisation paragraph gives no commit for the five outside repositories

"Proves without `sorry`" and "no limit theorem" (lines 447–467) are facts about a repository at one commit; the pull request's description gives the commits and the README does not. Giving each commit in the README keeps the sentences true when those repositories change.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `passageTime`, `timeConstant` (copies) | compared with SubadditiveAndMultiplicativeErgodicTheorems `Suggested.lean` on main; `d = 0` | five definitions identical character for character; `d = 0`: only the empty path, `T(0,0) = 0` | agree | none |
| `timeConstantAt`, `timeConstantFun` | `x = e₀`; point mass `c`; `d = 1`; `n = 0` term; `E T = ∞` | `x = e₀`: same infimum as `timeConstant`; point mass: `c‖x‖₁`, limit `c‖y‖₁`; `n = 0`: `0/0 = 0`; `⊤.toReal = 0` junk as the Conventions say | sound | none |
| 1.1 seminorm | route steps 3–5 recomputed; point mass; `d = 1` | `\|m⌊ny⌋ᵢ − n⌊my⌋ᵢ\| < max(m,n)`; `⌊n(y+y')⌋−⌊ny⌋−⌊ny'⌋ ∈ {0,1}`; `⌊−ny⌋+⌊ny⌋ ∈ {0,−1}`; Cauchy bound `dμ(e₀)(1/n+1/m)` | true | C01 |
| 1.2 bounds | point mass `c`, `d = 2`, `y = e₀`, `e₀+e₁`; `d = 1` | `c ≤ c ≤ c`; `c < 2c ≤ 2c`; `d = 1`: both sides `Eτ\|y\|`; `2\|yᵢ\|μ(e₀) ≤ 2μ(y)` | true | none |
| 2.1 Hammersley–Welsh | point mass; `d = 1`; uniform on `{1,2}`, `a=1,b=2,n=3` | point mass: `c = c`, not strict; `d = 1`: `μ = Eτ`; event probability `2⁻³·2⁻⁵ = 1/256`; `6` vs `5`; bound `3/2 − 1/768` | true; both extra hypotheses needed | none |
| 2.2 positivity | `δ₀`; `d = 1`; `(δ₀+3δ₁)/4` on `ℤ²`; natural subtraction `2d−1` | `δ₀`: `(2d−1)·1 ≥ 1`, hypothesis fails; `3φ(λ) = 3/4 + (9/4)e^{−λ} < 1 ⇔ λ > log 9`; sum `(2d/(2d−1)) rⁿ/(1−r)`; `2d−1 ≥ 1` under `NeZero d` | true | C02 |
| 3.1 local bound | point mass; `d = 0`; Chernoff exponent | point mass: `c‖y−x‖₁ ≤ cε‖x‖₁`; `d = 0`: `0 ≤ 0`; `−sCε‖x‖₁ + k log M ≤ −ε‖x‖₁` with `C = (1+log M)/s` | true | none |
| 3.2 uniform convergence | point mass; `d = 1`; `d = 0`; estimate of step 2 | quotient `0`; `d = 0`: cofinite filter is `⊥`, trivially true; `‖yₙ−y'ₙ‖₁ ≤ o(‖yₙ‖₁)+η‖yₙ‖₁+‖z'‖₁ ≤ 3η‖yₙ‖₁` | true | C01 |
| `limitShape`, `wetRegion` | `t < 0`; point mass `c > 0` | `t < 0`: empty; `B_μ = {‖y‖₁ ≤ 1/c}`, `B(t) = {c‖⌊y⌋‖₁ ≤ t}` | sound | none |
| 3.3 shape theorem | `ε = 3` with point mass; `μ ≡ 0`, `d ≥ 2`; both inclusions of the route | `ε = 3`: `c⌊2t/c⌋ > 2t − c ≥ t` for `t ≥ c`, inclusion fails; `μ ≡ 0`: would force `B(t) = ℝ^d`, refuted by a block of weight-1 edges; `‖ty−⌊ty⌋‖₁ ≤ d` | true; `ε < 1` and `μ(e₀) > 0` needed | none |
| 3.4 zero time constant | `δ₀`; `M < 0`; route constant | `δ₀`: `B(t) = ℝ^d`; `M < 0`: empty ball; `(tM+1)/(2(M+1)) ≤ t` for `t ≥ 1` | true | none |
| 3.5 necessity | `d = 2`, `P(τ>t) = t^{−1/2}`; `d = 0`; `C ≤ 0`; counting | `P(Y>t) = t⁻²`, `EY = 2`, `EY² = 1 + ∫2/t = ∞`; `d = 0`: integrand `0⁰ = 1`, hypothesis false; even integers in `(−a,a)`: at least `a − 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes, on main | yes | definitions, `passageTime_le_add`, `passageTime_translate`, finiteness under `E T(0,e₀) < ∞` |
| 2.1 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions; its `d = 1` Check gives `timeConstant = E τ` |
| 2.2 | BernoulliPercolation §5.1 | yes | yes | `card_isPath_length_le`, `n ≥ 1`, bound `2d(2d−1)^(n−1)`; the graph itself is §1.1 (C02) |
| 2.2 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions only |
| 3.1 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions only |
| 3.2 | SubadditiveAndMultiplicativeErgodicTheorems §2.1 | yes | yes | `IsSubadditiveProcess` over a measure-preserving map, terms `n ≥ 1` |
| 3.2 | SubadditiveAndMultiplicativeErgodicTheorems §2.4 | yes | yes | `IsSubadditiveProcess.tendsto_L1`: integrable terms, rate above `⊥`, `∫ g = γ`; rate `≥ 0` here |
| 3.2 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | prose target "Other directions", hypothesis `E T(0,e₀) < ∞` |
| 3.5 | SubadditiveAndMultiplicativeErgodicTheorems §7.2 | yes | yes | definitions; its moment-condition target covers the Check (`d = 2`) |
| Scope | BernoulliPercolation §5.2 | yes | yes | `one_div_le_criticalProb`; uniqueness of the infinite cluster listed there as not treated |

- Source locators read at the text: 13 (ADH: Theorems 2.4 with proof, 2.5, 2.6, the list after (2.4), Theorem 2.16, Remarks 2.17, 2.18, proof of 2.16 pp. 17–19; CT: Proposition 1, Lemmas 1, 2 with proofs, proof of Theorem 3 (ii), Propositions 4, 5); printed page numbers agree with the README's in both arXiv versions.
- Library declarations opened at the pinned Mathlib: 16, each in the file the README names (`Measure.infinitePi`, `infinitePi_pi`, `map_infinitePi_infinitePi_of_inj`, `iIndepFun_infinitePi`, `Subadditive.tendsto_lim`, `measure_ge_le_exp_mul_mgf`, `iIndepFun.mgf_sum`, the three Borel–Cantelli lemmas, `Walk.bypass`, `bypass_isPath`, `edges_bypass_subset_edges`, `Seminorm`, `Filter.limUnder`, `Measurable.iInf`). Pinned Tau Ceti searched for passage times, time constants and subadditive processes: none.
- Cross-roadmap citations resolved on main: 10 rows above, all found.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: nine `sorry` warnings and nothing else.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `exact?`): none of the nine theorems closes. Elaborated types compared with the README: 3.1, 3.2, 3.5, `limitShape` and `wetRegion` carry no `NeZero d`; at `d = 0` each statement holds (rows above), so nothing is lost.
- Downstream use: the shape theorem (3.3; named by the "Downstream consumers" of SubadditiveAndMultiplicativeErgodicTheorems), 6 clauses: i.i.d. weights → `Measure.infinitePi` (Mathlib); passage time → SubadditiveAndMultiplicativeErgodicTheorems §7.2; exponential moment → Conventions, `Integrable` (Mathlib); `μ(e₀) > 0` → `timeConstant` (§7.2 there), sufficient condition 2.2; `B_μ` → `limitShape`, 1.1–1.2; `B(t)` → `wetRegion`. Stated in `Suggested.lean` as `shape_theorem`; it elaborates.
- Downstream use: uniform convergence (3.2), 4 clauses: weights and passage time as above; `μ` on `ℝ^d` → `timeConstantFun`, 1.1; exponential moment → Conventions; limit along the cofinite filter → Mathlib. Stated as `tendsto_passageTime_sub_timeConstantFun`.

Overlap check: read SubadditiveAndMultiplicativeErgodicTheorems, BernoulliPercolation, BranchingProcessesAndRandomGraphs; the lattice-direction limit `μ(x)` and its lattice properties are owned by SubadditiveAndMultiplicativeErgodicTheorems §7.2, the mean-defined extension to `ℝ^d`, the bounds and the shape theorems by this roadmap (C01 asks for the sentence joining them); nothing shared with the other two beyond the cited §5.1–5.2.

Source independence: 14 passages compared with 2 sources, none shared (the route of 3.2 keeps CT's letters `yₙ`, `z′`, `hₙ` for the same argument, with no sentence in common); largest share ADH, 9 of 14 locators; contents compared with ADH: independent (Layers 1 and 2 both draw on its §2.1 in another order, its §2.2 is absent, Layer 3 needs Layer 1 by the `*Needs:*` lines of 3.2–3.4).

Research link: The headline is the Cox–Durrett shape theorem (1981) under an exponential moment, with the Hammersley–Welsh bound (1965) and the necessity half of the Cox–Durrett condition; Kesten (1986), Cerf–Théret (2016) and the survey of Auffinger–Damron–Hanson (2017) build on these. Rests on ADH §§2.1, 2.3 and CT §3, both read.

## Not verifiable

- Hammersley–Welsh 1965, Cox–Durrett 1981 and Kesten 1986: cited through ADH only; not opened (no locator of the README points into them).
- The descriptions of the five outside formalisations: only `exists_isShapeNorm_of_iid` of nitromannitol/FPP-Geodesics was looked up at the commit the description gives (hypotheses as the README says, no `sorry` in the file); the other four repositories were not opened.
- The value `E T(0, 3 e₀) = 36801/8192` in the pull request's description was not recomputed; the README uses only the bound `9/2 − 1/256`, which was.

## Source issues

- **Gap** in ADH at Theorem 2.4, p. 10: the source says the strict inequality holds whenever the weight law is not trivial, naming no dimension or moment; it should be assumed that `d ≥ 2` and the mean is finite (in `d = 1` equality holds); affects a stated result.
- **Gap** in ADH at Remark 2.18, p. 16: the source says the sum over all lattice points diverges and that the minima over the even sublattice are independent; it should be the divergence of the sum over the even sublattice that feeds the second Borel–Cantelli lemma; affects the proof.

## For the human reviewers

- Licence: the README credits five outside formalisations (lines 445–467); three (random-fields/percolation, amardeepsarkar/visibility-fpp-dynamics, facebookresearch/atlas-lean) have no licence stated there. The definitions of `Suggested.lean` are copied from SubadditiveAndMultiplicativeErgodicTheorems on main; only the name `limitShape` coincides with one the README attributes to atlas-lean.
