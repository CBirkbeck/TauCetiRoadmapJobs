# Review of PointProcessLikelihood (pull request #3440 at 5fe7e67)

**Verdict:** accepted

**Summary.** Accepted: no finding. The finding of the previous review is repaired (the maximum-likelihood theorem of 2.4 now takes a convex parameter set, and the example that refuted the old statement is a Check, which I recomputed), and so are its small correction and its format note; every statement was recomputed on degenerate and numerical instances and none failed. There are two small corrections and one format note, none blocking. No cited book could be read legally, so no page locator was checked against its text, and the reuse of eight declarations from the PointProcesses proposal is left to the human reviewers.

## C01 — Two prose headlines of 2.4 leave part of their hypotheses in the source: the growth of g in the Ibragimov–Has'minskii theorem, and the meaning of asymptotic efficiency

A reader without Kutoyants' appendix cannot write the Ibragimov–Has'minskii theorem down from lines 511–517, and the part that is written is not enough by itself. The tail bound is given as `E Zₙ(u)^{1/2} ≤ exp(−g(|u|))` with nothing said of g, and the moment bound (A.1) is named without its right side. With g = 0 the tail bound holds for every likelihood ratio (`E Z^{1/2} ≤ (E Z)^{1/2} ≤ 1`), and the conclusion then fails: for a model whose law is periodic in the parameter (n observations of a planar Gaussian with mean (cos 2πθ, sin 2πθ), θ ∈ ℝ), `Zₙ(u + √n) = Zₙ(u)`, the increments are smooth and the finite-dimensional limits are those of the Gaussian shift, yet a maximizer may be chosen at û + √n. So the growth of g carries the theorem. In the same way "asymptotically efficient in the sense of Kutoyants Def 2.2" (line 509) is not stated.

It would be enough to write the right side of (A.1), a bound `B(1 + Rᵃ)|u₂ − u₁|^α` for |u₁|, |u₂| ≤ R, to say which g are allowed (in Ibragimov and Has'minskii's theorem, g increases to ∞ with `yᴺ e^{−g(y)} → 0` for every N; check it against (A.2)), and to say in one clause that efficiency is equality in the bound (2.9) of 2.3 at every ϑ ∈ Θ.

## C02 — The link from Downstream consumers to "Beyond this roadmap" points at a heading that no longer has that name

In Downstream consumers, line 970, the link target is the anchor of the former heading ("… a roadmap for a roadmap; do not implement"); the heading is now `## Beyond this roadmap` (line 1104), so the link leads nowhere. Change the target to `#beyond-this-roadmap`.

## N01 — The bound K of the mean-one criterion is "locally integrable" in the README and has no measurability in Lean

`martingale_jacodLikelihood` (`Suggested.lean`, lines 625–626) asks only that the lower integral of K be finite. The statement stays true (a measurable λ ≤ K lies below a measurable minorant of K with the same integral), so this is form: adding `Measurable K` would make the Lean hypothesis the README's.

## Earlier findings

- R01 (the maximum-likelihood theorem of 2.4 false for a parameter set with infinitely many components): repaired. README 2.4 has "on an open bounded convex Θ" (line 488), the Summary and the Conventions say so, and `KutoyantsMLEConditions` has the field `convex : Convex ℝ Θ` (`Suggested.lean`, line 396). The counterexample is the last Check of 2.4 (lines 561–571); I rederived that B1–B5 and the continuity on the closure hold for it and that every maximizer is at least 3 (values in the table). The Check on the continuity on the closure now uses the convex Θ = (1, π), with the same limit 0.200662.
- C01 (periodic intensities of 2.5 and filtered likelihood of 4.5 stated by pointing at the source): repaired. 2.5 gives both families, the parameter set and σ² (lines 581–590); 4.5 gives the larger history, the hypothesis on λ, the projection λ̂ and the conclusion (lines 911–925), and Scope boundaries names it as the one change of history owned (lines 1038–1039). Both statements were recomputed (table).
- N01 (the module docstring did not say which prose headlines are not stated in Lean, or why): repaired, `Suggested.lean`, lines 12–22.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 likelihood ratio | Lebesgue [0,1], ρ=1,2; ρ₁=0; Dirac atom; cocountable S; ∫ρ₁=∞ | P(N=3)=0.180447 both ways; δ_∅ both sides; atom 1.367879 vs 0.735759; mass 0.600424; left 0, right ≠ 0 without the hypothesis | holds; each hypothesis used | none |
| 1.2 absolute continuity | ν₀=0; ν₁=0; event "a point in A" | δ_∅ has mass `e⁻¹`<1; `e⁻¹`>0; 0 against `e^{−ν₁W} ν₁(A)` > 0 | iff holds both ways, atoms allowed | none |
| 1.3 Hellinger affinity | ρ=1,4; n-th term of the Poisson sum; atom; ρ=1/u; ∫ρ₁=∞ | 0.606531; sum gives `exp(∫√(ρ₀ρ₁) − ½∫(ρ₀+ρ₁))`; atom 0.364175; 0 vs 1; 0 = 0 | holds | none |
| 1.4 Kullback–Leibler | ρ=1,2 series; ρ₁=0; ∫ρ₀=∞; argument order of `klDiv` | 0.386294 both; 1; ∞=∞ with integrand ≥ `ρ₀/2 − 3ρ₁/2`; `E₁(N log 2 − 1)` | holds | none |
| 1.5 Poisson CLT | fₙ=`n^{−1/2}`; atom nδ_a; g(u)=u on [0,2]; p=0 | variance 1; `n^{−1/2} − √n` → −∞; mean 0, variance 8/3; trivial | holds | none |
| 1.6 Kakutani (pointer) | supplier statement at its open head | ν≪μ factors and summable ⇒ ≪; not summable ⇒ ⟂ with no hypothesis | matches the citation | none |
| 1.7 Poisson dichotomy | h=1+e^{−x}; h=4; h=0; one atom; ν=0; piece laws | 0.096051; ∞; ν(X); 0.606531 vs 0.869830; δ₀=δ₀; `2(1−e^{−cₖ/2})` summable iff Σcₖ<∞ | holds, atoms allowed | none |
| 2.1 definitions | ρ≡ϑ=3; two points; W=ℝ; linear trend | score 1/3, 1/6 without factor 2; information 2/3; 0.386273 both; `e⁻⁶`=0.002479 | hold; sanity check not one-tactic | none |
| 2.2 LAN | constant ϑ=2, u=1; expansion from (2.6), (2.7); simulation | (2.6): 0.001141, 0.000121; (2.7): −0.022387, −0.007331; `∫⟪u,φq⟫² dΛ=‖u‖²`; remainder sd 0.097, 0.034, 0.011, 0.0035 | log ratio = `⟪u,Δ⟫ − ½‖u‖² + o(1)` | none |
| 2.3 Hájek–Le Cam, convolution | N/n, squared loss; constant estimator; supplier 7.5–7.6 | risk 1 = `∫z² dN(0,1)`; 0 at h=0, ‖h‖² at h; lower semicontinuous bowl-shaped loss, `cₙ(h)=h`, A=1 | matches supplier | none |
| 2.4 MLE theorem | constant family in B1–B5; p=0; Θ=∅; Θ=(1,π) perturbed at π; non-convex Θ | 3.05, 3.0005; (2.18) ≥ `a^{3/4}/√b`; trivial; 0.200662; `6n′−5√n′` vs `2.08n′`: 23.75 vs 12.48, 270.29 vs 106.08 | holds under convexity; controls correct | none |
| 2.4 Ibragimov–Has'minskii (prose) | g=0 with a periodic model | `E Z^{1/2} ≤ 1` always; `Zₙ(u+√n)=Zₙ(u)`; maximizer at û+√n | hypothesis on g not stated | C01 |
| 2.5 windows | n=5 copies; linear trend; model A a=2, λ₀=0.7; model B a=½, b=1.3 | 10/3; 2475.662913 closed form = quadrature, `Iₙ/n²`→0.25; 6.093636 both; 1.404488 both | hold; σ² formulas rederived | none |
| 3.1 carrier, history | δ at time 0; double event; two marks at one time; Σδ_{1/k}; `pastRestrict 0` | excluded; mass 2; mass 2 on {1}×E; infinite on [0,1]; zero measure | definitions determine the object | none |
| 3.2 compensators, intensities | mass at time 0; deterministic event; Exp(γ) event; sets Gₙ | `E A({0}×E)=E N({0}×E)=0`; atom δ_s⊗κ; γ(t∧X); mass ≤ n | uniqueness holds | none |
| 3.3 compensated integrals | H=1; H=1{t=T₁} | mean 0; 0.632121 ≠ 0 | holds | none |
| 3.4 hazard, Poisson intensity | Exp(γ); Gamma(2,2); Q uniform; A=`nnvolume`⊗Q | hazard γ; 4/3 at u=1; `E N((1,3]×[0,½])`=1; finite on compact × E | hold | none |
| 4.1 Jacod's likelihood | λ≡c; without +1; T=0; event jump and drift | mean 1; `e^{−1.3}`=0.272532; L(0)=1; jump `L(λ−1)`, drift `−L∫(λ−1)dQ` | holds | none |
| 4.2 supermartingale, mean one | rates k²; K≡4; non-measurable K | 0.963945, 0.699374, 0.270000 (simulation 0.694); `e⁴`=54.598150, `e⁹`=8103.083928; measurable minorant | hold; strict in general | N01 |
| 4.3 Girsanov | λ≡2, T=1.3; after T | P(N=3)=0.217572 both ways; intensity 1 | holds | none |
| 4.4 Jacod, uniqueness, Watanabe | hazard 1/(1−t) before first event; exploding deterministic rate; 2N(t/2); T=0 | `(1−T)e^T · e^{−T}` = P(U>T); no law on the carrier; intensity 1, jumps 2; P(univ)=1 | hold | none |
| 4.5 bounded intensity, filtered likelihood | λ≡2; c=0; `E_R[L(T)|𝓕ₜ]` vs `E_R[L(t)|𝓕ₜ]`; λ̂=0 set | E L=1; factor 1 vs 0; equal, L a 𝓖-martingale on [0,T]; null since λ>0 | hold | none |
| 5.1 Hawkes compensator | ν=1, h=e^{−s}, events 0.5, 1.2, T=2; s=T; s=0 | 3.327541 both; 1.496585; H(0)=0; no mass at 0 | holds for every path | none |

- Source locators checked against the text: 0 of 73 page locators; the seeded sample (1.1, 1.3, 1.4, 1.6, 1.7, 2.1, 2.2, 2.5, 3.2, 3.3, 3.4, 4.1, 4.3, 4.4, 5.1) was checked by recomputation and against the suppliers only.
- Library declarations opened at the pin: `Filtration.predictable` (Mathlib/Probability/Process/Predictable.lean:52, generated by {⊥}×A and (i,∞)×A), `TendstoInDistribution` (Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean:64, asks almost-everywhere measurability), `multivariateGaussian` (Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:166); the 15 Mathlib names of the supplier contracts elaborate; no Poisson random measure, compensator, Hellinger affinity or Kakutani dichotomy in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 26 section citations in seven roadmaps (six on main, one open), all present and cited for what they state; the twelve local copies compared with the suppliers' files, identical; the eight copied declarations compared with the PointProcesses head, identical up to binders.
- Dependency check: `depcheck: 34 roadmaps, 258 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings and nothing else; no `set_option`, no sorry'd data, one Mathlib import. `#check @name` for all 57 declarations on a copy: each theorem carries the binders its README statement needs (standard Borel marks, probability Q and P₀ in Layer 4); nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `intros; rfl`) on a copy: 0 of 22 close.
- Numerical Checks recomputed: every Check with a printed decimal, by machine, all equal to the README's to the printed digits; the simulated remainders of 2.2 agree in size with another seed.
- Pull request text against the head: 38 headlines, 20 with a Lean name, 22 `sorry`, the pins and the supplier list all agree with the head.

Overlap check: read PointProcesses, InfiniteVolumeGibbsPointProcesses, EquivalenceOfGaussianMeasuresAndInfillAsymptotics, SpatialPointPatternStatistics, SpatialCoxAndClusterProcesses, FiniteGibbsPointProcesses, SpatialPointProcessFoundations, DeterminantalPointProcesses; the temporal carrier, compensators, intensities, hazard compensator, Poisson embedding, Watanabe's characterization and the Hawkes intensity are shared with PointProcesses, which is not a citable supplier and places likelihoods and the point-process Girsanov theorem outside its scope, so they are stated here (decision flagged to the human reviewers); Kakutani's dichotomy is owned by BayesianInverseProblemsAndGaussianPriors and cited; the finite-configuration carrier and Poisson densities by FiniteGibbsPointProcesses and cited; SpatialPointPatternStatistics assigns likelihood and Kutoyants' asymptotics to this roadmap; nothing shared with the others.

Source independence: 0 passages compared with 0 sources, since none of the six cited books could be read; largest share Kutoyants, 27 of 73 page locators (DVJ II 19, Brémaud 16); contents not compared with Kutoyants, whose contents page could not be read.

Research link: Layer 2 is the likelihood asymptotics of Kutoyants (1998) for Poisson experiments, resting on Ibragimov and Has'minskii (1981); Layer 4 is Jacod's likelihood formula and the point-process Girsanov theorem as in Daley and Vere-Jones (2008) and Brémaud (2020), the basis of Hawkes likelihood inference. Rests on the README.

## Not verifiable

- Kutoyants (1998), Brémaud (2020), Daley and Vere-Jones I (2003) and II (2008), Reiss (1993): each resolves only to a paywalled publisher page; no locator was read at its text.
- Karr (1991): no legal copy found.
- Kutoyants' A1–A3 and B1–B5 as transcribed in the two structures, and the forms of (2.14)–(2.19): checked for internal consistency and against the README's Checks only.
- That Kutoyants asks Θ open and bounded only, that his proof of Lemma 2.2 integrates along segments, that his models A and B and Prop 2.3 are as written in 2.5, and that Brémaud's Thm 5.5.7 assumes a square-integrable L(T): statements about the sources, not read.

Automatic checks set aside as false positives: the two mentions of the PointProcesses proposal (README, Prior formalization; one comment in `Suggested.lean`) are a credit for copied declarations, not a citation of it as a supplier; the lead that `TemporalPointMeasure.IsTimeSimple` is declared nowhere (it is declared in `Suggested.lean`, line 497).

## Source issues

- none

## For the human reviewers

- **Licence and ownership.** Eight declarations of Layer 3 are copied, as the README (lines 1147–1153) and the description say, from the `Suggested.lean` of pull request #417 (PointProcesses, another contributor, unmerged). Which roadmap owns them is yours to decide.
- **Not tested.** Wording and arrangement were not compared with any source: all six books are paywalled or unavailable. Kutoyants has the largest share of locators (27 of 73).
- **Supplier still open.** 1.7 rests on Kakutani's dichotomy of BayesianInverseProblemsAndGaussianPriors 1.2 (#3261), which the description lists as a dependency that merges first.
