# Review of AllenCahnPhaseTransitions (pull request #7207 at d33daa9)
**Verdict:** needs changes

**Summary.** The theorems are correctly stated. I checked every statement of `Suggested.lean` and every Check and route step I could compute, and found no false theorem. Three findings block acceptance. First, the Conventions claim that the constants depend on `W` only through `W''` near the wells; that is false for the radius in the density estimate and for the constants derived from it. Second, three headline theorems that can be stated at the pins are missing from `Suggested.lean`, and its docstring does not say why: the Modica–Mortola Γ-convergence, the monotonicity of the energy ratio, and the exponential decay of the heteroclinic solution. Third, two supplier contracts credit GeometricMeasureTheory sections with statements those sections do not make. There are also three small corrections, two format notes and two questions for the author. Most cited sources had no legal copy, so their locators are listed as not verifiable; nothing is left for the human reviewers to decide.

## R01 (P2) — Statable headline theorems are missing from `Suggested.lean`, and the docstring names none of them as unstatable

**Why it matters.** An implementer tested against the file is never asked for the Modica–Mortola theorem, a headline of the Summary.

**What is missing.** The module docstring says only that "the Γ-convergence statements of README Layer 3 are not restated". It gives no missing carrier, and none is missing. All three of the following, written out, elaborate against the pins with only `sorry` warnings:

- **Modica–Mortola (§3.3).** Define `F_ε` on `Lp ℝ 1 (volume.restrict Ω)` as the infimum, over `v : TauCeti.W1p volume Ω 2` whose value equals `u` a.e., of the lower integral of `ε‖∇v‖²/2 + W(u)/ε`. This is `⊤` when no such `v` exists. Define `F₀` as `c_W · TauCeti.perimeter volume Ω {u = 1}` when `u ∈ {±1}` a.e., and `⊤` otherwise. The theorem is then `TauCeti.TendstoGamma (fun k => F_{ε k}) F₀`. The Lipschitz hypothesis is available as `Set.IsLipschitzDomainAtWith` at every frontier point.
- **Monotonicity of the energy ratio (§2.4, second clause of the "Modica's inequality" headline).** It is `MonotoneOn (fun r => r ^ ((1:ℤ) - finrank ℝ E) * ∫ x in ball x₀ r, energyDensity W u x) (Ioi 0)`, under the hypotheses of `norm_gradient_sq_le_two_mul`.
- **Exponential convergence of `w₀` (§1.2, first headline).** It is `∃ C, ∀ t ≥ 0, 1 - w t ≤ C * exp (-μ * t)` for `0 < μ < √(W''(1))`.

**Not statable at the pins.** The convergence of local minimizers (§3.4) and the uniform convergence of level sets (§4.2) need locally perimeter-minimizing sets. Those are declared only in MinimalConesAndBernsteinProblem's `Suggested.lean`, which cannot be imported.

**Repair.** State the three theorems, with the two small definitions the first one needs. Add one docstring sentence naming §3.4 and §4.2 and the carrier they lack. The README already gives two of these statements Lean names, `tendstoGamma_energy` and `le_liminf_energy`, so declaring them would also settle N01 for those names.

## R02 (P2) — The Conventions' account of what the constants depend on is false

**The sentence.** The bullet "Constants" (line 66) says that a constant depending on `W` depends on it only through "a bound for `W''`, the values `W''(±1)` and a modulus of continuity of `W''`".

**Why it is false.** The radius `R₀` of the density estimate (§4.1), the constant `c(n, W, δ)` in the consequences of §4.1, and the `L` of §4.2 also depend on lower bounds of `W` away from the wells. Step 2 of §4.1's own route uses `W ≥ c(λ, β)` on `[λ, β]`.

**Witness.** Take `W_ε(t) = (1 − t²)²(t² + ε)` for `ε ∈ (0, 1]`.

- Each `W_ε` is a double-well potential.
- On `[−1, 1]`, `|W_ε''| ≤ 72` and `W_ε''(±1) = 8 + 8ε`. `W_ε'''` is bounded uniformly, so the three quantities in the Conventions are uniform in `ε`.
- `W_ε(0) = ε`.
- Let `u_ε` minimize `J` on `B_R` with boundary value `0`. Choose the sign so that `u_ε(0) ≥ 0`, using that `W_ε` is even. Then `u_ε` is a local minimizer with `|u_ε| ≤ 1` and `J(u_ε; B_R) ≤ ε|B_R|`.
- By the Poincaré inequality, `‖u_ε‖_{L²(B_R)} → 0`, so `volume({u_ε > 1/2} ∩ B_R) → 0` for each fixed `R`.
- So no `R₀` for `(α, β) = (0, 1/2)` can be uniform in `ε`. The same family, at `R = R₀`, refutes a uniform `c(n, W, δ)`.

**Repair.** Add "and a positive lower bound for `W` on each compact subinterval of `(−1, 1)`" to the list. Or drop the list and say that the constants depend on `n` and `W`.

## R03 (P2) — Two supplier contracts credit GeometricMeasureTheory sections with statements they do not make

**Why it matters.** The compactness step of §3.2 and the lower-semicontinuity step of §3.1 are supported by no cited section.

**The two contracts.**

- **Compactness in §3.2.** §3.2 needs compactness in `L¹_loc` on an arbitrary open set of finite measure. It cites GeometricMeasureTheory §4.2, which states compactness only on bounded Lipschitz domains (its heading and first sentence).
- **Lower semicontinuity.** The supplier contract "§3.1 and §3.2: …, lower semicontinuity, …" credits GeometricMeasureTheory §§3.1–3.2 with lower semicontinuity of the variation. Neither section states it. The route of §3.1 relies on it.

**Where the statements are.** Both are pinned in Tau Ceti:

- `TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le`, sequential compactness in `L¹_loc` on any open set, in `TauCeti/Analysis/BoundedVariation/Compactness.lean`;
- `TauCeti.totalVariationOn_le_liminf`, in `TauCeti/Analysis/BoundedVariation/TotalVariation.lean`.

**Repair.** Cite these two declarations on the *Needs:* lines of §3.1 and §3.2 and under "From Tau Ceti". Keep GeometricMeasureTheory §4.2 for §3.3, where `Ω` is a bounded Lipschitz domain.

## C01 — `isDoubleWell_modelPotential` is a sanity check, not a headline theorem

It checks that `IsDoubleWell` is not vacuous. One tactic does not close it: `simp` makes no progress, while `fun_prop` and `positivity` close two of its five fields. Still, it asks for a computation rather than a theorem. Would you mark it in its docstring as a sanity check of the definition, or move it to the README as the Check it already is in §1.1?

## C02 — Several attributions give no theorem or page

The following have no theorem or page number:

- Modica 1985 (§2.3) and Modica 1989 (§2.4);
- Modica–Mortola 1977 and Modica 1987 (§§3.1–3.3), Sternberg 1988 (§3.3) and Modica 1979 (§3.4);
- Caffarelli–Córdoba 1995 (§4.1);
- Berestycki–Caffarelli–Nirenberg 1997 (§§5.1, 5.3);
- Ghoussoub–Gui 1998 (§5.3).

For Berestycki–Caffarelli–Nirenberg I read the text. The Liouville-type result used in §5.1 is Theorem 1.8 (p. 75). The input for stable solutions in §5.3 is Theorem 1.7 (p. 74), and the monotone planar case is Theorem 1.9 (p. 75), which that paper credits to Ghoussoub–Gui.

## C03 — The Lean statement of §5.3 is weaker than the README's

§5.3 concludes one-dimensionality "in the sense of §5.2", which includes that `g` is constant or `g' > 0`. `isOneDimensional_of_stable_of_finrank_eq_two` concludes only `IsOneDimensional u`. That extra property does not follow from `IsOneDimensional`: for `W₀`, `u(x) = g(x₁)` with `g` a periodic solution is one-dimensional while `g'` changes sign. A user who needs monotonicity of the profile cannot get it from the Lean statement. Would you add the disjunction to the conclusion, or say in the docstring that the weaker form is stated?

## N01 — Four names in code font are declared nowhere

`le_liminf_energy` (§3.1), `tendstoGamma_energy` (§3.3), `exists_tendsto_isLocalPerimeterMinimizer` (§3.4) and `eq_const_of_weighted_liouville` (§5.1) appear in no `Suggested.lean`. A reader cannot tell a proposal from a declaration. Declare them (see R01) or write them as proposed names.

## N02 — `ω_k` is undefined

`ω_n` and `ω_{n−1}` are used in the Checks of §§2.4, 3.4, 4.1 and 5.2 but are not defined in the Conventions (volume of the unit ball).

## Questions for the author

- **§4.1, route step 1 (line 415).** The route uses `a(r) ≤ J(u; K)`, where `a(r) = ∫_{B_r} W(u)` and `K` is the closure of `{u > v}`. On `B_r ∖ K` we have `u ≤ v`, but `W(u)` need not vanish there. Is `a(r)` meant as `∫_{K ∩ B_r} W(u)`, or is there an argument for the whole ball? I could not compare with the Savin survey's proof of Theorem 4.4, because there is no legal copy.
- **§4.1, uniform constant.** Does the Savin survey's Theorem 4.4 state that `c` does not depend on `α` and `β`, or is that the README's own strengthening by step 2? The statement as written is true by step 2; the question is only where the citation should point.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, constants | `W_ε=(1−t²)²(t²+ε)` | `|W_ε''|≤72`, `W_ε''(±1)=8+8ε`, `W_ε(0)=ε`; Dirichlet minimizer with data `0` has `J≤ε|B_R|→0` | false for `R₀` | R02 |
| 1.1 `IsDoubleWell`, Checks | `W₀`, `(1−t²)²`, `(1−t²)⁴`, `1+cos πt` | `W₀''(1)=2`; `c_{W₀}=2√2/3`; `c=4√2/3`; `W''(±1)=0`; zeros at odd integers | consistent | none |
| 1.1 Glaeser | `W≥0` C², bounded `I`, `|h|≤1` | `W+W'h+Mh²/2≥0` gives `W'²≤2MW` or `|W'|≤2W`, bounded on `I` | true | none |
| 1.2 `existsUnique_heteroclinic` | `W₀`; general double well | `√(2W)` locally Lipschitz; `tanh(t/√2)'=(1−tanh²)/√2=√(2W₀(tanh))` | true | none |
| 1.2 `exists_eq_heteroclinic_comp_sub` | first integral `c` | `c>0`: `|g'|→√(2c)`, `g` unbounded; `c=0`; zero of `g'` forces `g≡±1` | true | none |
| 1.2 `exists_eq_tanh_of_deriv_pos` | limit pairs in `{−1,0,1}` | `W₀(0)=1/4≠0`: only `(−1,1)`; `g''=−sech²tanh=g³−g` | true | none |
| 1.2 Check, wells at `±1/2` | `W−h` on `[−1/2,1/2]` | increasing solution, `|g|≤1/2`, limits `±1/2`, not a translate of `w₀` | true | none |
| 1.3 linearized operator | `ξ=w₀'ψ`; Pöschl–Teller `ℓ=2` | `Q=∫w₀'²ψ'²`; `−4/2+2=0`, `−1/2+2=3/2`, continuum from `2` | true | none |
| 2.1 strong maximum principle, Checks | `v=1−u`; `W=0`; `W₀` | `Δv=(W'(1)−W'(u))=cv`, `c` bounded; constants solve `W=0`; `t³−t>0` on `(1,∞)` | true | none |
| 2.3 `norm_gradient_sq_le_two_mul` | `n=0,1`; `W=−t²/2`, `sin x₁` | `n=1`: `g'²/2−W=c≤0`; `cos²x₁>−sin²x₁`, so `W≥0` is needed | true | none |
| 2.3 P-function | `P=|∇u|²−2W` | `ΔP=2|D²u|²−2W'²`; Cauchy–Schwarz gives `≥|∇P|²/2+2W'⟨∇u,∇P⟩` | sign correct | none |
| 2.4 Pohozaev, monotonicity | multiplier `x·∇u`; `n=1`, `w₀` | `d/dr=r^{−n}(r∫(∂_νu)²+∫(W−|∇u|²/2))`; `n=1`: `w₀'(r)²+w₀'(−r)²` | true; absent in Lean | R01 |
| 2.4 upper bound | competitor `min(u,h)` | `J(u;B_R)≤(2+sup W)|B_{R+1}∖B_R|≤CR^{n−1}` | true | none |
| 3.1 lower bound | `w₀(t/ε)`, `n=1`; `u_k≡0` | `J=c_W` for all `k`, `P=1`, equality; `W(0)|Ω|/ε→∞` | true; LSC citation | R03 |
| 3.2 compactness | `(−1)^k`; `sin kt` | energy `0`; energy `≥ε⁻¹∫₀^{2π}W(sin t)→∞` | true; citation wrong | R03 |
| 3.3 Modica–Mortola | `Ω=(−1,1)`, `F=(0,1)`; `F=Ω`; mass `m` | limit `c_W·1`; `F₀=0`; `|F|=(|Ω|+m)/2` | true; statable, absent | R01 |
| 3.4 energy bound | rescaling of 2.4 | `J_ε(u_ε;B_r)=ε^{n−1}J(u;B_{r/ε})≤Cr^{n−1}` for `ε≤r` | true | none |
| 4.1 `le_volume_superlevel_inter_ball` | `n=0`; `w₀(x₁)`; `c` uniform | `n=0`: `W(u x)=0`, so `u x=1` and volume `1`; half-space volume `ω_nRⁿ/2−O(R^{n−1})` | Lean true; route queried | Q1 |
| 4.2 flat zero set | both far sides of the same sign | blow-down `=E` a.e., contradicting the nontrivial blow-down | true | none |
| 5.1 Liouville, Checks | `x₁` in ℝ²; `1−(1+r²)^{−1/2}` in ℝ³ | `∫x₁²=πR⁴/4`; `Δσ=3(1+r²)^{−5/2}`; `∫σ²~R³` | true | C02 |
| 5.2 | `σ_i=∂_iu/φ` | `div(φ²∇σ_i)=φW''∂_iu−∂_iuW''φ=0` | true | none |
| 5.3 Lean vs README | periodic 1D solution of `W₀` | `IsOneDimensional` holds; `g'` changes sign | Lean weaker | C03 |
| 5.4 `le_energy_of_monotone` | calibration divergence | `∇ₓt=−∇u/∂_eu`, `∂_st=1/∂_eu`, so `div φ=Δu−W'(u)=0` | true | none |
| 5.4 `isLocalMinimizer_of_monotone_of_tendsto` | truncation `χ_δ` | `W(trunc s)≤W(s)` needs `W≥0`, `W(±1)=0`; `χ_δ∘(u+v)=u` near `∂B` | true | none |
| 5.5 step 3 | case `M̃<m̃` | `m<M̃` gives `W(M̃)>W(m̃)≥W(M̃)`; so `M̃=m`, `m̃=M`, `c_u=W(m)` | true | none |
| 5.5 `…_finrank_eq_three` | `e⊥x₁` for `w₀(x₁)` | `∂_eu=0`, hypothesis fails | true | none |
| 5.6 `eq_tanh_of_monotone_of_le_three` | `n=0`; `n=1` | `n=0`: `fderiv u x 0=0`, vacuous; `n=1`: `|u|≤1` by 2.1, then 1.2 | true | none |
| `isDoubleWell_modelPotential` | one-tactic probe | `simp` no progress; `fun_prop`, `positivity` close 2 of 5 fields | sanity check | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | PDE §3.2 | yes | yes | for `v≥0`, reduce to coefficient `c⁺` |
| 2.1 | PDE §5.1 | yes | yes | interior `H²` |
| 2.1 | PDE §5.6 | yes | yes | Schauder |
| 2.1 | PDE §5.7 | yes | yes | `W^{2,p}` |
| 2.2 | PDE §4.4 | yes | yes | first eigenvalue as least Rayleigh quotient; positivity via `|φ|` and §5.4 |
| 2.2 | PDE §5.4 | yes | yes | Harnack for weak solutions |
| 2.2 | VariationalMethods §1.4 | yes | yes | direct method |
| 2.3 | PDE §3.2 | yes | yes | pinned strong maximum principle with drift |
| 2.4 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem; balls are `C¹` domains |
| 3.1 | GeometricMeasureTheory §3.1 | yes | partly | no lower semicontinuity (R03) |
| 3.1 | GeometricMeasureTheory §3.2 | yes | yes | Lipschitz composition, truncation |
| 3.2 | GeometricMeasureTheory §3.2 | yes | yes | |
| 3.2 | GeometricMeasureTheory §4.2 | yes | no | bounded Lipschitz domains only (R03) |
| 3.3 | GeometricMeasureTheory §§2.4, 4.1, 4.2, 6.2 | yes | yes | coarea, strict approximation, compactness, Lipschitz domains |
| 3.4 | MinimalConesAndBernsteinProblem §1.1 | yes, same pull request | yes | `IsLocalPerimeterMinimizer` |
| 4.1 | GeometricMeasureTheory §3.2 | yes | yes | |
| 4.2 | MinimalConesAndBernsteinProblem §1.2 | yes | yes | `F₁`, `F₀`, `n≥2` |
| 4.2 | MinimalConesAndBernsteinProblem §1.3 | yes | yes | Kuratowski convergence of boundaries |

- **Source locators checked against the text:** Berestycki–Caffarelli–Nirenberg 1997, Theorems 1.7, 1.8 and 1.9 (BerestyckiCaffarelliNirenberg1997 lines 203, 225, 232; printed pp. 74–75). All other sampled locators are under Not verifiable.
- **Library declarations opened at the pin:**
  - Tau Ceti: `TauCeti.W1p` (Sobolev/W1p/Basic.lean), `TauCeti.perimeter`, `TauCeti.perimeter_le_liminf` (BoundedVariation/Perimeter.lean), `TauCeti.totalVariationOn`, `TauCeti.totalVariationOn_le_liminf` (TotalVariation.lean), `TauCeti.TendstoGamma`, `TauCeti.Equicoercive` (Semicontinuity/GammaConvergence.lean), the two isoperimetric inequalities, the `L¹_loc` compactness theorems (Compactness.lean), `Set.IsLipschitzDomainWith`.
  - Mathlib: `InnerProductSpace.instLaplacian` (the sum of `D²f(eᵢ,eᵢ)`), `IsPicardLindelof`, `Mathlib.Analysis.ODE.Gronwall`, `measureSpaceOfInnerProductSpace`.
- **Cross-roadmap citations resolved:** 25. PDE, GeometricMeasureTheory and VariationalMethods on main; MinimalConesAndBernsteinProblem at this head.
- **Dependency check:** `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives only `sorry` warnings.
- **Elaborated types:** the elaborated type of each of the 17 declarations was compared with its README statement. `energyDensity` and `IsOneDimensional` drop `FiniteDimensional`/`BorelSpace`, which neither needs. No change.
- **Statability probes:** the Modica–Mortola, monotonicity and decay statements, written out, elaborate.
- **Automatic checks:** all passed. The only note concerned the bare `import Mathlib`, which is not raised.
- **Downstream use: Modica–Mortola (§3.3), 7 clauses:** bounded Lipschitz `Ω` → `Set.IsLipschitzDomainAtWith`, GeometricMeasureTheory §6.2; `L¹(Ω)` → Mathlib `Lp`; `H¹(Ω)` → `TauCeti.W1p volume Ω 2`; double well and `c_W` → §1.1; perimeter → `TauCeti.perimeter`; Γ-limit → `TauCeti.TendstoGamma`; `ε_k → 0` → Mathlib `𝓝[>] 0`. Absent from Lean (R01).
- **Downstream use: one-dimensional symmetry in ℝ³ (§5.5), 6 clauses:** `finrank = 3`, `W` C², `u` C² bounded, `Δu = W'(u)`, `∂_e u > 0` → Mathlib; conclusion → `IsOneDimensional`. Stated in Lean.
- **Downstream use: density estimate (§4.1, consumed by FlatLevelSetsInPhaseTransitions), 6 clauses:** double well → `IsDoubleWell`; local minimizer on a ball → `IsLocalMinimizer` (`C¹` reading, which agrees with the `H¹_loc` reading for `|u| ≤ 1` by §2.2); `|u| ≤ 1`, `u(x) ≥ α`, volume → Mathlib. Stated in Lean.
- **Ownership:** no other roadmap on main or in the open pull requests owns Allen–Cahn, Modica–Mortola, heteroclinic or De Giorgi-conjecture material (search by object).

Overlap check: read SolitaryWavesAndBlowUp, GeometricCurrents, CoulombAndRieszGases, GaussianIsoperimetryAndClusters, GeometricMeasureTheory; nothing shared. CoulombAndRieszGases uses `TauCeti.TendstoGamma` without owning it; SolitaryWavesAndBlowUp's `sech`-type operators belong to NLS ground states, a different object.

Source independence: 2 passages compared with 1 source (Berestycki–Caffarelli–Nirenberg 1997, Theorems 1.7–1.9 against §§5.1 and 5.3), none shared. Largest share is Alberti–Ambrosio–Cabré 2001, 12 of about 50 source mentions. Its text and contents could not be read. Judged from the README's own locators, Layer 5's order (Liouville, local minimality, energy estimate) is the one forced by the *Needs:* line of §5.5 (§§5.2–5.4), and Layers 1–4 draw on Modica, Savin and Caffarelli–Córdoba.

Research link: Layers 1–5 are the inputs of De Giorgi's conjecture in dimensions 2 and 3 (Ghoussoub–Gui 1998; Ambrosio–Cabré 2000; Alberti–Ambrosio–Cabré 2001) and of Savin's theorem up to dimension 8 (Savin 2009), with the Γ-convergence of Modica–Mortola 1977 and Modica 1987. This rests on the README's references and on Berestycki–Caffarelli–Nirenberg, which I read.

Scope: mainstream mathematics — Ann. of Math. 169 (2009) (Savin; DOI resolves to the Annals site), Acta Appl. Math. 65 (2001) (Alberti–Ambrosio–Cabré; DOI resolves to Springer), J. Amer. Math. Soc. 13 (2000) (Ambrosio–Cabré; AMS DOI), Comm. Pure Appl. Math. 48 (1995) (Caffarelli–Córdoba; Wiley DOI), Ann. SNS Pisa 25 (1997), read on Numdam.

## Not verifiable

- Savin 2009, Ann. of Math. 169: the DOI resolves to the Annals site, which the sources service does not class as open; no arXiv version found.
- Savin survey, Current Developments in Mathematics 2009: the publisher page returned HTTP 403.
- Alberti–Ambrosio–Cabré 2001, Acta Appl. Math.: Springer paywall.
- Ambrosio–Cabré 2000, J. Amer. Math. Soc.: the AMS DOI and PDF returned HTTP 403.
- Caffarelli–Córdoba 1995 and Modica 1985, Comm. Pure Appl. Math.: Wiley returned HTTP 403.
- Modica–Mortola 1977: the open archive hosting it is not classed by the sources service.
- Modica 1979, 1987 and 1989, Sternberg 1988, Ghoussoub–Gui 1998, Dang–Fife–Peletier 1992: publisher copies only; not attempted once the main sources failed.

## Source issues

- none

## For the human reviewers

- none
