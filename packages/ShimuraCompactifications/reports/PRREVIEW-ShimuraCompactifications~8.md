# Review of ShimuraCompactifications (pull request #5133 at d46e653)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 431 changed lines since `46f53a0`. The four new sections (0.22, 0.23, 8.58, 8.59) were checked by computing their degenerate cases, their Checks and the composition laws of the twists. Every Tau Ceti, Mathlib and roadmap declaration they cite was resolved at the pins, and the coefficient relation of 8.59 was read against Dimitrov, pp. 546–547. Nothing false, unsupported or unowned turned up, so the verdict is accepted. There are two small corrections, neither blocking: 0.22 and 0.23 should cite the completions that ScatteringDiagrams already plans, and the other is on untouched text (items the pinned Tau Ceti already proves). There is also one format note. One licence question is left to the human reviewers.

## C01 — The completions in 0.22 and in the regular case of 0.23 are ones ScatteringDiagrams §0.3 already plans, and the text does not cite them

Someone formalising 0.22–0.23 would build a second completion API next to the one ScatteringDiagrams (on `main`) plans.

- ScatteringDiagrams §0.3 makes the completion of an `AlgFiltration` an `R`-algebra (`AlgFiltration.completionSubalgebra`) and identifies the `J`-adic case with Mathlib's `AdicCompletion`.
- The same section states *principalCompletionEquiv*: the completion of `MvPolynomial I (AddMonoidAlgebra R M)` along `MvPolynomial.idealOfVars` is `MvPowerSeries I (AddMonoidAlgebra R M)`.
- Its §4.1 defines `R[[P]]`, for positive-degree data, as the completion of `R[P]` along the ideals spanned by the `z^p` with `δ(p) ≥ k`. These are exactly the ideals `I_S` of 0.22 `limit` for `S = {δ < k}`.

The regular case of 0.23 (line 861, "`MvPowerSeries (Fin r) R[y^{±1}]`") is *principalCompletionEquiv* with `I = Fin r` and `M = ℤ^s`. The integral case of `limit` (lines 737–751) is the comparison of 0.22's ring with ScatteringDiagrams' degree completion. `limit` says the inverse limit as `R`-algebras "is not there", meaning in Tau Ceti; a reader could take that to mean it is planned nowhere.

One option: add a clause in each place naming ScatteringDiagrams §0.3 (and §4.1 for the degree completion), and list it under the supplier contracts. ScatteringDiagrams does not cite this roadmap, so no cycle arises.

## C02 — Untouched text: 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 are proved in the pinned Tau Ceti, but carry no *In Tau Ceti:* line, and `Suggested.lean` still restates 8.5 with `sorry`

This is for a separate pull request, in `README.md` 0.19 and 8.1–8.8 and in `Suggested.lean`. As the text stands, a reader takes these items for open work. Each is realised at the pin, as follows.

| item | Tau Ceti declaration |
|---|---|
| 8.1 | `NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one` |
| 8.2 | `NumberField.not_isTotallyPositive_iff_exists_lt_zero` |
| 8.3 | `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive` |
| 8.5 | `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` (for any `MonoidWithZero` coefficients) |
| 8.7 | `TauCeti.HilbertCusp.sub_one_mul_apply_zero_eq_zero` |
| 8.8 | `TauCeti.HilbertCusp.apply_zero_eq_zero_of_isLeftRegular` |
| 0.19 | `TauCeti.Toric.completedChartCoeffEquiv` with `TauCeti.Toric.completedChartCoeff_mul` |

The proposed name `TauCeti.Toric.completedChart_coeff` in 0.19 exists nowhere; the new 0.23 already cites the real declaration.

With `TauCeti.NumberTheory.ModularForms.Hilbert.Koecher` imported, `exact TauCeti.HilbertCusp.bounded_cusp_support_is_positive hU hd a c ha y hy hbound` closes the 8.5 statement.

The repair:
- add an *In Tau Ceti:* line to each of these items;
- drop the 8.5 restatement from `Suggested.lean`;
- adjust the docstring and the overview sentence that announce it.

## N01 — The layer Dependencies paragraphs of Layers 0 and 8 do not list the library inputs of the new sections

Layer 0's paragraph (lines 901–905) lacks what 0.22–0.23 use: Tau Ceti `TauCeti.NovikovSeries`, `TauCeti.PositiveDegrees` and `TauCeti.Toric.completedChartCoeffEquiv`, and Mathlib `MvPowerSeries`, `HahnSeries` and `AdicCompletion`. Layer 8's paragraph (lines 4372–4376) lacks `TauCeti.HilbertCusp.unitMultiplier` and `TauCeti.CyclotomicPhase.tracePhase`. The needs lines and supplier contracts carry them; a closing sentence in each paragraph would make the two paragraphs complete.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.22 ring `R[[P]]` | `P={0}`; `R=0`; `P=ℤ/2` | `R[[{0}]]=R`; zero ring; `(1+e_1)(1−e_1)=1−e_0=0` | holds; Check correct | none |
| 0.22 (S), (U), (L) | `{0,a}`, `a+a=a`; submonoid of `ℤ×ℤ/2` on `(1,0)`, `(1,1)` | `(1−e_a)e_a=e_a−e_{2a}=0`; `2x=2y=(2,0)`, so `(e_x−e_y)(e_x+e_y)=0` | (U) and the `ℚ`-space hypothesis are needed; Checks correct | none |
| 0.22 `twist` law | general `σ,σ′,α,β,φ,ψ` | value at `αβp`: `φ(βp)σ(ψ(p))σσ′(f(p))`, the stated character | law correct; `map ρ` intertwining also checked | none |
| 0.22 `semiInvariants` | `ℤ`, `ℤ/4`, `𝔽₂`, `φ(n)=(−1)^n` | `ℤ`: even and odd series; `ℤ/4`: `2f(odd)=0`; `𝔽₂`: whole ring | Check correct; equivalence with `twist f = c⁻¹f` verified | none |
| 0.22 `isUnit_iff`, `isLocalRing` | `ℤ[[x_1,x_2]]`; relation "`p=a+b`, `a≠0`" | `1−x_1−x_2` unit, `2+x_1` not; relation transitive by (S), irreflexive by (U), finite predecessors | well founded; correct | none |
| 0.22 base change | `ℤ→ℚ`, `N=ℚ` | `∑xⁿ/n!` has no common denominator | finite presentation needed; Check correct | none |
| 0.22 `adicCompletion`, `isNoetherianRing` | `P` finitely generated with (L) | `J_0^n` = span of sums of `n` nonzero; complement finite and closed; `ℓ ≥ nε` | systems cofinal; `ℕ^k→P` finite fibres | none |
| 0.22 `toNovikovSeries`, `mapDomain` | `I→₀ℕ`, `I` uncountable; `{0}→{0,a}`, `0↦a` | `⋃_k{ℓ≤k}` countable; `e_0↦e_a≠1` | both Checks correct | none |
| 0.23 general cone | cone on `(1,0)`, `(1,2)`, `v=(2,1)` | basis `(0,1),(1,0),(2,−1)`; `2(1,0)=(0,1)+(2,−1)`; `ℓ`-values `1,2,3` | Check correct | none |
| 0.23 degenerate | `σ=0`; ray in rank 2 | `J=0`, completion `R[M]`; `P_σ=ℕ×ℤ`, `0=(0,b)+(0,−b)` | correct | none |
| 0.23 vs 0.19 | `r=1`; quadrant | families agree for `r=1`; `∑x_1^k`: `h=1` admits infinitely many | injective, differ for `r≥2`, `R≠0` | C01 |
| 0.23 change of complement | `θ:M′→F_σ` | `∑c_pe_p=∑e_{−θ(p)}c_p e_{p+θ(p)}`; `χ(0)=1` | twist then `mapDomain`; constant term fixed | none |
| 8.58 trace finiteness | `ℚ(√5)`, `Λ=o`, `Tr≤3` | trace 1: none; 2: `{1}`; 3: `(3±√5)/2` | Check correct | none |
| 8.58 not finitely generated | `ℚ(√5)` | `1` an atom (norm `<1` otherwise); `v=(3+√5)/2`, `N(v)=1` | `vⁿ` distinct atoms; correct for `g>1` | none |
| 8.58 unit action | `x=−1`, `(1+√5)/2`; `Λ=ℤ√2`, `Λ=0` | `(1−√5)/2<0`; `ℤ√2` has `Λ_+=∅` | nonzero fractional ideal needed; correct | none |
| 8.59 coefficient relation | Dimitrov, display after (5), p. 546 | `a_{u²εξ}=ε^{κ/2}u^κ·phase·a_ξ` | matches 8.40 and 8.59 | none |
| 8.59 cocycle | general `g,h` | `h*∘g*` = twist by `(σ_hσ_g, a_ha_g, ξ↦σ_h(φ_gξ)φ_h(a_gξ))`; `τ_{gh}=τ_g+a_gτ_h` | equals the law of 8.56 | none |
| 8.59 degenerate | `ξ=0`; `g∈X^*`; `b′=b` | `a_0=c_ga_0`; `Tr(ξτ_g)∈ℤ`, phase 1; `e=1` | matches 8.7, Prop. 8.5(iii) | none |
| 8.10 (used by 8.59) | Dimitrov Thm 8.3, p. 547 | invariant meromorphic sections lie in `R^{(κ)}_C(R)`, support `X_+∪{0}`, `d_F>1` | supports 8.59 item 1 | none |
| 8.5 (`Suggested.lean`) | one-tactic probe | closed by `exact` with the Tau Ceti theorem | proved at the pin | C02 |
| 8.55 (`Suggested.lean`) | `#check` | proper, flat, lfp, geometrically reduced and connected; every base change, every open | matches README; file unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.23 | AnalyticToricGeometry Layer 0 | yes (Completed, item 6) | yes: dual semigroups, Gordan's lemma `IsToricCone.fg_dualSemigroup` | already a supplier |
| 8.59 | SchemeAndStackFoundations §§2.5–2.6 | yes | yes: qcqs cohomology commutes with filtered colimits | untouched by this pull request |

- Locators checked: Dimitrov Définition 8.4, Proposition 8.5, Théorème 8.3 and the display after equation (5), pp. 546–548. The new sections cite no source.
- The seeded sample lies in untouched, unaffected sections, so it was not re-checked, apart from 8.10 and 8.40, which 8.59 rests on.
- Library declarations opened at the pins: about 45.
  - Tau Ceti: NovikovSeries (Basic, Multiplication, Map, Functoriality, Equiv, BaseChange, ResidueRing, LeadingTerm, Grading, PowerSeries, Topology, TopologicalRing), PositiveDegrees (Basic, FinitelyGenerated, Completion), CompletedChart, DualSemigroup/Finiteness, TotallyPositive, CuspUnits, Hilbert/Phase, Koecher, Units/Dirichlet.
  - Mathlib: DiscreteConvolution, UniqueProds, MonoidAlgebra/NoZeroDivisors, MvPowerSeries/Equiv, MvPolynomial/Ideal, HahnSeries/PowerSeries, InfinitePlace/Embeddings.
- Record: all 9 layers of the merge-base README are present. No item was removed. Three old lines change only by appended sentences. The ids 0.22, 0.23, 8.58 and 8.59 are unused at the merge base and cited nowhere.
- Automatic checks: every check passed at `d46e653`.
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings. `#check` of both declarations matches the README.

Overlap check: read AutomorphicBundles (on main, and at the heads of #3027 and #4628), HodgeTateAndCanonicalSubgroups and PerfectoidShimuraVarieties, and, by object, ScatteringDiagrams, MorseNovikov and ToroidalEmbeddings (#4801).
- Filtered completions of monoid algebras: owned by ScatteringDiagrams §0.3 (C01).
- Novikov series: owned by MorseNovikov and realised in Tau Ceti, which 0.22 cites.
- AutomorphicBundles 12.17 expands on the Pappas–Rapoport model, not Dimitrov's.
- ToroidalEmbeddings uses `k[[P]]` behind a declared gap.
- Otherwise nothing is shared.

Source independence: changed passages only; 6 passages compared with 1 source (8.59 items 1–4 against Dimitrov Déf. 8.4, Prop. 8.5 and p. 546; 8.58 against p. 547; 0.23 against §2, pp. 529–530), none shared beyond the forced coefficient formula; largest share Dimitrov, 54 of about 280 locators (Lan next at 52); contents compared with Dimitrov: not compared, because the change adds, removes and reorders no layer.

Research link: 8.58–8.59 recast Dimitrov's (2004) ring of `q`-expansions `R^{(κ)}_C(R)` (Déf. 8.4, Prop. 8.5) as semi-invariants of a series ring on the totally positive cone. 0.23 describes the completed toric charts on which Dimitrov's and Lan's (2013) expansions live. This rests on the README's summary and Dimitrov, pp. 546–547.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: the description says the section list came from surveying a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing was ported. This folder adds no Lean; its proposed names were not compared with that repository.
