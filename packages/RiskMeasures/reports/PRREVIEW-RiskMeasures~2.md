# Review of RiskMeasures (pull request #2895 at 00eda43)

**Verdict:** accepted

**Summary.** Accepted: the three small corrections and the format note of the previous review are all repaired at this head, and the full re-read found no false statement, Check or route sentence, in the old text or in the new Layer 5 and the new boundary with StochasticOrders. The twelve headline theorems are stated in `Suggested.lean` at the README's generality, nothing duplicates the pinned libraries or another roadmap, and the Rockafellar–Uryasev text, unread last time, was read and its three locators hold. There is one format note (Layer 5 has no source locator), not blocking; the human reviewers have one licence question and the scope to confirm.

## N01 — The statements of 5.1 carry no source locator, although the survey states the first two

The first two bullets of 5.1 (Value at Risk is a positively homogeneous monetary risk measure for `0 < t < 1`; Average Value at Risk is coherent for `0 < t ≤ 1`) are what Föllmer–Schied say on p. 3 around (2.1), with the same ranges of the level, and the third is the maximal form of their (5.5), p. 6. A parenthesis with those locators, and "derived here" for the identification of the zero-penalty set, would match the other layers.

## Verified sound

Previous review (head 0a124d7), remark by remark:

- C01 (range of `t` and integrability in the bullet `VaR ≤ AVaR` of 4.1): repaired. The bullet now reads "For `0 < t < 1` and `x ↦ max(−x, 0)` integrable, `valueAtRisk μ t ≤ averageValueAtRisk μ t`, since `s ↦ −q⁺(s)` is antitone on `(0, t]`".
- C02 (maximizer of 4.3 at `t = 1`): repaired. The route now reads "For `t < 1`, equality holds at the `Q` with density …", after "for `t = 1`, `Q = P`".
- C03 (strong representation (4.6) cited without its continuity hypothesis): repaired. 2.1 now says "which the source gives for bounded measurable functions under continuity from below (4.5); on a finite set with the discrete σ-algebra that continuity follows from the Lipschitz bound of 1.1", and (4.5) is in the References.
- N01 (three locators): repaired. Proposition 3.1 of Artzner–Delbaen–Eber–Heath is in the References; (3.3) of Acerbi–Tasche is given on p. 7; the claim on T, PH, M is located "after the two Remarks that follow Definition 3.3".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 axioms, acceptance set | mean + deviation with `P=(9/10,1/10)`, `Y=(0,10)`; `E_P[X]`; empty `Ω` | `E[−Y]=−1`, `σ=3`, `ρ(Y)=2>0`; `E_P[(1,1)]=1>0`; `ρX=ρX−m` fails | sound; Föllmer–Schied Defs 2.1–2.3 p. 2, ADEH Axioms T, S, PH, M, Def 2.4 read | none |
| 1.2 `convexOn_iff_convex_acceptanceSet`, `homogeneous_iff_cone_acceptanceSet` | one point `−x²`, `x³`; `−min X − 1`; `t=0` | sets `ℝ`, `(−∞,0]`, `ρ(2)=8≠2`; `(−1,−1)` in, `(−2,−2)` out; `ρ(0) ≤ 2ρ(0)`, `ρ(0) ≤ 0` | sound, both directions; Föllmer–Schied §3 p. 3 read | none |
| 1.3 `riskMeasureOf_isMonetary_and_acceptanceSet_eq` | `A=∅`, `A=univ`, `A={0}` on two points, `Ω=ℕ`, `A=(0,∞)`, empty `Ω` | `sInf ∅=0`; `sInf ℝ=0`; `−1` vs `0`; `0=0`; `[0,∞)≠A`; `hbdd` fails | sound; (3.2)–(3.5) p. 3, ADEH Prop 2.1 p. 8 read | none |
| 2.1 `isGreatest_sub_minimalPenalty` | `E_P[−X]`, `P=(1/2,1/2)`, `Q=(1/3,2/3)`, `Y=(1,−1)`; trivial σ-algebra; route with `X+λ1_ω`, `X+m` | `E_Q[−cY]=c/3`; `0≠−1`; `w ≥ −(ρ(X)−s)/λ`, `m(1−∑w) ≤ ρ(X)−s` | sound; (4.2), (4.5), (4.6) p. 4 read | none |
| 2.2 `isGreatest_integral_of_isCoherent`, `isCoherent_sSup_integral` | `𝒬=∅`; `P=(1,0)`, `X=(0,−1)` | `sSup ∅=0≠−1`; `ρ(X)=1≠0` | sound; ADEH Prop 3.1 p. 10, Prop 4.1 p. 16 and the set in its proof read | none |
| 2.3 `isConvex_entropicRisk_and_minimalPenalty_eq` | `P=(1/2,3/10,1/5,0)`, `Q=(1/10,0,9/10,0)`, `c=0,5`; `Q=(1/4,1/4,1/2,0)`, `β=1/2,1,3`; `β=−1` | `0.9304`, `1.1907`, `KL=1.1927`; `0.47856`, `0.23928`, `0.07976` on both sides; `−0.6201>−0.7169` | sound; (5.1) p. 5, penalty p. 6 read | none |
| 3.1 `valueAtRisk_monotone_cash_homogeneous` | `X=±1`, `t=1/2`; `c=0`; zero measure | `q⁺=1`, `VaR=−1`, lower variant `+1`; `δ_0`: `0=0`; cdf of `0` is `1_{x≥0}`, `q⁺=0` | sound; ADEH Defs 3.2, 3.3 p. 13, Acerbi–Tasche Defs 2.1, 2.2 p. 3 read | none |
| 3.2 `exists_valueAtRisk_add_gt` | `t=1/1000, 1/4, 1/2, 999/1000` | `VaR(X)=VaR(Y)=0`, `VaR(X+Y)=1` at each; `F(−2)=t²<t<2t−t²` | sound | none |
| 4.1 `isLeast_averageValueAtRisk` | `X=±1`, `t=1/2`; exponential, `t=1`; 2970 laws and levels, exact | `AVaR=1`, `g≡1` on `[−1,1]`, `3/2` at `±3/2`; `g=e^z−1`; minimum, interval and `VaR ≤ AVaR`: 0 failures | sound; Acerbi–Tasche Def 2.5 p. 4, Prop 4.2, Cor 4.3 and remark p. 10; Rockafellar–Uryasev Thm 10 p. 14, Cor 7 p. 12 read | none |
| 4.2 `averageValueAtRisk_coherent` | `c=0`; `X(n)=−4^n`, `P{n}=2^(−n−1)` | `δ_0`: `0=0`; `E[X⁻]=∑2^(n−1)=∞`, junk `0` for `X` and `X+1` | sound; Acerbi–Tasche Prop 3.1 p. 5, Rockafellar–Uryasev Cor 12 p. 18 read | none |
| 4.3 `isGreatest_integral_averageValueAtRisk` | `t=1`; `P{n}∝n⁻²`, `X(n)=n`, `t=1/2`; 990 `(P,t,Q)` on three points | `Q=P`, `AVaR_1=−E X`; junk `0 > AVaR ≤ −1`; `t·Q ≤ P` iff `E_Q[−Y] ≤ AVaR(Y)` for all `Y`: 0 mismatches | sound; Föllmer–Schied (5.5), (5.6) p. 6 read | none |
| 5.1 Value at Risk and Average Value at Risk as risk measures | `Y=−1_ω`, `p ∈ {0,1/4,1/2,3/4,1}`, `t ∈ {1/7,1/2,1}`; `P=(1/4,3/4)`; `t=0,1,2` at `X≡1` | `AVaR=min(p,t)/t` in all 15; `1/2`; `−1` vs `0`, `0` vs `−1`, `0` vs `−1/2` | sound; both statements elaborate on the finite carrier | N01 |
| Scope: StochasticOrders §4.1 | law of `−X`, `p=1−t` | `∫_(1−t,1) Q_(−X) = ∫_(0,t) VaR_s = t·AVaR_t`; right side `t·min_z g(z)` | sound; that roadmap's route states the identity with the minimum over the threshold | none |
| Scope: UtilityRepresentationTheorems 4.1 | `u=−exp(−βx)` | `exp(−βc)=E exp(−βX)`, `c=−entropicRisk` | sound; definition read at that head | none |

- Source locators checked against the text: 37 (Föllmer–Schied 15, Artzner–Delbaen–Eber–Heath 10, Acerbi–Tasche 9, Rockafellar–Uryasev 3); printed page equals file page in all four.
- Library declarations opened at the pins: 29 by `#check` and in their files, among them `MeasureTheory.Measure.quantile`, `upperQuantile`, `upperQuantile_of_one_le`, `le_upperQuantile_iff`, `quantile_le_iff`, `map_quantile_volume_Ioo`, `setIntegral_quantile_eq_integral` (`TauCeti/Probability/Quantile.lean`), `ProbabilityTheory.cdf_zero` (`TauCeti/Probability/Cdf.lean`), `TauCeti.Probability.upperQuantile_map_affine_pos`, the three Kullback–Leibler statements, `TauCeti.fenchelConjugate_flip_fenchelConjugate_eq`, `ConvexOn.exists_affine_le_of_lt`, `Convexity.StdSimplex.compactSpace`, `UpperSemicontinuousOn.exists_isMaxOn`; each matches the README's description of its hypotheses.
- Cross-roadmap citations resolved: 9 (StandardDistributions §7.2, §7.13; MeansMajorizationAndDiscreteInequalities Layer 6; StochasticOrders §4.1; ConvexAnalysisAndDuality §2.1, §3.2; NoncommutativeIntegration §1.4; DiscreteTimeFinance 3.2 on main; UtilityRepresentationTheorems 4.1 at its open head). InventoryTheory (open) consumes 4.1 by the name `isLeast_averageValueAtRisk`, which this head keeps.
- Duplication: no risk measure, acceptance set, Value at Risk or expected shortfall in the pinned Mathlib or Tau Ceti; no other roadmap, on main or open, states one (PortfolioTheory, UtilityRepresentationTheorems and DiscreteTimeFinance name them as outside their scope).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`. No roadmap is a supplier; nothing outside the folder is changed.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else; it is unchanged since the previous head. Elaborated types of the 21 declarations compared with the README: no binder lost, same generality. One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`) closes none of the 12 theorems.
- Headline theorems (dual representation of convex and coherent risk measures with the converse, the entropic penalty, the monetary properties and non-subadditivity of Value at Risk, the Rockafellar–Uryasev formula, coherence and the dual of Average Value at Risk, the acceptance-set correspondence): all stated; no padding. Pull request text agrees with the head (new roadmap, 12 theorems, 9 definitions, Layer 5 and the StochasticOrders boundary described). Automatic checks: all passed.
- Downstream use: the Rockafellar–Uryasev minimizers as InventoryTheory uses them, 5 clauses: probability law on `ℝ` → Mathlib; integrable negative part → hypothesis of 4.1; `0 < t < 1` → 4.1; minimum attained → 4.1; minimizers `[−q⁺(t), −q⁻(t)]` → 4.1 with Tau Ceti's quantiles. Downstream use: Average Value at Risk is a coherent risk measure on a finite set with zero-penalty set `{t·Q ≤ P}`, 4 clauses: finite `Ω`, discrete σ-algebra → Mathlib; coherent → 1.1; `0 < t ≤ 1` → 5.1 from 4.2, 4.3 and 2.2; zero-penalty set → 2.1 and 5.1 (written as a probe statement against the Lean definitions; it elaborates with no further hypothesis).

Overlap check: read InventoryTheory, PortfolioTheory, CopulasAndDependenceBounds, GenerativeAdversarialObjectives, LargeDeviations, PACBayesBounds, OnlineConvexOptimization, DiscreteTimeFinance; nothing shared (InventoryTheory cites 4.1 of this roadmap as owner of the minimizers; the quantiles, the Donsker–Varadhan formula and the Fenchel–Moreau theorem the others use are Tau Ceti declarations, cited here and owned by none as a new target).

Source independence: 12 passages compared with 4 sources, none shared beyond four consecutive words; largest share Föllmer–Schied, 15 of 37 locators; contents compared with Föllmer–Schied (§2 axioms, §3 acceptance sets, §4 dual representation, §5 examples, §6 law invariance, §7 conditional): independent (Layer 1 joins §§2–3, Layers 3–5 have no counterpart section, §§6–7 absent; the order of Layers 1, 2 is forced by the *Needs* of 2.1 on 1.1).

Research link: the headline targets are the representation theorem of Artzner, Delbaen, Eber and Heath (1999), its convex extension surveyed by Föllmer and Schied (2008), and the expected-shortfall results of Acerbi and Tasche (2002) and Rockafellar and Uryasev (2002); rests on the README's References and the four texts read.

## Not verifiable

- The prior formalization named under References (formal-mathfin, release v1.11.0): its files were not opened, so the README's description of its statements was not checked.

## Source issues

- **Misprint** in Föllmer–Schied (survey of October 8, 2008) at (5.5), p. 6: the source says Average Value at Risk is the infimum of `E_Q[X]` over the measures with density at most `1/λ`; it should be the supremum of `E_Q[−X]` over that set; affects nothing.
- **Misprint** in Artzner–Delbaen–Eber–Heath (preprint of July 22, 1998) at §3.3, p. 13: the source says the acceptable net worths of Value at Risk are taken in the sense of Definition 2.4 (coherence); it should be Definition 2.3 (the acceptance set of a risk measure); affects nothing.

## For the human reviewers

- **Licence.** README References names a prior Lean formalization, formal-mathfin (Apache 2.0), with the same theorems in the loss convention. Its files were not compared with `Suggested.lean`; both use the name `valueAtRisk`.
- **Scope.** Subject is axiomatic risk measures in mathematical finance (`metadata.toml`: math.PR). Sources are an encyclopedia survey and three preprints of refereed papers (Mathematical Finance 1999; Journal of Banking & Finance 2002, twice), read in author-page or arXiv versions.
