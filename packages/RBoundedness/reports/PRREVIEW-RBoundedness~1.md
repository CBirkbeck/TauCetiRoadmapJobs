# Review of RBoundedness (pull request #7177 at 029931a)
**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, overclaimed or unowned, and the file elaborates with `sorry` as its only warning. The mathematics was recomputed target by target; the book that carries all 41 main locators could not be read, so those locators were checked only through two open papers (Kwapień–Veraar–Weis; Hytönen–Veraar) where these cover them. There are three small corrections and five format notes, none blocking. One point is left to the human reviewers: wording and arrangement could not be compared with the book.

## C01 — The radial majorant bound of 4.1 is already in the pinned Tau Ceti, so `radial_domination` asks only for the envelope lemma

A reader of 4.1 (lines 151–153) is told to derive the bound `|k∗f| ≤ Mf` from the ball-mixture formula of OperatorsOnBochnerSpaces §5.1, and `radial_domination` (`Suggested.lean`, line 807) is stated as an open target. The pinned Tau Ceti has it: in `TauCeti/MeasureTheory/Integral/MaximalFunction/RadialKernel.lean`, `TauCeti.eNorm_convolution_dilation_le_lintegral_mul_maximalFunction` bounds the convolution by the mass of an antitone majorant times the centred maximal function at every point, `TauCeti.convolutionExistsAt_dilation_of_maximalFunction_ne_top` gives existence where the maximal function is finite, and `TauCeti.maximalFunction_le_uncenteredMaximalFunction` passes to the uncentred one. With dilation 1 and the profile of `radial_envelope`, these give `radial_domination` in a few lines.

Smallest change: in 4.1 cite these declarations for the majorant step (keeping `radial_envelope`, which is new), and mark `radial_domination` as the corollary it is, or move it to the README as a Check.

## C02 — Eight declarations of `Suggested.lean` ask an implementer for nothing

`phaseLaw_probability`, `familyBound_le_iff`, `familyBound_mono`, `familyBound_empty`, `of_square_estimate`, `weak_of_orbits` and `represents_unique` are proved in the file in one to ten lines by unfolding the definitions, and `haar_estimate` (line 1316) is a numerical value on one interval (I get `π²/4 + 5.634/2 ≈ 5.28 ≤ 6`). None is a result the finished roadmap is tested against. A one-tactic probe (`simp`, `rfl`, `le_rfl`) on a copy closed none of the 89 `sorry` targets, so nothing else is of this kind.

If they are kept as interface checks, say so in each docstring ("sanity check of the definition"); `haar_estimate` reads more naturally as the Check of 6.3, where the README already computes it.

## C03 — In `maximum_boundary` the uniform bound is a consequence of the other hypotheses

`maximum_boundary` (line 1076) assumes both strong continuity on the compact closure (`hs`) and `uniformBound (f '' closure D) < ∞` (`hb`). Each orbit is continuous on a compact set, hence bounded, and `E` is complete, so the uniform boundedness principle gives `hb`; the declaration's own docstring says this. The README (5.4, line 234) also lists boundedness as a hypothesis. Drop `hb`, or say in the docstring and in 5.4 that it is kept only to match the corrected statement of the source.

## N01 — The Summary names topics, not theorems

The opening paragraph asks three questions and lists four applications; a reader cannot tell which statements the roadmap is for. Two to four of them with hypotheses would do it, for example: finite cotype of `X` is equivalent to "γ-bounded implies R-bounded" (2.2); the product Marcinkiewicz–Lizorkin bound `(2B)ᵈ A^(d−1) Rₚ(S)` (6.3); the R-bound of a `Wˢ˒ʳ` range under type `p`, cotype `q`, `1/p − 1/q < 1/r` (7.2).

## N02 — One target sits under different numbers in the two files

The weak-star closure statement is in 3.1 of the README (line 111) but `weakStar_limit` is under the heading 1.3 of `Suggested.lean` (line 373), while line 15 of the README says the headings agree.

## N03 — The second reference has no venue

Kwapień, Veraar and Weis is listed with its arXiv link only; it appeared in Ark. Mat. 54 (2016), 125–145.

## N04 — The supplier contracts have no entry for the pinned libraries

The `*Needs:*` lines of 1.1, 4.1 and 5.3 and the file's imports use Tau Ceti declarations (`TauCeti.rademacherMoment`, `TauCeti.uncenteredMaximalFunction`, `TauCeti.eLorentzNorm`, the complexification and the two interpolation methods), but `## Exact supplier contracts` lists roadmaps only. A `### From Tau Ceti` paragraph naming them would let a reader find them.

## N05 — The `*Needs:*` line of 5.3 omits what its route uses directly

The route of 5.3 pairs with sums in `Y*` as 5.2 does, so it uses TypeCotype §§1.1, 5.1–5.2 and 6.2 itself, not only through §5.2. Listing them changes no order.

## Questions for the author

- 5.3 takes `ψ ∈ L^{r′,σ}` with `σ = min(r′/q, r′/p′) ≤ 1`. The change of variables gives exactly this, and it is what I can prove. Hytönen–Veraar, Proposition 4.6, states `L^{r′,1}`, a larger space (see Source issues). Does [II, 8.5.16] state `σ` or `1`? If it states `1`, a clause in 5.3 saying that the index is corrected here would help. I could not read the book.
- 2.1 states the translation criterion for `1 ≤ p ≤ ∞`. The case `p = ∞` is true (disjoint unit intervals translated onto one give ratio `√n`), but I could not check whether [II, 8.1.16] includes it. If it does not, say that the endpoint is added here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `familyBound`, `singleton_bound`, `change_moments` | `S = ∅`; `X = 0`; Gaussian at `p = ∞`; one vector | empty: 0. Zero input: `0/0 = 0`. Gaussian `∞/∞ = 0`. Singleton: `‖F‖` both ways. Chain `Hₚ ≤ A Hₛ ≤ A·R·Hᵣ ≤ A·R·B·H_q`. | holds | none |
| 1.3 `union_geometry`, `union_geometry_top` | `p=q=2`; `p=1,q=∞` on `ℓ∞² → ℓ¹²`; `X = 0` | `p=q=2`: `r=∞`, sup. `p=1,q=∞`: output 2, input 1, bound `1·1·(1+1)`. `c(∞) = 1`; zero space `0 ≤ 0`. | holds, sharp | none |
| 2.1 `rank_one_tests`, `gaussian_ball`, `uniform_criterion` | fixed `l`; fixed `y`; array `‖yⱼ‖xᵢ`; `X = 0`, `Y = 0` | fixed `l`: ratio `H(cy)/‖c‖₂`, sup `τ`. Fixed `y`: `‖x‖₂/H(x)`, sup `c`. Array: `[G(y)/‖y‖₂][‖x‖₂/G(x)]`. Zero space: `∞·0 = 0`. | holds | none |
| 2.1 `translation_criterion` | `p = ∞`; `p ≠ 2` finite; `p = 2` Hilbert | `p=∞`: output `√n`, input 1. Finite `p`: `n^(1/p)` against `√n`. `p=2`, Hilbert: bounded. | holds, also at `∞` | none |
| 2.2 `coordinate_bound` | `xᵢ = eᵢ`; general `xᵢ` | basis: output `‖c‖₂`, input 1. General: `E‖Σεx‖²_∞ ≥ maxⱼ|xⱼ(j)|²`. `n = 0`: `0 = 0`. | holds | none |
| 2.2 `coordinate_gaussian` | `n = 2`; `log n = 5`; complex | `E max g² ≤ 4 log 2n`: 1.64 ≤ 5.5. `E max g² ≥ log n/5`: exceedance ≥ 0.88 ≥ 2/5. Source has `√(n/(2 log 2n))` and `4√(n/log n)`. | holds; upper constant sharper than source | none |
| 2.2 `finite_cotype_comparison`, `scalar_detection` | chain; `X = 0` | `H_q(Tx) ≤ G_q(Tx)/‖g‖₁ ≤ γ G_q(x)/‖g‖₁ ≤ γ·A·H_q(x)/‖g‖₁`. `X=0`: `log 0 = 0`, `0 ≤ 0`. | holds | none |
| 2.3 `mixed_square`, lattice bounds | `p=q=2`; chain | factors `κ(2,2) = 1`. `Sq ≤ κ(2,q)·R·κ(p,2)` by Fubini. Lattice: `κ(2,1)·5√q·c` on the stated side. | holds | none |
| 3.1 `dual_estimates`, `bidual_bound` | unit ball of `(ℓ¹)*`; second inequality via `S**` | `ℓ¹` cotype 2: bounded; adjoints into `ℓ∞`: unbounded. `K(p,Y*) = K(p′,Y)`. | holds; `K` needed | none |
| 3.2 `unconditional_families` | each of the three bounds derived | (1) diagonal of `(Uₙxₘ)`: `≤ A`. (2) `B·R·Δ·A` with mask `{Nₖ ≥ n}`. (3) `B·α⁻·R·α⁺·A` with zero maps. | holds | none |
| 3.3 `dominated`, `tensor_bound`, `stein` | `p = q`; chain; direction of `β⁺` | `p=q`: factor 1. `‖g‖_q R(S⊗I) ≤ A‖g‖ₚR(S)` by Fubini in `q`. `β⁺`: randomized `≤ β⁺ ·` plain. | holds | none |
| 4.1 `extrapolate`, `radial_family` | `d = 0`; majorants `U, V` | `∫|f|ᵃ V U^(1−a) ≤ ∫UV`. `d=0`: `|k(0)| ≤ 1`, `Mf(0) = |f(0)|`, bound 1. | holds | C01 |
| 4.2 `extended_minimax`, `weight_selection` | `+∞`-valued candidate on `[0,1]²`; both converses | candidate: both sides 0. `(c/a)′ = c/(c−a)`; `ρ/(1−ρ) = c/(a−c)`. Both converse directions close with constant `C`. | holds | none |
| 5.2 `norm_means`, `strong_means` | `(2,2)`; `(1,∞)`; `(1,2,2)`; `r=p=2` | `(2,2)`: any `r<∞`, `τ·c·‖F‖ᵣ`. `(1,∞)` strict: vacuous. `(1,2,2)`, `r=p=2`: in the source's endpoint list. | holds; matches Hytönen–Veraar 4.1, 4.4 | none |
| 5.3 `critical_means`, `strong_critical` | `p=q=2`; `p=1`; `(1,∞)`; `q=∞,p=2` | indices `1/2, 1/2`; `1`; `∞` (then `L∞`); `1`. Change of variables gives `L^{r′,r′/q}`; `r′ ≤ q`. | holds; index differs from source | question |
| 5.4 sampling, `sector_boundary`, `maximum_boundary` | `a=b/2`, `t=2b log 2/π`; envelope integral; `D = ∅` | cost `4(1+1/π) ≈ 5.27`. Envelope `A(1+2 tan φ/π) ≤ 2A(1+tan φ/π)`. Empty: `0 = 0`. | holds | C03 |
| 6.1 `interval_projections`, `interval_bv`, `line_product` | bounded interval; half-line; `ℝ`; `X = 0`; constant symbol | `½(h+h) = h`; `½(1+h) ≤ h`; `1 ≤ h`; `0 = 0`. Constant in `D`: `Rₚ(D) ≤ 1·h·Rₚ(D)`. | holds | none |
| 6.2 `grid_product`, `grid_tensor`, `variation_of_mixed` | one-dimensional pair count; `d = 0`; dyadic band | each pair `|Δφₐ|·g(Δf_b)` once: equality with the product. `d=0`: `1 = 1`. `(1+log 2)ᵈ ≈ 1.69ᵈ ≤ 2ᵈ`. | holds | none |
| 6.3 `haar_estimate`, `marcinkiewicz`, `lizorkin`, `venni` | `t = 1/2, 3/4, 1`; `d = 1` | reciprocal 2.467, 1.905, 2.467; `|r′| ≤ 5.634`; sum 5.28 ≤ 6. `2·36 = 72 < 100`. `d=1`: `A⁰ = 1` even if `A = ∞`. | holds | C02 |
| 7.1 `kernels`, `sobolev_embedding` | term `k` of `H` | `≤ c·δ^(−2d/r)(2^(−k)R)^(s−d/r)`; sums iff `s > d/r`. `‖G‖ᵣ′ ≈ (δR)^(−d/r)`. | holds | none |
| 7.2 `sobolev_range`, `all_scales` | optimal `R`; `‖F‖ = 0`; `[F] = 0` | `Rˢ = ‖F‖/[F]` gives `‖F‖^(1−d/(rs))[F]^(d/(rs))`. Zero norm: range `{0}`. Zero seminorm: constant, zero since `|D| = ∞`. | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RandomSums §§2.1, 2.4, 4.1 | yes | yes | contraction, `MomentBound`, sign-moment identity, coefficient norms |
| 1.1 | HilbertTransformAndLittlewoodPaleyTheory §1.1 | yes | yes | Rademacher `p`-bound with phases |
| 1.2 | RandomSums §4.1 | yes | yes | `mem_firstChaos_iff`, `firstChaos_coordinates`, `firstChaos_diagonal_iff` |
| 1.2 | TypeCotype §7.1 | yes | yes | `plus`: `F ≤ α⁺D`; `minus`: `D ≤ α⁻F` |
| 1.3 | RandomSums §2.1 | yes | yes | contraction |
| 1.3 | TypeCotype §1.1 | yes | yes | `τ`, `c` at a prescribed moment; `c(∞) = 1` |
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §1.1 | yes | yes | singleton, sum, product, hull rules |
| 2.1 | RandomSums §§2.1–2.2 | yes | yes | Gaussian covariance domination |
| 2.1 | TypeCotype §§1.1, 2.4, 3.2 | yes | yes | §3.2 gives distortion `≤ τᵍcᵍ` |
| 2.2 | RandomSums §§2.1–2.2 | yes | yes | `Hₚ ≤ Gₚ/m` |
| 2.2 | TypeCotype §§2.4, 4.2 | yes | yes | `12√(q log(80√q C))`; `ℓ∞` blocks without finite cotype |
| 2.3 | RandomSums §§2.1, 2.4, 4.1 | yes | yes | square functions on scalar `Lᵖ` |
| 2.3 | TypeCotype §§2.5–2.6 | yes | yes | `‖P₂‖/κ(2,1) ≤ E‖·‖ ≤ 5√q C‖P₂‖`; complex case |
| 3.1 | RandomSums §4.2 | yes | yes | bidual norm of the finite span |
| 3.1 | TypeCotype §§5.1–5.2, 8.1 | yes | yes | `kConst`, norming subspaces, span interpolation with `[K]` |
| 3.1 | OperatorsOnBochnerSpaces §§3.2–3.3 | yes | yes | both Bochner interpolation isometries |
| 3.2 | TypeCotype §7.1 | yes | yes | lower mask `Δ`, `α⁺`, `α⁻` |
| 3.3 | OperatorsOnBochnerSpaces §§1.1–1.2, 2.1–2.3 | yes | yes | relative conditional expectations; positive and Hilbert extensions |
| 3.3 | UMDSpaces §§1.1–1.2, 6.1 | yes | yes | `β⁺` direction; Stein for signs (phases proved here) |
| 3.3 | RandomSums §§2.1, 2.4 | yes | yes | |
| 4.1 | RealVariableHarmonicAnalysis §§1.2, 5.1–5.2, 6.3 | yes | yes | `‖M‖ ≤ C(D,p,[w])`; pairs with finite left side; Fefferman–Stein |
| 4.1 | OperatorsOnBochnerSpaces §5.1 | yes | yes | see C01 |
| 5.1 | OperatorsOnBochnerSpaces §§6.1–6.2 | yes | yes | weak derivatives, primitives |
| 5.1 | RandomSums §§2.1, 2.4 | yes | yes | |
| 5.2 | TypeCotype §§1.1, 2.3–2.4, 3.1, 5.1–5.2, 6.2 | yes | yes | §2.3 needs `r > q`; the case `r = q = 2` goes through §3.1 and Gaussian coefficients, as the README says |
| 5.2 | RandomSums §2.4 | yes | yes | |
| 5.3 | TypeCotype §2.3 | yes | yes | `coefficient_tail` |
| 6.1 | HilbertTransformAndLittlewoodPaleyTheory §§1.1–1.2, 2.2, 3.1 | yes | yes | `HilbertBound`, symbol `−i sgn` |
| 6.2 | HilbertTransformAndLittlewoodPaleyTheory §§1.1, 3.1 | yes | yes | |
| 6.3 | TypeCotype §7.1 | yes | yes | |
| 6.3 | UMDSpaces §§1.2, 4.1 | yes | yes | `βₚ′(X*) = βₚ(X)` |
| 6.3 | HilbertTransformAndLittlewoodPaleyTheory §§1.1–1.2, 3.1, 3.3 | yes | yes | reciprocal bound `π²/4 + 2π`; `line_mihlin` |
| 6.4 | TypeCotype §7.1 | yes | yes | full mask constant |
| 6.4 | HilbertTransformAndLittlewoodPaleyTheory §2.1 | yes | yes | restriction to the torus |
| 7.1 | OperatorsOnBochnerSpaces §§5.1, 6.3 | yes | yes | Lebesgue points; fractional seminorm, `0 < s < 1` |

- Downstream use: γ-boundedness implies R-boundedness exactly at finite cotype (2.2), 4 clauses: the two bounds → 1.1 `familyBound`; laws → `IsUnitLaw`, `IsStandardGaussianLaw`; finite cotype → TypeCotype §1.1; constant → TypeCotype §2.4. Stated as `finite_cotype_comparison`, `scalar_detection`.
- Downstream use: product Marcinkiewicz–Lizorkin theorem (6.3), 6 clauses: UMD constants → UMDSpaces §1.1; `h` → HilbertTransformAndLittlewoodPaleyTheory §1.2; `α⁺α⁻` → TypeCotype §7.1; mixed derivative test → 6.2; `Rₚ(S)` → 1.1; multiplier norm → HilbertTransformAndLittlewoodPaleyTheory §1.1. Stated as `lizorkin`, `venni`.
- Downstream use: R-bounded Sobolev range (7.2), 5 clauses: type and cotype → TypeCotype §1.1; plump domain, kernels → 7.1; seminorm → OperatorsOnBochnerSpaces §6.3; integral means → 5.2; Lebesgue points → 7.1. Stated as `sobolev_range`.
- Source locators checked against a text: 9 (Kwapień–Veraar–Weis Theorem 1.1, Propositions 2.8 and 3.1, Lemma 3.4, Remark 2.9; Hytönen–Veraar Propositions 4.1 and 4.6, Remarks 4.4 and 4.7). The 41 book locators: none.
- Library declarations opened at the pin: the three of C01 in `TauCeti/MeasureTheory/Integral/MaximalFunction/RadialKernel.lean` and `TauCeti/MeasureTheory/Integral/UncenteredMaximalFunction.lean`. No R-boundedness notion in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: 35 rows above, all found. The 33 definitions the file shares with TypeCotype, RandomSums and HilbertTransformAndLittlewoodPaleyTheory are identical to those roadmaps' own.
- Elaborated types of all 206 declarations compared with the README: the binders reported as dropped are instance arguments of definitions that do not use them; no theorem loses a hypothesis.
- Elaboration: 89 `sorry` warnings, no error, no `set_option`. One-tactic probe: none of the 89 closes.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`. No change outside the folder.
- Automatic checks: all passed.

Overlap check: read TypeCotype, HilbertTransformAndLittlewoodPaleyTheory, UMDSpaces; the finite phase bound is owned by HilbertTransformAndLittlewoodPaleyTheory §1.1 and extended here; type, cotype, projection and array constants are owned by TypeCotype and cited. No open pull request or roadmap on main states R-boundedness of families.

Source independence: 9 passages compared with 2 sources, none shared; largest share the book (Hytönen–van Neerven–Veraar–Weis, vol. II, Chapter 8), 41 of 43 locators; its text and table of contents could not be read. By the README's own locators the layers do not follow its sections in order (Layer 2 ↔ 8.6 and 8.1; Layer 3 ↔ 8.4 and 8.1; Layer 4 ↔ 8.2; Layers 5 and 7 ↔ 8.5; Layer 6 ↔ 8.3).

Research link: R-bounds of operator families are the hypothesis of operator-valued Fourier multiplier theorems and of maximal regularity for parabolic equations; Hytönen–Veraar (2009), §2.3 and §6, and Kwapień–Veraar–Weis (2016), introduction, both read. Rests on those two texts.

Scope: mainstream mathematics — headline targets are in Hytönen, van Neerven, Veraar, Weis, Analysis in Banach Spaces II, Chapter 8 (Springer, 2017, pp. 163–250) and Kwapień, Veraar, Weis, Ark. Mat. 54 (2016); both venues verified in Crossref metadata. No cited author matches the pull request's author.

## Not verifiable

- All 41 locators into [II, Chapter 8], among them those of the fifteen sampled targets (1.1, 2.1, 3.1–3.3, 4.1–4.2, 5.2–5.4, 6.1–6.3, 7.1–7.2): the chapter is behind the publisher's paywall. Theorem numbers, pages and constants (`100`, `4M`, `16M`, the sampling cost of 5.4) were not compared with the text.
- The eight references to the authors' corrections (3.2, 5.3, 5.4, 6.1, 6.2, 7.2 and the reference list): the authors' page did not answer on three attempts.
- 5.2 and 5.3 were compared with Hytönen–Veraar, arXiv:0804.3313v3, instead; 2.2 with Kwapień–Veraar–Weis, arXiv:1404.7328v3.

## Source issues

- **Error** in Hytönen–Veraar, R-boundedness of smooth operator-valued functions (arXiv:0804.3313v3) at Proposition 4.6, proof, p. 14: the source says the Lorentz space with second index 1 embeds in the one with second index `r′/q`; it should be the reverse inclusion, since `r′/q ≤ 1`, so the hypothesis needed is second index `min(r′/q, r′/p′)`; affects the proof.

## For the human reviewers

- Not tested: the book that carries 41 of the 43 locators could not be read, so neither the wording nor the arrangement of the README was compared with it; the layer correspondence above uses the README's own locators.
