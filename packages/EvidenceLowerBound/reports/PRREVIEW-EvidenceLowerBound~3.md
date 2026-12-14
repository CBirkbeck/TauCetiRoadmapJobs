# Review of EvidenceLowerBound (pull request #2988 at 2e682f3)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review had no open finding, and the material this head adds (the identity of 1.4, the move of the weight, the machines and the EM objects to the pinned Tau Ceti, the stacking example of Layer 4, the M-step remark of 5.1) was recomputed with the rest of the roadmap: every statement, Check and locator I tested came out as written, and no theorem closes with one tactic. There are no small corrections and one format note. Three facts are left for the human reviewers (the subject area, the targets proved here without a source statement, and the preprints and the outside formalization named in the text).

## N01 — In the E-step paragraph of 5.1 the pronoun "its" has the wrong antecedent

In 5.1 (line 671) the sentence "so the posterior `p_θ / p_θ(Z)` is `missingLaw ρ f θ` and its logarithm is `obsLogLikelihood ρ f θ`" reads as the logarithm of the posterior; the evidence is meant. "and the logarithm of the evidence is `obsLogLikelihood ρ f θ`" would say it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weight and estimate (Tau Ceti) | `n = 0`; `f = 1`; `p = ∞·δ`, `q = δ` | `isEstimator … 0 = 0⁻¹·0 = 0`; `f = 1` gives `(1/n) Σ w`; `w = ∞.toReal = 0` | holds | none |
| 1.2 Bayes with a density | uniform prior on `{0,1}`, `ℓ z 1 = 1/4, 3/4`; `μ = 0`; `m(x) = 0` | joint `(1/8, 3/8)`, evidence `1/2`, posterior `(1/4, 3/4)`; `κ ∘ₘ μ = 0` vacuous; `{m = 0}` has mass `∫_{m=0} m dν = 0` | holds | none |
| 1.3 `elbo`, `iwElbo` | running example `k = 1..5`; `k = 0`; `q = p` | `L_k = −0.143841, −0.071921, −0.046524, −0.034115, −0.026867`; `(1/2)log(3/4) = −0.143841`; `k = 0`: `0 > log(1/2)`; `w = 1`: `L_k = 0` | holds | none |
| 1.4 identity and equality case | `r = q` uniform, `p = (1/4,3/4)`; `r = δ₁`; `p = δ₀, r = δ₁`; signs of `neg_llr`, `llr_smul_right` | `−0.14384 + 0.14384 = 0`; `log(3/4) + log(4/3) = 0`; junk `elbo = 0 = log 1`, `KL = ∞`; `llr r (c p) = llr r p − log c`, `c = p(Z)⁻¹` gives `+ log p(Z)` | holds | none |
| 2.1 monotone, `≤ log p(Z)` | running example; `w = (0,2)`; `w(n) = exp(−4ⁿ)`; `q = δ₀, p = δ₀+δ₁` | increasing to `< 0`; junk `L_1 = (1/2)log 2 > 0`, `L_2 = (1/4)log 2`; `∫ log w dq = −Σ 2^(n−1) = −∞`, `p(ℕ) ≤ e⁻¹`; `L_k = 0 < log 2` | holds | none |
| 2.2 convergence | `w = (0,2)`; `w = exp(−T)`, `P(T>t) = 1/log t`; `w(n) = (3/2)ⁿ/2`; Fatou step | `P(M_k = 0) = 2^(−k)`; `E min T = e + ∫_e^∞ (log t)^(−k) dt = ∞`; `Σ 2^(−(n+1)) (3/2)ⁿ/2 = 1`; `E D_k = L_k − ∫ log w dq` | holds | none |
| 2.3 equality, strict increase | `p = 3q`; `q = (1/4,3/4), p = (1/8,3/8)`; `q = δ₀, p = δ₀+δ₁`; `w = (0,4)`; `{0,1,2}` example; `k = 1` | `L_k = log 3`; `log(1/2)` both sides; both sides of the iff false (`0 < log 2`); junk `L_1 = L_2 = log 2 = 0.693147`; weights `1/2, 3/2` again; `M_1 = w = c` directly | holds | none |
| 3.1 `iwJoint` is the selection law | running example `n = 1`; `n = 0`; all weights `0`; `p = ∞·δ` | densities `1, 1/2, 3/2, 1` give masses `1/4, 1/8, 3/8, 1/4`, sum `1`, same by enumeration; density `1` on `w > 0`; `0/0 = 0` both sides; both sides `0` | holds | none |
| 3.2 gap is a relative entropy | running example `n = 1`; `n = 0` | reference `(1/8,1/8,3/8,3/8)`; `(1/4)log 2 + (1/4)log(2/3) = 0.0719205 = −L_2`; `n = 0` is 1.4 with `r = q` | holds | none |
| 3.3 two gaps | running example `n = 1`; `n = 0`; density bound | `ρ_1 = (3/8, 5/8)`; `0.0380984 + 0.0338221 = 0.0719205`; `elbo p ρ_1 = −0.0380984 ∈ [−0.0719205, 0]`; `w/R ≤ n + 1` | holds | none |
| 3.4 SNIS mean and bias | `t = 1_{1}`, `n = 1`; `n = 0`; normalisation of `tvDist` | mean `(0 + 3/4 + 3/4 + 1)/4 = 5/8`; bias `1/8 ≤ 0.379264`; `tvDist μ ν = ∫ │1 − dμ/dν│ dν`, so `C·tvDist ≤ C√(2 KL)` | holds | none |
| 3.5 convergence of the selected law | running example; `q` the posterior | `0.0380984 ≤ 0.0719205`; constant weight gives density `1`, `ρ_n = q`, divergence `0` | holds | none |
| 4.1 greedy step | `W = log 3`, `q = δ₁`; `p' = δ₀`; grid `a/12` | laws `(1/3, 2/3)`; aggregate `(1/4, 3/4)`; `2187/2048 > 1`; `11/16 > 2/3`; junk hypothesis holds, `1/2 < 2/3`; hypothesis iff `x³(1−x) ≥ 8/81`, new mass `1/2 + x/4`: `a = 8, 9` only | holds | none |
| 4.2 adding a layer, `transposeParams` | `W = log 3, b = log 2, c = 0`; index types against `Params ι κ = EuclideanSpace ℝ ((κ × ι) ⊕ ι ⊕ κ)`; `θ'` bias `log 3` | joint weights `1, 1, 2, 6`; hidden law `(3/10, 7/10)` = transposed visible law; biases in place `(1/5, 4/5)`; `inl (p.2, p.1)`, biases swapped; `(1/4, 3/4)` | holds | none |
| Layer 4 stacking example | machines `(log 3,0,0)`, `(log 3, log 2, 0)`, `(0, log(11/5), 0)`, `q = δ₁` | `64/625 = 0.1024 > 8/81 = 0.0988`; second aggregate `11/16`; first hidden law `67/84`; `v = 1`: `7/10` then `235/336 = 0.69940`; both `> 2/3` | holds | none |
| 5.1 global maxima and remarks | `f = (1,3), (1,1)`; `ρ = δ₀, q = δ₁`; `f = (0,1)`; `ρ = 0`; M-step identity | `F = log 4`, `(1/2)log 12`, `log 2`; junk `0 > log(1/2)`; `(1/2)log 2 > 0`; no `q ≪ 0`; `F − Q = log 4 − (3/4)log 3` for both parameters | holds | none |
| Scope: `elbo p r = ∫ log ℓ dr − KL(r ‖ μ)` | `r = μ`, `ℓ = 1/2, 1/4` | `dp/dr = ℓ·dμ/dr`; `KL = 0`, bounds `log(1/2)`, `log(1/4)` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4, supplier contracts | ImportanceSamplingAndVarianceReduction §2.1 | yes, on main | yes | `snisEstimator` there has the same body; the open revision of that roadmap keeps 2.1 |
| 3.4 | ImportanceSamplingAndVarianceReduction, scope | yes | yes | "nonasymptotic bias and mean squared error bounds for self-normalized importance sampling" are outside its scope |
| 1.1, scope | ImportanceSamplingAndVarianceReduction 1.1 | yes | yes | realised by `TauCeti.isWeight`, `TauCeti.isEstimator`, `TauCeti.integral_mul_isWeight` at the pin |
| 4.1, scope | RestrictedBoltzmannMachines 1.1–1.2, standard example, scope | yes | yes | `jointLaw_eq_compProd` in 1.2; deep belief networks listed outside its scope |
| 5.1, scope | MathematicalStatisticsSemiparametric 7.1–7.2 | yes | yes | `missingLaw`, `emQ`, `IsEMStep` in 7.1; monotonicity in 7.2 |
| scope | DenoisingDiffusion 1.1 and Layer 4 | yes | yes | boundary only; 1.1 is the isotropic Gaussian divergence |

- Previous review (accepted, no finding, no correction): nothing was left open. Its two source issues were re-read in the text and stand (below).
- Source locators checked against the text: 20 in five sources, all at the stated places (BurdaGrosseSalakhutdinov2016 lines 164–172, 178–193, 201–203, 551–637; DomkeSheldon2018 lines 161–171, 174–179, 191, 199, 217–220, 930–1002, 1020–1062, 1063–1075; KingmaWelling2014 lines 113, 117; HintonOsinderoTeh2006 lines 262, 403, 446–466, 474–482, 497–507, 535; NealHinton1998 lines 93, 135, 147, 154, 175, 188, 203–214).
- Library declarations opened at the pins: 60 names elaborated with `#check` (44 Mathlib, 16 Tau Ceti), all found; statements read for `ae_eq_posterior_of_compProd_eq`, `posterior_eq_withDensity`, `neg_llr`, `llr_smul_right`, `toReal_klDiv_of_measure_eq`, `klDiv_compProd_eq_add`, `tvDist_eq_integral_abs_rnDeriv_of_ac`, `ConcaveOn.le_map_integral` (`IsClosed s`), `TauCeti.integral_mul_isWeight`, `TauCeti.integrable_llr_of_ae_le`, `TauCeti.etvDist_sq_le_two_mul_klDiv`, `emQ_sub_le_obsLogLikelihood_sub`, and the definitions `Params`, `energy`, `missingLaw`, `emQ`, `IsEMStep`. The pinned Tau Ceti has no self-normalized estimate and no statement of 1.4 (its `toReal_klDiv_tilted_right` is the tilted form for two probability measures with finite divergence, not 1.4).
- Automatic checks: all passed. Dependency check output: `depcheck: 26 roadmaps, 109 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/EvidenceLowerBound/Suggested.lean`: 13 `sorry` warnings and nothing else. `#check @name` for all 18 declarations compared with the README: the only binders dropped are `[Fintype ι]`, `[Fintype κ]` on `transposeParams`, whose body does not use them; 2.3 has `q ≪ p` and integrability outside and `p ≪ q` before the strict increase only, as in the README.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a copy: none of the 13 theorems closes.
- Headline theorems (README summary): the importance-weighted bounds (2.1–2.3), the augmented view (3.1–3.5), the greedy step (4.1–4.2), the global maxima of the free energy (5.1), with Bayes' formula 1.2 and the identity 1.4; all stated in `Suggested.lean`, none through a stand-in. The title and description agree with this head (13 theorems, 5 definitions, one verbatim copy, three Tau Ceti modules, the hypotheses of 2.2–2.3, the suppliers).
- Downstream use: Burda–Grosse–Salakhutdinov Theorem 1 as corrected, 5 clauses: finite `p`, probability `q` → conventions; `q ≪ p`, `log w ∈ L¹(q)` → hypotheses of 2.1; monotone and bounded → 2.1; `p ≪ q` → hypothesis of 2.2; limit → 2.2; all in Lean.
- Downstream use: Domke–Sheldon Theorem 1, 4 clauses: the augmented law → `iwJoint` (3.1) and `iwJoint_eq_bind`; the augmented posterior → `Measure.prod`, `Measure.pi`; the divergence → Mathlib `klDiv`; the gap → `iwElbo` (1.3), stated in 3.2; all in Lean.
- Downstream use: the evidence lower bound identity (taken from the open MeanFieldAndBeliefPropagation, which copies `elbo` of 1.3), 3 clauses: `elbo` → 1.3; posterior `(p univ)⁻¹ • p` → conventions; identity and equality case → 1.4, in Lean. That roadmap's scope still says the identity is recalled in 1.3 and is no target here; at this head it is the target 1.4.

Overlap check: read RestrictedBoltzmannMachines, ImportanceSamplingAndVarianceReduction (main and its open revision), MathematicalStatisticsSemiparametric, MultipleImportanceSampling, MeanFieldAndBeliefPropagation, and searched GaussianChannelsAndWaterFilling and RefinedMinimaxLowerBounds for the objects (no mention); shared objects are cited, not owned twice: weight, estimate and self-normalized estimate (owner ImportanceSamplingAndVarianceReduction), machines and conditional kernels (owner RestrictedBoltzmannMachines), EM objects and EM identity (owner MathematicalStatisticsSemiparametric), `elbo` and its identity (owner this roadmap; MeanFieldAndBeliefPropagation copies `elbo` and cites it); nothing else shared.

Source independence: 13 passages compared with 5 sources (8 at verified locators, 5 further: the remark of 2.2, the route of 3.4, the definition of 4.2, the M-step remark of 5.1, the docstring of `iwJoint_eq_bind`), none shared beyond formulas; largest share DomkeSheldon2018, 6 of 18 locators in the layers; contents compared with DomkeSheldon2018 (sections 1–7, appendix A.1–A.3): independent, only Layer 3 draws on its section 3.1 and appendix A.2, and it places Lemma 4 after Theorem 2 as its dependencies require.

Research link: Layer 2 is Theorem 1 of Burda–Grosse–Salakhutdinov (2016); Layer 3 the augmented-proposal analysis of Domke–Sheldon (2018); Layer 4 the greedy guarantee of Hinton–Osindero–Teh (2006); Layer 5 the global part of Theorem 2 of Neal–Hinton (1998). Rests on the README's references and the five texts read.

## Not verifiable

- none

## Source issues

- **Error** in BurdaGrosseSalakhutdinov2016 at Theorem 1, p. 4 (restated as part 3 of Appendix A, p. 10): the source says that a bounded weight makes the bounds converge to the log-evidence; it should be assumed also that the weight is positive almost surely with enough integrability of its logarithm, since otherwise every bound can be `−∞`; affects a stated result.
- **Gap** in BurdaGrosseSalakhutdinov2016 at Appendix A, part 3, p. 10: the source says that almost sure convergence of the averaged weights gives convergence of the expected logarithms; it should be supported by a domination or Fatou argument for the logarithm, which is unbounded below; affects the proof.
- **Gap** in HintonOsinderoTeh2006 at §4, the paragraph after eq. (9), p. 6: the source says that applying the greedy step recursively never decreases the log probability of the data under the full model; it should be claimed for the variational bound only, since a third layer can lower the log probability (`7/10` to `235/336` in a one-unit example); affects nothing.

## For the human reviewers

- **Scope.** The subject is the theory of variational inference in machine learning; the five sources are three conference papers (ICLR 2014, ICLR 2016, NeurIPS 2018), a Neural Computation article and a book chapter (README References).
- **Scope.** Several targets have no source stating them and are marked "proved here": 1.2, 1.4 for a measure proposal, 2.2 under its hypotheses, 2.3, the bias bound of 3.4, 3.5, the exact form of 4.1–4.2, the converse in 5.1.
- **Licence.** Hinton–Osindero–Teh and Neal–Hinton are read from preprints on an author's page (README References). The README names an outside formalization of 1.4, `google-deepmind/formal-papers` (Apache-2.0); its declaration exists there, stated for densities, with other binders than `elbo_add_toReal_klDiv_eq_log`.
