# Review of AllenCahnPhaseTransitions (pull request #7207 at 11f636f)
**Verdict:** needs changes

**Summary.** This head repairs all three findings of the previous review, and I found no false statement in the README or in `Suggested.lean`. One finding blocks acceptance: the recovery sequence of the Modica–Mortola theorem (§3.3) rests on two geometric lemmas, the approximation by sets with smooth boundary transversal to `∂Ω` and the behaviour of the signed distance near a smooth hypersurface, that are neither targets nor provided by any section on the *Needs:* line. There are five small corrections and no format notes. One point is left for the human reviewers: the most-cited source could not be read, so wording and arrangement were not compared with it.

## R01 (P2) — The recovery sequence of §3.3 uses two lemmas that no target, cited section or pinned declaration provides

**Why it matters.** The upper bound of the Modica–Mortola theorem is the half that §3.1 and §3.2 do not give. An implementer who follows the *Needs:* line of §3.3 has nothing to build its two geometric steps from.

**How I know.** The route (lines 356–361) has two steps stated only in prose.

- *Approximation.* "approximate `F` by sets `F_j` with smooth boundary meeting the boundary of `Ω` in a set of `Hⁿ⁻¹` measure zero", with `P(F_j; Ω) → P(F; Ω)`. The *Needs:* line gives GeometricMeasureTheory §§2.4, 4.1, 4.2 and 6.2. §4.1 approximates a function on `Ω` by functions smooth on `Ω`. §6.2 is the perimeter and normal of a Lipschitz domain. Neither produces sets that are smooth across `∂Ω`. The sections that do the work are not cited: §5.1 (regular levels of the smooth approximants, with convergence of perimeters) and §6.3 (the extension from `BV(Ω)` to the whole space that puts no variation on `∂Ω`, which is where the Lipschitz boundary enters).
- *Signed distance.* "use the coarea formula with `‖∇d‖ = 1` and the convergence of the areas of the level sets of `d`". For this, `d` must be `C¹` near `∂F_j` with unit gradient, and `Hⁿ⁻¹({d = t} ∩ Ω) → Hⁿ⁻¹(∂F_j ∩ Ω)` as `t → 0`. No cited section states either: GeometricMeasureTheory §2.4 is the coarea formula alone. The first half is on main, in RiemannianManifoldsWithConvexBoundary §4.3 (the tube around a regular level and its signed distance, smooth with unit gradient). I found the second half stated nowhere. Isoperimetry §2.1 keeps the whole-space collar-volume identity for a smooth compact frontier as part of its own target.

**Smallest change.** State both lemmas as targets of §3.3, as bullets beside "recovery sequences":

- the approximation lemma, with its hypotheses (bounded Lipschitz `Ω`, `P(F; Ω) < ∞`);
- for a bounded open set with smooth boundary and `Hⁿ⁻¹(∂F ∩ ∂Ω) = 0`, the convergence `Hⁿ⁻¹({d = t} ∩ Ω) → Hⁿ⁻¹(∂F ∩ Ω)`.

Then add GeometricMeasureTheory §§5.1 and 6.3 and RiemannianManifoldsWithConvexBoundary §4.3 to the *Needs:* line and to the supplier contracts.

## C01 — §1.2 derives from Picard–Lindelöf what the pinned Tau Ceti already proves for the first-order equation

`TauCeti/Analysis/ODE/Heteroclinic.lean` has two theorems for `x' = V x` between consecutive zeros `a < b` of `V`:

- `TauCeti.exists_isIntegralCurve_tendsto_of_pos`: for `V` Lipschitz on `[a, b]` and positive inside, a strictly increasing solution on `ℝ` with values in `(a, b)` and limits `a`, `b`.
- `TauCeti.exists_eq_comp_add_of_isIntegralCurve_of_tendsto`: every solution with those limits is a time translate of it.

With `V = √(2W)` on `[−1, 1]`, which is Lipschitz by §1.1, these give the existence of `w₀`, its limits and monotonicity. Together with the first integral they give the classification. The targets of §1.2 remain (uniqueness among all `C¹` solutions through `0`, the second-order equation, the decay), so nothing is deleted. Would you cite the two declarations on the *Needs:* line of §1.2 and under "From Tau Ceti"? The line names only Mathlib's Picard–Lindelöf theorem and Grönwall's inequality.

## C02 — The chain rule cited in §3.2 does not apply to the truncation at `M > 1`

The route of §3.2 uses `φ_W ∘ max(min(u_k, M), −M)` for `M > 1`, and the *Needs:* line cites `TauCeti.HasWeakFDerivOn.contDiff_comp_of_lipschitzWith`. That theorem asks for an outer function that is `C¹` and globally Lipschitz. The outer function here, `t ↦ φ_W(max(min(t, M), −M))`, has one-sided derivatives `√(2W(M)) > 0` and `0` at `t = M`, so it is not `C¹`. In §3.1, where `M = 1`, both are `0` and the citation is right.

A fix that keeps the route: replace the truncation by a `C¹` function with derivative `θ √(2W)`, where `θ` is a continuous cutoff equal to `1` on `[−M, M]` and vanishing off `[−M − 1, M + 1]`.

## C03 — The *Needs:* line of §4.1 omits the coarea formula, and its relative isoperimetric inequality needs `n ≥ 2`

Step 1 of the route and the consequences both integrate "with the coarea formula", but the line cites only GeometricMeasureTheory §3.2. The formula is GeometricMeasureTheory §2.4, or the pinned `TauCeti.totalVariationOn_eq_lintegral_perimeter`.

The consequences are stated for `n ≥ 1`, while `TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter` assumes `2 ≤ finrank ℝ E`. For `n = 1` they hold by the intermediate value theorem and the one-dimensional energy inequality of §1.2. A clause saying so would close the case.

## C04 — Several attributions still give no theorem or page

The previous review's remark is repaired for Berestycki–Caffarelli–Nirenberg only (Theorems 1.7–1.9 with pages). These still have neither a theorem nor a page:

- Modica 1985 (§2.3) and Modica 1989 (§2.4);
- Modica–Mortola 1977 and Modica 1987 (§§3.1–3.3), Sternberg 1988 (§3.3), Modica 1979 (§3.4);
- Caffarelli–Córdoba 1995 (§4.1);
- Ghoussoub–Gui 1998 (§5.3).

I could read none of them, so I can suggest no numbers.

## C05 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.AP"`. This is a roadmap in analysis, and the repository's README ("Say whether it is core") asks such a roadmap for the line `core = true` after the topic, as `TauCetiRoadmap/PDE/metadata.toml` on main has. Without it the roadmap is passed over by workers that choose among core roadmaps.

## Verified sound

Previous findings, at this head:

- **R01 (statable headlines absent): repaired.** `tendstoGamma_energy` (with `rescaledEnergy`, `interfaceEnergy`, `surfaceTension`), `monotoneOn_zpow_mul_integral_energyDensity` and `exists_one_sub_le_mul_exp_neg` are stated and elaborate. The docstring now reads "Two headline theorems are not statable at the pins … (README 3.4) … (README 4.2)".
- **R02 (constants): repaired.** The Conventions now add "and a positive lower bound for `W` on each compact subinterval of `(−1, 1)`".
- **R03 (two supplier contracts): repaired.** §3.1 cites `TauCeti.totalVariationOn_le_liminf`; §3.2 cites `TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le` and no longer GeometricMeasureTheory §4.2; the contract reads "compactness on bounded Lipschitz domains".
- **C01: repaired** (`isDoubleWell_modelPotential` and `modelPotential` are gone). **C02: partly** (C04 above). **C03: repaired** (the conclusion now carries "constant or `∂_e u > 0`"). **N01, N02: repaired.**
- **Question on §4.1, step 1: answered by the text.** The route now bounds `a(r − T)` using `W(u) ≤ W(v)` off `K`; recomputed below.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 double well, Checks | `W₀`; `(1−t²)²`; `(1−t²)⁴`; `1+cos πt` | `c_{W₀}=(4/3)/√2=2√2/3`; `4√2/3`; `W''(±1)=0`, `1−w~1/t`; zeros at odd integers | consistent | none |
| 1.2 `existsUnique_heteroclinic` | `W₀`; `√(2W)` Lipschitz | `(tanh(t/√2))'=(1−tanh²)/√2=√(2W₀)`; `w''=W'(w)` is `C¹`, so `w∈C³` | true | C01 |
| 1.2 `exists_eq_heteroclinic_comp_sub` | first integral `c` | `c>0`: `g'²→2c`, unbounded; `c<0` impossible; zero of `g'` forces `g≡±1` | true | none |
| 1.2 `exists_eq_tanh_of_deriv_pos` | limits in `{−1,0,1}` | `W₀(0)=1/4≠W₀(±1)=0`: only `(−1,1)` | true | none |
| 1.2 `exists_one_sub_le_mul_exp_neg` | `μ≤0`; `W₀` | `μ≤0`: `1−w≤1≤e^{−μt}`; `1−tanh(t/√2)~2e^{−√2t}`, `√(W₀''(1))=√2` | true | none |
| 1.3 linearized operator | Pöschl–Teller `ℓ=2`, `s=t/√2` | `W₀''(w₀)=2−3sech²`; eigenvalues `−4,−1` give `0`, `3/2`; continuum from `2` | true | none |
| 2.1 bound by one, maximum principle | `W=0`; `W₀`; `v=1−u` | constants `>1` solve `Δu=0`; `t³−t>0` on `(1,∞)`; `Δv=cv`, `c` bounded | true | none |
| 2.2 definitions, Checks | `u≡0`, `W₀`; periodic 1D | `W₀''(0)=−1`; `g'` has infinitely many zeros, so no positive solution (Sturm) | true | none |
| 2.3 `norm_gradient_sq_le_two_mul` | `P=‖∇u‖²−2W`; `W=−t²/2` | `ΔP=2‖D²u‖²−2W'²`; `‖∇u‖²ΔP ≥ ‖∇P‖²/2+2W'⟪∇u,∇P⟫`; `cos²>−sin²` | true | none |
| 2.4 Pohozaev, `monotoneOn_zpow_…` | multiplier `x·∇u`; `n=0,1` | derivative `r^{−n}(r∫(∂_νu)²+∫(W−‖∇u‖²/2))`; `n=0`: `r·W(u 0)`; `n=1`: `w₀'(r)²+w₀'(−r)²` | true | none |
| 2.4 upper bound | `min(u,h)` | `J(u;B_R) ≤ (2+sup W)·vol(B_{R+1}∖B_R)` | true | none |
| 3.1 lower bound | `w₀(t/ε)`; `u_k≡0`; `φ_W∘clamp₁` | `J_ε=c_W`, `P=1`; `W(0)vol(Ω)/ε→∞`; one-sided derivatives at `±1` both `0`, so `C¹` | true | none |
| 3.2 compactness | `(−1)^k`; `sin kt`; clamp at `M>1` | energy `0`; `≥ε⁻¹∫₀^{2π}W(sin t)`; derivative jump `√(2W(M))>0` | true; citation misfit | C02 |
| 3.3 `tendstoGamma_energy` | `n=0`; `Ω=∅`; `F=Ω`; mass `m` | `n=0`: `F_ε=W(u)/ε`, `Γ`-limit `0` at `±1`, `⊤` else; `F₀(1)=0`; `vol F=(vol Ω+m)/2` | true; route inputs unowned | R01 |
| 3.4 energy bound, Check | rescaling; `w₀(x₁)` | `ε^{n−1}C(r/ε)^{n−1}`, needs `(r+ε)/ε≤2r/ε`; `R^{1−n}J(B_R)→ω_{n−1}c_W` | true | none |
| 4.1 `le_volume_superlevel_inter_ball` | `n=0,1`; step 1 | `n=0`: `u=1`, volume `1`; `v≤(λ−1)/2` on `B_{r−T}` for `T≥log(4/(1+λ))`; `J(v;B_{r−T})≤Ce^{−2T}r^{n−1}` | true | C03 |
| 4.2 level sets | `u≡±1`; blow-down at every scale | distance to `∅` is `∞`; both phases have density `≥c` in `B_{R_k r}` | true | none |
| 5.1 Liouville, Checks | `x₁` in `ℝ²`; `1−(1+r²)^{−1/2}` in `ℝ³` | `∫x₁²=πR⁴/4`; `Δσ=3(1+r²)^{−5/2}`; `∫σ²~R³` | true | none |
| 5.2, 5.3 `…_finrank_eq_two` | `σ_i=∂_iu/φ`; saddle solution | `div(φ²∇σ_i)=φW''∂_iu−∂_iuW''φ=0`; `∇u=φc`, so constant or `∂_a u>0` | true | none |
| 5.4 `le_energy_of_monotone` | calibration | `∇ₓt=−∇u/∂_eu`, `∂_st=1/∂_eu`; `div φ=Δu−W'(u)=0`; `⟪a,b⟫−‖a‖²/2≤‖b‖²/2` | true | none |
| 5.4 `isLocalMinimizer_of_monotone_of_tendsto` | `g(x₁)` with limits `±1/2` | energy `≥hω_nRⁿ` exceeds `CR^{n−1}`: not a minimizer, limits `±1` needed | true | none |
| 5.5 `…_finrank_eq_three` | step 3 cases; `e⊥x₁` | `m̃≤M̃`: minimum in `[m̃,M̃]`; else `M̃=m`, `m̃=M`, energy `≤πR²∫`; `∂_eu=0` excluded | true | none |
| 5.6 `eq_tanh_of_monotone_of_le_three` | `n=0`; `n=1`, `e<0` | `n=0`: `fderiv u x 0=0`, vacuous; `n=1`: `a=−1` allowed | true | none |
| one-tactic probe | 13 theorems | `simp`, `rfl`, `infer_instance`: none closes any | no padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | PDE §3.2 | yes | yes | strong maximum principle on a connected open set |
| 2.1 | PDE §5.1 | yes | yes | interior `H²` |
| 2.1 | PDE §5.6 | yes | yes | interior `C^{2,α}` estimate |
| 2.1 | PDE §5.7 | yes | yes | interior `W^{2,p}` |
| 2.2 | PDE §4.4 | yes | yes | first eigenvalue as least Rayleigh quotient; apply after a constant shift |
| 2.2 | PDE §5.4 | yes | yes | Harnack with bounded `b`, `c`; its sign hypothesis is met after adding one variable |
| 2.2 | VariationalMethods §1.4 | yes | yes | direct method, bounded minimizing sequence |
| 2.3 | PDE §3.2 | yes | yes | |
| 2.4 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem on Lipschitz domains |
| 3.1 | GeometricMeasureTheory §3.1 | yes | yes | derivative measure |
| 3.1, 3.2 | GeometricMeasureTheory §3.2 | yes | yes | lattice operations; variation of a Sobolev function |
| 3.3 | GeometricMeasureTheory §2.4 | yes | yes | coarea formula |
| 3.3 | GeometricMeasureTheory §4.1 | yes | partly | functions smooth on `Ω`, not sets smooth across `∂Ω` (R01) |
| 3.3 | GeometricMeasureTheory §4.2 | yes | yes | compactness on bounded Lipschitz domains |
| 3.3 | GeometricMeasureTheory §6.2 | yes | partly | no extension across `∂Ω`; that is §6.3 (R01) |
| 3.4 | MinimalConesAndBernsteinProblem §1.1 | yes, this pull request | yes | `IsLocalPerimeterMinimizer` |
| 4.1 | GeometricMeasureTheory §3.2 | yes | yes | coarea itself is §2.4 (C03) |
| 4.2 | MinimalConesAndBernsteinProblem §1.2 | yes, this pull request | yes | `F₁`, `F₀`, `n ≥ 2` |
| 4.2 | MinimalConesAndBernsteinProblem §1.3 | yes, this pull request | yes | Kuratowski convergence of boundaries, `n ≥ 2` |

- **Source locators checked against the text: 3.** Berestycki–Caffarelli–Nirenberg 1997, Theorems 1.7 (p. 74), 1.8 and 1.9 (p. 75): BerestyckiCaffarelliNirenberg1997 lines 203, 225, 232, printed page numbers at lines 190 and 224. The attributions to Ghoussoub–Gui (dimension 2) and Ambrosio–Cabré (dimension 3) agree with DelPinoKowalczykWei2011 lines 107–109.
- **Library declarations opened at the pin: 13.** In Tau Ceti: `TauCeti.TendstoGamma` (`Topology/Semicontinuity/GammaConvergence.lean`), `TauCeti.perimeter`, `TauCeti.perimeter_le_liminf`, `TauCeti.totalVariationOn`, `TauCeti.totalVariationOn_le_liminf`, the `L¹_loc` compactness theorem (`Analysis/BoundedVariation/Compactness.lean`), `TauCeti.HasWeakFDerivOn.contDiff_comp_of_lipschitzWith`, `Set.IsLipschitzDomain`, the two isoperimetric inequalities, the two theorems of `Analysis/ODE/Heteroclinic.lean`, and `Analysis/BoundedVariation/ParallelVolume.lean`.
- **Cross-roadmap citations resolved: 19 rows above.** PDE, GeometricMeasureTheory and VariationalMethods on main; MinimalConesAndBernsteinProblem at this head. Also read for R01: RiemannianManifoldsWithConvexBoundary §4.3, Isoperimetry §2.1, GeometricMeasureTheory §§5.1 and 6.3.
- **Dependency check:** `depcheck: 49 roadmaps, 170 edges, 0 problem(s)`. **Section check:** `sections: 0 finding(s)`.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else.
- **Elaborated types:** the 21 elaborated types were compared with the README. `energyDensity` and `IsOneDimensional` drop `FiniteDimensional`, `MeasurableSpace` and `BorelSpace`, which neither uses. No change.
- **Automatic checks:** all passed; no change outside the pull request's own folders.
- **Ownership:** no roadmap on main or in an open pull request owns Allen–Cahn, Modica–Mortola, heteroclinic or De Giorgi-conjecture material (searched by object).
- Downstream use: Modica–Mortola (§3.3), 7 clauses: bounded Lipschitz `Ω` → `Set.IsLipschitzDomain`; `L¹(Ω)` → Mathlib `Lp`; `H¹(Ω)` → `TauCeti.W1p volume Ω 2`; `W`, `c_W` → `IsDoubleWell`, `surfaceTension`; perimeter → `TauCeti.perimeter`; `Γ`-limit → `TauCeti.TendstoGamma`; `ε_k > 0`, `ε_k → 0` → Mathlib. Stated in Lean.
- Downstream use: density estimate (§4.1, consumed by FlatLevelSetsInPhaseTransitions), 6 clauses: double well → `IsDoubleWell`; local minimizer on a ball → `IsLocalMinimizer`; `|u| ≤ 1`, `u(x) ≥ α`, volume, `finrank` → Mathlib. Stated in Lean.
- Downstream use: symmetry in `ℝ³` (§5.5), 6 clauses: `finrank = 3`, `W ∈ C²`, `u ∈ C²` bounded, `Δu = W'(u)`, `∂_e u > 0` → Mathlib; conclusion → `IsOneDimensional`. Stated in Lean.

Overlap check: read Isoperimetry, SolitaryWavesAndBlowUp, GaussianIsoperimetryAndClusters, GeometricMeasureTheory, GeometricCurrents, PDE, FirstDirichletEigenvalueAndFaberKrahn; nothing shared. Isoperimetry owns the collar volume of a smooth compact frontier in the whole space (§2.1), which R01 touches without duplicating.

Source independence: 5 passages compared with 2 sources (§§5.1 and 5.3 against Berestycki–Caffarelli–Nirenberg, Theorems 1.7–1.9; the Summary and §1.2 against the introduction of del Pino–Kowalczyk–Wei), none shared; largest share Alberti–Ambrosio–Cabré 2001, 12 of 53 source mentions; its text and contents could not be read. By the README's own locators its §§3, 4 and 5 are spread over §§5.1–5.2, §§2.2 and 5.4, and §§2.4 and 5.5: no one-to-one run.

Research link: Layers 1–5 are the inputs of De Giorgi's conjecture in dimensions 2 and 3 (Ghoussoub–Gui 1998; Ambrosio–Cabré 2000; Alberti–Ambrosio–Cabré 2001) and of Savin's theorem through dimension 8 (Savin 2009). This rests on the README's references and on the introduction of del Pino–Kowalczyk–Wei, which I read.

Scope: mainstream mathematics — Ann. of Math. 169 (2009) (Savin; DOI resolves to the Annals site), Acta Appl. Math. 65 (2001) (Alberti–Ambrosio–Cabré; Springer DOI), J. Amer. Math. Soc. 13 (2000) (Ambrosio–Cabré; AMS DOI), Ann. SNS Pisa (4) 25 (1997), read on Numdam; pull-request author is none of the authors.

## Not verifiable

- Savin 2009 (§§1.1, 2.2, 3.4, 4.1, 4.2, 5.4): the DOI's landing page is on a host the sources service does not class as open; no arXiv version found.
- Savin survey (§§2.4, 3.4, 4.1, 5.3–5.5): the publisher's page returned HTTP 403.
- Ambrosio–Cabré 2000 (§§5.1, 5.3–5.5): the AMS page returned HTTP 403.
- Alberti–Ambrosio–Cabré 2001 (§§2.2, 2.4, 5.1–5.5): paywalled; in particular I could not confirm that its Theorem 5.1 is the lower bound of §2.4.
- Caffarelli–Córdoba 1995 and Modica 1985: Wiley returned HTTP 403.
- Modica–Mortola 1977, Modica 1979, 1987 and 1989, Sternberg 1988, Ghoussoub–Gui 1998, Dang–Fife–Peletier 1992: no legal copy.
- The growth condition (1.13) of Berestycki–Caffarelli–Nirenberg: its displayed formula is missing from the text extraction, so the exponent `2` of §5.1 was checked by computation and not against the source.

## Source issues

- none

## For the human reviewers

- Not tested: the most-cited source, Alberti–Ambrosio–Cabré 2001 (12 of 53 source mentions in `README.md`), is paywalled. Its wording and table of contents were not compared with the roadmap.
