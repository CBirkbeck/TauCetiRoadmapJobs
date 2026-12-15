# Review of SubadditiveAndMultiplicativeErgodicTheorems (pull request #6303 at 37e91ac)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `1b63863`, and a check of the
pull request's title and description against this head. No finding: the four changed passages (the
Aoun–Sert comparison in 4.4, the Zhang attribution in 4.6a, the case `dim M > ℓ` in 5.7, the
Benoist–Quint locators in 6.2a and 6.2b) were read against their sources and recomputed, and they
repair three of the previous review's four small corrections. One small correction is carried, on
untouched text, and there is no format note; the title and description agree with the head. The
humans are left the same point as before: Viana's book, the most cited source, could not be read.

## C01 — Untouched text: `Suggested.lean` Layer 3 and the 4.1 subadditivity target restate what the pinned Tau Ceti proves

Carried from the previous review; for a separate pull request, this one need not touch it. The
pinned Tau Ceti has, in `TauCeti/Analysis/InnerProductSpace/ExteriorPower/WedgeNorm.lean`,
`wedgeNorm` with the body of the roadmap's own definition, with `wedgeNorm_comp_le` and
`log_wedgeNorm_comp_le`; and, in `TauCeti/Dynamics/Cocycle/VolumeGrowth.lean`, the two fields of the
subadditivity target of 4.1, `MeasureTheory.AEStronglyMeasurable.log_wedgeNorm_cocycle` and
`MeasureTheory.QuasiMeasurePreserving.ae_log_wedgeNorm_cocycle_add_le`. `Suggested.lean` still
declares its own `wedgeNorm` and the four Layer 3 theorems with `sorry`, and applies its own
`wedgeNorm` to `TauCeti.cocycle`; 3.1, 3.2 and the subadditivity target of 4.1 carry no
`*In Tau Ceti:*` line (the README has three such lines, all in 4.1, for the cocycle). Naming the
declarations in those items and using Tau Ceti's `wedgeNorm` in the file would close this.

## Previous findings

The previous report has no finding (R); its four small corrections are accounted for here.

- C01 — repaired: 4.4 cites "Aoun and Sert (p. 2); their Theorem 1.5(ii), p. 4"; 6.2a and 6.2b cite "Benoist and Quint, §2.4"; the References list both with these places.
- C02 — repaired: 4.6a reads "Definition 2, p. 4, for `SL(2, ℝ)`, which asks no continuity of the lines; over a compact base, for a homeomorphism and a continuous cocycle, his Corollary 1, p. 4, gives it".
- C03 — repaired: 5.7 now asks "and `dim M > ℓ`", says that the source's definition allows zero stable and unstable bundles, and treats `dim M = ℓ` apart.
- C04 — not repaired; it lies in untouched text (C01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.4 `χ_W = λ_1(W)` almost everywhere for independent products | law `δ_g`, `g = diag(2, 1/3)`, `W = span e₂`, `W = ℝ²`, `W = 0` | `−log 3`; `log 2`; `−∞` by the convention. Source: limit of `n⁻¹ log ‖X_n ⋯ X_1‖` on `W`, same order as `A_n` | holds | none |
| 4.4 invariance hypothesis | support of the law against `A(T^j x) W ⊆ W` | each `x_j` lies in the support almost surely, so the pointwise condition of the item holds almost everywhere | holds | none |
| 4.4 Theorem 1.5(ii) read with `−∞` | `W′ ∩ W = 0` | `λ_1(0) = −∞ < λ_1(V_ν)`, finite under the moment condition: (ii) is then satisfied, as a complement `W′` requires | consistent | none |
| 4.6a continuity through Corollary 1 | constant `diag(2, 1/2)` on `𝕋`; Zhang's hypotheses | lines `e₂`, `e₁` constant; corollary: compact space, homeomorphism, continuous `A`, directions continuous; `𝕋`, `x ↦ x + α`, analytic `A` qualify | holds | none |
| 5.7 both bundles nonzero when `dim M > ℓ` | `E^u = 0` on a component `M₀`, power `b` fixing `M₀` | `|det D bⁿ| ≤ K λ^{n·dim E^s}` (identity in the frame of generating fields, angles bounded); `vol(bⁿ M₀) → 0` against `vol(M₀)` | holds | none |
| 5.7 case `dim M = ℓ` | `ℝ` on `ℝ/ℤ` by translations | `E^c = TM`, `E^s = E^u = 0`: Anosov in the source's sense; §7.12 asks both nonzero, so not `E^c`-partially hyperbolic | as stated | none |
| 5.7 case `ℓ = 0` | hyperbolic toral automorphism `[[2,1],[1,1]]` | `E^c = 0`, `dim M = 2 > 0`, eigenvalues `(3 ± √5)/2`: both bundles are lines | agrees | none |
| 6.2a against Benoist–Quint §2.4 | `μ = δ_g`, `ν = δ_x`; kernel at `x` | image of `μ ⊗ ν` under the action: `δ_{gx}`; kernel `μ ∗ δ_x`; source setting: second countable locally compact semigroup, compact metrizable space | matches | none |
| 6.2b against Benoist–Quint §2.4 | `x/2`, `(x+1)/2` with weights `½`, Lebesgue on `[0,1]`, `B = [0, ¼]` | `½·½ + ½·0 = ¼ = λ(B)`; source: stationary iff invariant for the kernel | matches | none |
| `Suggested.lean` (unchanged) | elaboration at the head | 32 `sorry` warnings, no error | holds | none |

The rows of the previous review, of `1b63863`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.4 | ProbabilisticAndMetricNumberTheory §4.1 | on `main` ("Pointwise ergodic convergence") | yes | unchanged use; the added sentence needs nothing more |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §7.8 | this pull request | yes | continuous invariant splittings |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §7.12 | this pull request | yes | "`E^s_x` and `E^u_x` are nonzero for every `x ∈ Λ`", centre may be zero: what the added sentences rely on |
| 5.7 | HyperbolicDynamicsAndThermodynamicFormalism §8.9 | this pull request | yes | strong stable sets of a dominated splitting |

- Source locators checked against the text: 6. AounSert2023 lines 77–85 (p. 2, finite first moment, `λ_1(W)`) and 157–164 (Theorem 1.5(ii), p. 4); Zhang2019 lines 169–182 (Definition 2, the remark that no topology is assumed, Corollary 1, p. 4); Benoist–Quint §2.4 for the convolution, the kernel and the equivalence.
- Library declarations: none new; the change adds no library name. `Suggested.lean` is unchanged since `1b63863`.
- Cross-roadmap citations resolved: 4 (table above). The supplier's consumer entry in HyperbolicDynamicsAndThermodynamicFormalism now also names §5.6's use of §6.9; §7.12 is unchanged since `1b63863`.
- Automatic checks: all passed. Dependency check: `depcheck: 33 roadmaps, 129 edges, 0 problem(s)`; no upward edge, no cycle. Elaboration: 32 `sorry` warnings, no error.
- Record: the change removes no layer, item or heading; three References entries gain places.
- Pull request text: the title's count (61 sections, eight roadmaps: 6 + 10 + 14 + 10 + 2 + 7 + 1 + 11) and, for this folder, the eleven sections, the two imports, the 25 `#check` lines, the dropped `cocycle` and `cocycle_add`, the new supplier with §§6.9, 7.8, 7.12, 8.9, the four new References (Aoun–Sert among them, "cited by §4.4 for the top exponent of a restriction"), the pointer sentences and the open point on `χ_W = −∞` agree with the head. The quoted description is cut after the open points; what follows was not checked.

Overlap check: read FirstPassagePercolationShapeTheorem, ClassicalErgodicTheory, HyperbolicDynamicsAndThermodynamicFormalism; the changed passages add no object; partially hyperbolic sets stay owned by HyperbolicDynamicsAndThermodynamicFormalism §7.12 and cited; nothing else shared. The one other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 4 passages compared with 3 sources (AounSert2023 lines 77–85, 157–164; Zhang2019 lines 169–182; Benoist–Quint §2.4), none shared beyond formulas and standard terms; largest share Viana 2014, not readable; contents not compared, the diff adding, removing or reordering no layer.

Research link: 4.5–4.6a state the objects of Avila's global theory of one-frequency Schrödinger operators (Avila 2009/2015) and Johnson's theorem (via Zhang 2019); 5.4–5.7 those of Spatzier–Vinhage's classification of Cartan actions (2019/2023); Layers 4–6 feed Pesin theory and one-dimensional Anderson localisation. Rests on the README's Beyond section and the three texts read.

## Not verifiable

- Benoist–Quint 2016, §2.4: the published book is paywalled (settled as uncertified). The section was read in the authors' draft on Benoist's page, where §2.4 has the same number and title as in the book's contents; no printed page is cited, so nothing depends on the pagination.
- Viana 2014, Viana–Oliveira 2016, Barreira 2017, Durrett, Kallenberg 2021: not readable; the sampled sections that cite them (2.1–2.3, 4.1–4.3, 5.1, 5.2, 7.1) are untouched since the previous review, which could not check them either.
- The part of the description after the cut of the quoted copy.

Automatic checks set aside as false positives: the name resolver lists three names as found in no library (the almost-everywhere limit of a subadditive process, its ergodic form and the limit of the integrals); they are this roadmap's own declarations in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: Viana, *Lectures on Lyapunov Exponents* (2014) has the largest share of the source mentions and could not be read; wording and contents were compared only with Avila, Zhang, Spatzier–Vinhage, Aoun–Sert and Benoist–Quint §2.4.
- Licence: Aoun–Sert is an arXiv preprint read in the version cited (2305.02879v2); Benoist–Quint §2.4 was read in the authors' draft on an author's page, the README citing the published book; no reuse of tables, figures or formalised code was found.
