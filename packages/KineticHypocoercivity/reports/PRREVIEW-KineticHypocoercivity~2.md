# Review of KineticHypocoercivity (pull request #8420 at 672a01f)
**Verdict:** needs changes

**Summary.** Changes are needed: the elliptic proof uses the wrong Hessian norm in its Bochner identity, and the Langevin target omits the cited theorem’s C² generality. There are three small corrections and no format notes. No additional scope or licence decision is outstanding.

## R01 (P2) — The Bochner identity is false with the declared operator norm.

The route for the elliptic estimate cannot use its displayed equality with the standing convention. In `TauCetiRoadmap/KineticHypocoercivity/README.md`, line 59 specifies the operator norm of the Fréchet Hessian, whereas the identity in §4.3, line 373, requires its Hilbert–Schmidt norm. For the standard Gaussian on ℝ², take Φ(x) = ‖x‖²/2 and u(x) = ‖x‖²/2 − 1. The left side is E(2 − ‖x‖²)² = 4; the stated right side is 1 + E‖x‖² = 3. Smooth compact cutoffs of the quadratic give the same limiting contradiction. Directly within the stated test class, a compact smooth v equal to ‖x‖²/2 on the unit ball has Hessian I there: the omitted squared-norm difference is 1 on that ball and nonnegative everywhere.

Use the Hilbert–Schmidt norm in the Bochner identity and the subsequent sums over coordinate derivatives, then pass to the theorem’s operator norm using ‖H‖op ≤ ‖H‖HS ≤ √d‖H‖op. This preserves the stated elliptic estimate and changes the erroneous proof identity. The Gibbs item of `TauCetiRoadmap/MarkovDiffusionOperators/README.md`, line 217, already writes the corresponding Γ₂ identity with the Hilbert–Schmidt norm.

## R02 (P2) — The Langevin target excludes the C² potentials covered by its source.

The smoothness restriction in §4.4, `TauCetiRoadmap/KineticHypocoercivity/README.md`, line 395, and `ContDiff ℝ (⊤ : ℕ∞) Φ` in `TauCetiRoadmap/KineticHypocoercivity/Suggested.lean`, line 415, loses part of the general theorem. [GS16, Theorem 1.1, printed p. 154](https://arxiv.org/pdf/1608.07889v1) assumes C², not C∞. This is a substantive restriction: Φ(x) = x²/2 + |x|³ is C² but not C³, is bounded below, has integrable exponential, and satisfies |Φ″| ≤ 7(1 + |Φ′|). Its normalized Gibbs measure has a Poincaré inequality by [V, Theorem A.1, printed p. 135 of v1](https://arxiv.org/pdf/math/0609050v1): (r + 3r²)²/2 − (1 + 6r) tends to infinity. It is therefore covered by the cited convergence theorem but excluded here.

Carry the C² Langevin theorem, using `ContDiff ℝ 2 Φ` in its signature, and extend the supporting statements accordingly. If the proof continues through the Gibbs supplier, add the required C² essential-self-adjointness statement at the end of MarkovDiffusionOperators’ Layer 9 and cite it: its present §9.1 supplies only smooth potentials. The existing native derivative carriers do not require the stronger regularity.

## C01 — The prior-work introduction contradicts the Langevin credit that follows it.

In `TauCetiRoadmap/KineticHypocoercivity/README.md`, line 525, “none treats the auxiliary operator for unbounded operators or the Langevin dynamics” includes the MolecularDynamicsFormalization entry at lines 542–543, which expressly treats periodic Langevin dynamics. Its `FORMALIZATION_MAP.md` at commit `489c2329`, entries `LangevinPositiveTimeHarris` and `LangevinCanonicalHilbertClosed`, confirms that subject. Replace the introductory claim with “none proves the unbounded auxiliary-operator theorem or L² hypocoercivity for the Langevin dynamics.” Make the same correction to the description’s **Prior work** sentence, “none treats the auxiliary operator for unbounded operators or Langevin”.

## C02 — The friction-rate docstring names the opposite spectral quantity.

In `TauCetiRoadmap/KineticHypocoercivity/Suggested.lean`, line 431, call `frictionRate` the **negative of** the spectral abscissa. For α = 1 its value is 1/2, while the matrix eigenvalues have real part −1/2, as the README’s §5.1 already says. The definition and theorem use the intended positive decay rate.

## C03 — The elliptic-estimate locator includes a proposition among the lemmas.

In §4.3, `TauCetiRoadmap/KineticHypocoercivity/README.md`, line 365, replace “GS14, Lemmas 5.3–5.7” with “GS14, Lemmas 5.3–5.5, Proposition 5.6 and Lemma 5.7”. The same locator occurs in the pull-request description. In the cited v1, item 5.6 is the proposition giving the Hessian estimate, on printed p. 31.

## Verified sound

The table uses the two-dimensional model P = diag(1,0), A = [[0,−1],[1,0]], S = diag(0,−1), B = [[0,1/2],[0,0]] where indicated. Polynomial Gaussian probes mean limits of smooth compact cutoffs; the R01 row also gives a compactly supported witness. Source numbering below is that of the explicitly linked arXiv v1 editions.

| Statement | Instances tried | Computed left side / construction | Computed right side / comparison | Result | Change |
|---|---|---|---|---|---|
| §1.1 `compRight` | P = diag(1,0), A above | AP(x,y) = (0,x); domain ℝ² | A(P(x,y)) = (0,x) | agrees | none |
| §1.1 auxiliary defining identity | T = tI, h = g = 1, t = 0,1,−1 | B + t²B = 0,1,−1 | t = 0,1,−1 | agrees; B = 0 fails at t = 1 | none |
| §1.1 existence and norm | T = tI; also D(T) = {0} | B = t/(1+t²); nondense example B = 0 | norm ≤ 1/2, equality at t = ±1 | graph-space construction consistent | none |
| §1.1 adjoint resolvent | t = 2, h = 1 | Bh = 2/5; T†T Bh = 8/5 | Bh + T†T Bh = 2 = T†h | agrees; GS14 (2.3) | none |
| §1.2 auxiliary bounds | two-dimensional model, h = (0,1) | Bh = (1/2,0); ABh = (0,1/2) | micro norm/2 = 1/2; micro norm = 1 | both bounds hold, range in K | none |
| §1.3 symmetric criterion | same model, x = (0,1), c = −1 | BSx = (−1/2,0); norm 1/2 | abs(c)‖(I−P)x‖/2 = 1/2 | agrees; GS14 Lemma 2.14 | none |
| §1.3 antisymmetric criterion | same model, c = 1/2 | I−PA²P = diag(2,1); BA(I−P) = 0 | ‖A²P(x,y)‖ = abs(x) ≤ √(4x²+y²)/2 | dense range and bound hold; GS14 Proposition 2.15 | none |
| §1.4 macroscopic coercivity | same model, x = (1,0), ΛM = 1 | ⟨BAPx,Px⟩ = 1/2 | ΛM‖Px‖²/(1+ΛM) = 1/2 | agrees; GS14 Lemma 2.12, Corollary 2.13, (2.16) | none |
| §2.1 Lyapunov theorem | H = ℝ, Tt = exp(−t)I, M = 2I, a=b=2, λ=1 | form derivative = −4x² | −2λ⟨Mx,x⟩ = −4x²; prefactor 1 | rate 1, equality | none |
| §2.1 zero-space Check | H = {0}, a = 2, b = 1 | form inequalities 0 ≤ 0 ≤ 0 | √(b/a) = 1/√2 < 1 | correctly excluded by a ≤ b | none |
| §2.2 hypothesis bundle | two-dimensional model | PAP=0, SP=0, micro=1, macro=1 | BS norm=1/2, BA(I−P)=0, resolvent range ℝ² | consistent nonzero model | none |
| §2.2 `admissibleWeight` | Λm=ΛM=1; c=0 and 1/2 | ε₀=1/4 and 2/15 | denominators 4 and 15/2 | positive; no vanishing denominator | none |
| §2.2 dissipation | model above, ε=2/15; x=e₁,e₂ | dissipation 1/15, 14/15 | ε μ ‖x‖²/2 = 1/30, 1/30 | holds; GS14 Lemmas 2.10–2.11 and DMS Theorem 2 proof | none |
| §2.3 abstract headline | Goldstein–Taylor k=1 | spectral real part −1/2 | certified rate 1/34; prefactor √(17/13) | 1/2 ≥ 1/34; GS14 Theorem 2.18, DMS Theorem 2 | none |
| §2.3 rate limit | ε→1 from below, μ=1/2 | εμ/(2(1+ε))→1/8 | μ/4=1/8 | strict bound for ε<1 | none |
| §3.1 `familyNorm` | empty family; scalar family (3,4) | √0=0; √(9+16)=5 | Euclidean lengths 0,5 | agrees | none |
| §3.1 commutator sign | A=diag(1,0), B=[[0,−1],[1,0]] | [A,B]=[[0,−1],[−1,0]] | [B,A]=[[0,1],[1,0]] | chosen sign distinguished | none |
| §3.1 `twistedForm` | preceding A,B; m=1; h=e₁; a=2,b=3,c=5 | ⟨h,h⟩+a‖Ah‖²+c‖Ch‖²=8 | mixed term 0; advertised form 8 | agrees; Lean summation parse verified | none |
| §3.1 `villaniScale` | (α,β)=(0,0),(2,0) | s=1/18,1/72 | 1/(18 max(1,α,β)²) | agrees | none |
| §3.1 twisted-norm headline | m=0, B antisymmetric | ((h,Bh))=0 | (s⁶/2)(0+0)=0 | agrees; V Theorem 18 | none |
| §3.1 nonzero coercive case | m=1, A=A′=I, B=0, α=β=0, ‖h‖=1 | ((h,Lh))=1+18⁻⁴ | s⁶/2=1/(2·18⁶) | inequality holds | none |
| §3.1 polynomial route | α=β=M, t=1/M∈(0,1] | 15 reduced minor polynomials have strictly positive coefficient lower bounds | at M=1, full determinant 159431047435/1734383463187903534361900425936896 > 0 | all 15 positive throughout; V §4.2 expansion | none |
| §3.2 norm equivalence | A=I, B=0, ‖h‖=1, s=1/18 | twisted norm²=1+s⁴; H¹ norm²=2 | 2s⁷(1−√s) ≤ 1+s⁴ ≤ 2(1+√s) | holds; V (4.3) | none |
| §3.2 coercive theorem | preceding case, κ=1 | ((h,Lh))=1+18⁻⁴ | λ((h,h))=(1+18⁻⁴)/(4·18⁶(1+1/√18)) | inequality holds | none |
| §4 Gibbs normalization | d=1, Φ=x²/2; Φ=0 | mass 1; mass 0 for nonintegrable exponential | normalized Gaussian; native tilted zero measure | total-value convention agrees | none |
| §4 velocity Gaussian | β=4; d=0 | scale 1/2, variance 1/4; point mass | covariance β⁻¹I; mass 1 | agrees | none |
| §4 product measure and finite instance | d=1, quadratic Φ, β=4 | E[x²]=1, E[ω²]=1/4, E[xω]=0 | independent Gaussian product, mass 1 | agrees | none |
| §4.1 symmetric operator | α=β=1, f=ω,ω² | Sf=−ω, 2−2ω² | Ornstein–Uhlenbeck drift and diffusion | sign and normalization agree | none |
| §4.1 antisymmetric operator | quadratic Φ, β=1, f=x,ω | Ax=−ω, Aω=x | opposite contributions in L=S−A | agrees | none |
| §4.1 Langevin operator | preceding case, general α | Lx=ω; Lω=−x−αω | matrix columns (0,1), (−1,−α) | agrees | none |
| §4.1 velocity average | β=4; f=x+ω, ω² | fS=x, 1/4; averaging twice unchanged | P²f=Pf | projection convention agrees | none |
| §4.1 microscopic inequality | β=α=1, f=ω and f=g(x) | left sides 1 and 0 | −∫Sf·f = 1 and 0 | agrees; GS16 Proposition 3.8 | none |
| §4.2 Gibbs generator | d=2, Φ=u=‖x‖²/2, x=e₁ | Δu−∇Φ·∇u=2−1=1 | elaborated definition gives 1 | summation scope agrees | none |
| §4.2 macroscopic density | quadratic Φ, β=1; modes 1,x,ω | f−GfS=1,2x,ω | multipliers 1,2,1, all nonzero | agrees with resolvent route; GS16 Proposition 3.9 | none |
| §4.3 weighted estimate | d=1, quadratic Φ, v=x | Hessian term 0; weighted gradient norm 1 | resolvent norm ‖2x‖=2 | requires C≥1/2; consistent | none |
| §4.3 Bochner identity | d=2, Gaussian, centered quadratic | ∫(Gu)²=4 | operator-norm expression 3; Hilbert–Schmidt expression 4 | fails as written | R01 |
| §4.3 compact Bochner witness | v quadratic on unit ball, compact smooth extension | omitted HS²−op² equals 1 on ball | integral gap ≥ 1−exp(−1/2)>0 | failure occurs in the test class | R01 |
| §4.4 `meanZero` | uniform two-point law, f=(1,−1), g=(1,1) | inner products with 1: 0,1 | means: 0,1 | correct subspace; zero measure gives zero L² space | none |
| §4.4 generation predicate | quadratic potential | graph closure gives Lx=ω, Lω=−x−αω | zero generator would give 0,0 | predicate distinguishes the wrong semigroup | none |
| §4.4 Langevin headline | Λ=β=α=1, c₂=0, ν₁=2 | q=15/4; (n₁,n₂,n₃)=(24,18,3) | advertised rate 1/90 ≤ abstract rate 1/34 | constants consistent; GS16 Theorem 1.1 | none |
| §4.4 C² generality | Φ=x²/2+abs(x)³ | Φ″=1+6abs(x); third-derivative limits −6,+6 | C² source applies; C∞ binder excludes it | generality lost | R02 |
| §5.1 `frictionRate` | α=1,2,5/2,10/3 | r=1/2,1,1/2,1/3 | largest spectral real parts −1/2,−1,−1/2,−1/3 | definition correct; docstring sign label wrong | C02 |
| §5.1 rate obstruction | α=2; t≥0 | ‖exp(tM)‖=exp(−t)(√(1+t²)+t) | spectral lower bound exp(−t) | ν₂≤1; endpoint need not be attained | none |
| §5.1 rational upper bound | α=1,2,5/2,10/3 | r=1/2,1,1/2,1/3 | bounds 5/4,1,25/29,75/109 | holds; equality at α=2 | none |
| GS16 sign in Proposition 3.11 | quadratic Φ, f=ω, x=1 | PASf=−α | printed +α PAf=+α | source misprint | source issue below |
| V sign in Lemma A.18 proof | V=x²/2, g=exp(−x²/2) | ∫(V′)²g²e⁻ⱽ=√(2π)/(3√3) | printed negative-divergence integral is its negative | source misprint | source issue below |
| V off-diagonal condition (4.9) | upper-triangular coefficients 1,−10; 0,1; X=(1,1) | quadratic value −8 | claimed quarter-diagonal bound 1/2; −10≤1/2 | missing absolute value | source issue below |

- Sample: all 14 requested sections; the locators in the 12 source-linked sections checked against four primary texts, with the independent derivations of §§2.1 and 5.1 checked separately; no locator marked unverified in the README.
- Signatures: all 35 named declarations inspected with `#check @`; the four omitted section-binder flags concern definitions needing no completeness. All 16 one-tactic probes remain admitted; no padding proved by `rfl`, `simp` or `infer_instance`.
- Elaboration: the original module succeeds with exactly 16 `sorry` warnings; the targeted build and every worker check passed. The signature/notation probe and the separate mean-zero/restricted-semigroup interface probe both succeed; no file in the pull request was changed.
- Pinned declarations: 18 inspected, including `HasCore` (Mathlib/Topology/Algebra/Module/LinearPMap.lean:141), `toDual` (Mathlib/Analysis/InnerProductSpace/Dual.lean:136), `starProjection` (Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean:133), `Measure.tilted` (Mathlib/MeasureTheory/Measure/Tilted.lean:44), `stdGaussian` (Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64), `HasGrowthBound` (TauCeti/Analysis/Semigroups/GrowthBound.lean:42), `restrict` and its generator comparison (TauCeti/Analysis/Semigroups/Restrict.lean:57,92), `adjointComp` (TauCeti/Analysis/InnerProductSpace/LinearPMap/AdjointComp.lean:49), and the Poincaré definition, compact-support comparison and Gaussian theorem (TauCeti/Probability/Concentration/Poincare/LogSobolev.lean:60, CompactSupport.lean:46, Gaussian/Basic.lean:60).
- Supplier citations: one cross-roadmap `Needs` citation, resolved below; all named neighbouring scopes read. Searches by object covered the pinned libraries, main, open roadmap heads and available board packages; no competing owner of the unbounded hypocoercivity targets found.
- Change audit: new roadmap, 16 theorems and 20 definitions/structures/instances; `core = true` is appropriate. No removed record, changed fingerprint unit, conflicting open head or change outside the two named folders; description matches the change apart from C01 and C03.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | MarkovDiffusionOperators §9.1 | yes, Gibbs item on main | yes, for the present smooth hypothesis | `TauCetiRoadmap/MarkovDiffusionOperators/README.md`, lines 215–218: Gibbs measure and essential self-adjointness via Layer 5; no signature for ESA is claimed. |

The repeated citation in Layer 4’s Dependencies and the supplier contract resolves to this same item. MarkovProcesses §§9.1–9.2 and §§12.1–12.6 are boundary comparisons, not dependencies; LangevinAndHamiltonianMonteCarlo excludes the underdamped dynamics.

Dependency-check output:
```text
depcheck: 159 roadmaps, 826 edges, 0 problem(s)
```
Section-check output:
```text
sections: 0 finding(s) against 3fd8c0fc084e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline inventory: abstract L² decay (§2.3), the twisted-norm inequality (§3.1, with §3.2), Langevin decay with friction dependence (§4.4), and the quadratic obstruction (§5.1), as named in the Summary. Each is statable and present in `Suggested.lean`; the separate H¹ semigroup decay is explicitly a conditional remark, not a substituted headline.

Downstream use: abstract decay, 8 clauses: real Hilbert space → native inner-product and completeness classes; C₀-semigroup and generator → Tau Ceti; core/splitting/projection → §2.2; auxiliary operator → §1.1; coercivity → §§1.4 and 2.2; auxiliary bounds → §1.3; admissible ε → §2.2; growth bound → §§2.1 and 2.3.

Downstream use: twisted-norm coercivity, 6 clauses: invariant subspace and operator families → native `Submodule` and `Module.End`; formal adjoints and commutators → §3.1; relative bounds → §3.1; explicit weights → §3.1; lower dissipation bound → §3.1; coercivity and norm equivalence → §3.2.

Downstream use: Langevin convergence and obstruction, 9 clauses: potential and β hypotheses → §4.4 (C² coverage missing: R02); invariant measure → §4.1; generated semigroup → explicit §4.4 hypothesis; invariant mean-zero core → §4.4 route and Tau Ceti’s restriction theorem; microscopic bound → §4.1; macroscopic density → §4.2 and MarkovDiffusionOperators §9.1; elliptic bound → §4.3 (route correction: R01); constants uniform in α and ν₁ → §4.4 via §2.3; impossibility of friction-independent rate → §5.1.

The external consumer `einsteinFormula_limit` was opened at commit `704d409a`: it takes the advertised C₀-semigroup and `HasGrowthBound (-κ) C` on `zeroMeanL2`. PaperLib’s `Statistics/Semiparametric/TangentSpace/Basic.lean`, line 76 at `6fbdced1`, identifies that subspace with the orthogonal complement of `indicatorConstLp` on the whole space. At the pin, `MeasureTheory.indicatorConstLp_univ` (Mathlib/MeasureTheory/Function/LpSpace/Indicator.lean:268) identifies that constant with `Lp.const`; this is precisely the roadmap’s `meanZero`. A native-carrier probe of that equality and the restricted semigroup type elaborated without warnings; it required only the ordinary `NNReal` notation scope and noncomputable section.

Overlap check: read MarkovProcesses, MarkovDiffusionOperators and LogConcaveFunctionalInequalities on main and at #6810, ExponentialIntegrators at #6810, and OneParameterSemigroups at #1325; Gibbs/ESA belongs to MarkovDiffusionOperators, functional inequalities to LogConcaveFunctionalInequalities and the pinned Poincaré library, C₀-semigroup generation to OneParameterSemigroups/Tau Ceti, PDMP total-variation/Wasserstein convergence to MarkovProcesses, numerical semigroup integration to ExponentialIntegrators. KineticHypocoercivity owns the auxiliary construction, modified-form estimates and kinetic L² application. Also read LangevinAndHamiltonianMonteCarlo’s exclusion of the continuous underdamped problem. No shared target requiring reassignment found.

Source independence: 22 statement/proof/docstring passages compared with four primary sources; no copied prose from those four texts or imported source arrangement found. Largest share: GS14, 8 of 24 locator groups before References. Its sections 2–5 concern the abstract method, spherical-velocity application, generation and appendix; these do not match the roadmap’s layers. The dependencies force auxiliary construction → abstract decay → Euclidean application → rate obstruction; Layer 3 is independent of that chain.

Research link: The abstract decay and Langevin verification belong to the kinetic Fokker–Planck hypocoercivity programme developed by Dolbeault–Mouhot–Schmeiser (2015), Grothaus–Stilgenbauer (2014, 2016) and Villani (2009), as their introductions and main theorems state. The lowest rung uses already formalized Hilbert spaces, graph operators and C₀-semigroups.

Scope: mainstream mathematics — Functional analysis and kinetic PDE: Grothaus–Stilgenbauer, JFA 267 (2014), MFAT 22 (2016); Dolbeault–Mouhot–Schmeiser, Trans. AMS 367 (2015); Villani, Mem. AMS 202/950 (2009). Venues verified from article metadata, the MFAT title page and the AMS publisher-supplied book record.

The four scope tests pass: these are analytic theorems; their central notions and headline results have the refereed sources above; none of the named paper authors or repository owners matches `brettkoonce`; the programme connects directly to the pinned operator and semigroup libraries. Publication evidence: [GS14 metadata](https://arxiv.org/abs/1207.5447), [GS16 journal title page](https://arxiv.org/pdf/1608.07889v1), [DMS author publication record](https://www.ceremade.dauphine.fr/~dolbeaul/Preprints/pub/extract.php), and [Villani’s AMS book record](https://books.google.co.uk/books?id=JtrNAwAAQBAJ).

## Not verifiable

- HN Proposition 5.5 and CG Corollary 2.3 were not read directly: the source service classified both Springer citations as paywalled. Their explicitly second-hand use was checked in GS16 §3 and Theorem 3.5, pp. 160–161; neither supplies an unproved conclusion in the signatures.

## Source issues

- **Misprint** in GS16 at Proposition 3.11, pp. 163–164: the source says PAS equals positive αPA; it should be −αPA, as its own integration by parts gives; affects the proof.
- **Misprint** in V at Lemma A.18 proof, printed p. 161 of arXiv v1: the source says integration by parts produces negative div(g²∇V) and negative expanded terms; it should be positive div(g²∇V) and positive expanded terms; affects the proof.
- **Misprint** in V at equation (4.9), printed p. 33 of arXiv v1: the source says an upper bound on the signed off-diagonal coefficient implies coercivity; it should bound the absolute value of that coefficient; affects the proof.

## For the human reviewers

- none
