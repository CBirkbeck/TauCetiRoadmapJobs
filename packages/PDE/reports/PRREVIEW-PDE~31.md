# Review of PDE (pull request #6706 at bc395f8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 252 changed lines since `2eed295`. The two new sections, §3.2a (upper semicontinuous subharmonic functions) and §3.4a (the Riesz representation on balls and Hartogs' lemma), were checked against Demailly, Ch. I §4, with every Check recomputed; every renamed Tau Ceti declaration was opened at the pin and `Suggested.lean` elaborated. No finding remains. There are five small corrections and one format note, none blocking. Three of them say the same thing for different sections: the rewritten accounts of §5.4 and §1.3 leave out that the pinned Tau Ceti already proves those sections' headline theorems, and the same holds in untouched text for the §§1.5–1.6 headlines. Of the other two, one step of §3.2a's route uses an input that nothing supplies, and the description does not mention the rewrite of the supplier contracts. Nothing is left for a human to decide.

## C01 — The rewritten §5.4 still plans its two headline theorems, which the pinned Tau Ceti proves under the same inverse-coercive predicate

An implementer reading §5.4 would set out to prove a ball Hölder estimate and a Harnack inequality that the library already has. The changed bullet (lines 2460–2462) now names the inverse-coercive local-boundedness theorems of `Analysis/PDE/Regularity/InverseCoercive.lean`. That same file proves `TauCeti.PDE.exists_holderOnWith_preciseRepresentative_of_isUniformlyEllipticAE` and `TauCeti.PDE.exists_ae_ae_value_le_mul_value_of_isUniformlyEllipticAE`. These are the ball statement of lines 2415–2419 and the pairwise Harnack inequality of lines 2431–2436, with the same binders (`ratio`, `Lam ≤ ratio * lam`, the balls `B(x₀, 2r)` and `B(x₀, 4r)`). The Hölder conclusion is stated for the precise representative, which `TauCeti.W1p.ae_eq_preciseRepresentative` identifies with `u` almost everywhere. `TauCeti.PDE.IsUniformlyEllipticAE` (`Analysis/PDE/Ellipticity/InverseCoercive.lean`) has the same body as the predicate of the Conventions. The pin proves these theorems by exactly the route that the changed paragraph at lines 2437–2441 describes: the pinned Hölder theorem plus the adapter between the two predicates. The same file also proves the weak Harnack inequality and, with the extra conditions `r > 1` and `q > 2` on the data exponents, the estimate with right-hand side `f + div F` (`exists_ae_setAverage_rpow_rpow_inv_le_mul_value_of_isUniformlyEllipticAE`, `exists_holderOnWith_preciseRepresentative_of_memLp_add_divergence_of_isUniformlyEllipticAE`).

The smallest repair keeps the statements and adds an *In Tau Ceti:* line to §5.4 naming these declarations, with the route paragraph cut to a sentence. The restatements in `Suggested.lean` are covered by C05.

## C02 — §1.3's headline agreement is a theorem at the pin, but the changed sentence names only its order-one case and the `Suggested.lean` docstring calls it not statable

The changed sentence at lines 803–806 tells the reader that the comparison is open apart from `H^{1,2} ⊆ W^{1,2}`. At the pin, `MeasureTheory.Lp.memSobolev_natCast_iff_exists_wkp_value_eq` (`Analysis/Sobolev/BesselPotential/Basic.lean`) proves more. For `1 < p < ∞` and every natural `k`, a real `Lᵖ` function lies in Mathlib's `MemSobolev k p` exactly when it is the value of an element of `W^{k,p}(ℝⁿ)`. That is Calderón's agreement of §1.3, as an equality of spaces. `TemperedDistribution.exists_wkp_value_ae_eq_of_mem_realSobolevFunctions` and `TauCeti.Wkp.value_mem_realSobolevFunctions` give the same equality for the real carrier `realSobolevFunctions`, which the new contract bullet (lines 384–388) cites. That bullet contradicts the docstring's reason for leaving §1.3 unstated: lines 42–45 of `Suggested.lean` say the general-`p` statement "needs the real Bessel-potential carrier of §1.3".

Suggested repair:
- In §1.3, keep the statement and add an *In Tau Ceti:* line naming these declarations. Equivalence of norms is not stated at the pin, so it stays as the remaining target.
- In the docstring, move §1.3 to the sentence that lists headline theorems already proved at the pin.
- The Tau Ceti bullet of the scope (line 62, "the `H^{1,2} ⊆ W^{1,2}` half of the Bessel comparison") would then read "the Bessel comparison".

## C03 — One step of §3.2a's route uses Gauss's formula for sphere means, and nothing on the section's *Needs:* line supplies it

Lines 1634–1636 take the radial derivative of the sphere mean of a smooth function to be the integral of its Laplacian over the ball (Demailly's (4.10)). Mathlib has no divergence theorem on balls at the pin, and neither §3.1, `TauCeti.SubharmonicOn`, `SubharmonicOn.le_of_le_sphere` nor `ballPoissonIntegral` states this formula. The inputs the *Needs:* line does list give the step another way. `u ∗ ρ_ε` is continuous and subharmonic, so on `B̄(x, r)` it lies below the Poisson integral of its values on `∂B(x, r)` (`SubharmonicOn.le_of_le_sphere`). At every radius `r′ < r`, the sphere mean of that harmonic majorant is its value at `x`, and that value is the sphere mean of `u ∗ ρ_ε` at radius `r`. Either replace the sentence by this argument, or cite Gauss's formula as an input; it follows from §3.4's Green representation on balls.

## C04 — The description lists only the two new PDE sections, though the change also rewrites PDE's Tau Ceti supplier contract

The description's PDE entry reads "Two sections each in … PDE (upper semicontinuous subharmonic functions; the Riesz representation and Hartogs' lemma)". The change does more. It replaces Tau Ceti names that no longer exist at the pin (`TauCeti.sq_le_integral_Ioi_sq_add_deriv_sq`, `TauCeti.W1p.isCompactOperator_valueL_restrictL`, `MeasureTheory.Lp.exists_w1p_value_eq_of_memSobolev_one`, `…_of_inv_add_eq_inv`, `TauCeti.exists_neg_constant_laplacian_eq_mul_eq_zero_on_frontier_pos`) in the supplier contracts and in §§1.3, 1.6, 5.1 and 5.4. It changes the pinned De Giorgi results from `n ≥ 3` to every `n ≥ 1`, which makes the `n = 1, 2` arguments of §5.4 alternative routes. It also shortens one proof in `Suggested.lean`. Text that would be right: "PDE also updates the Tau Ceti declarations its supplier contracts and §§1.3, 1.6, 5.1 and 5.4 cite to their names at the pin, records that the pinned De Giorgi–Nash–Moser results hold in every dimension `n ≥ 1` (the `n = 1, 2` arguments of §5.4 become alternative routes), and shortens one proof in its `Suggested.lean`."

## C05 — Untouched text: `Suggested.lean` restates with `sorry` five headline theorems that the pinned Tau Ceti proves, and §§1.5–1.6 still plan three of them

At the pin, Tau Ceti has an intrinsic Lipschitz-domain predicate, `TauCeti.IsLipschitzDomain`. At each frontier point there is an affine isometry onto `ℝ × E` that sends the point to the origin, and inside a cylinder the domain is the region above a Lipschitz graph. On `ℝ^{n+1}` this is the chart condition of §1.6 with the vertical coordinate written first. For this predicate, Tau Ceti proves three of the headlines, for every additive Haar measure and every `1 ≤ p ≤ ∞` (`Analysis/Sobolev/LipschitzDomain/RellichKondrachov.lean` and `GlobalExtension.lean`):

- `exists_poincare_wirtinger` (§1.5) is `TauCeti.W1p.exists_eLpNorm_value_sub_setAverage_le_of_isLipschitzDomain`, which also allows the mean over any subset of positive measure;
- `exists_extension` (§1.6) is `TauCeti.W1p.exists_extensionL_of_isLipschitzDomain`;
- `isCompactOperator_valueL_of_isLipschitzDomain` (§1.6) is `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomain`.

`exists_holderOnWith_of_isWeakSolution_ball` and `harnack_of_isWeakSolution_ball` are the two theorems of C01, and the file's `IsUniformlyEllipticAE` repeats `TauCeti.PDE.IsUniformlyEllipticAE`. The clause "the target is the statement up to the boundary" in §1.6 (line 986) is out of date for the same reason.

For a separate pull request:
- Name these declarations on *In Tau Ceti:* lines in §§1.5, 1.6 and 5.4, keeping the statements.
- In `Suggested.lean`, either drop the restatements and list them with the theorems already proved at the pin, or state only what is left: the equivalence of the roadmap's `IsLipschitzDomain` with `TauCeti.IsLipschitzDomain` on `ℝ^{n+1}`.

## N01 — Two line numbers in the new Mathlib contract bullet are off by one at the pin

In the bullet at lines 242–243, `UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean`, not 317, and `EReal` is at line 36 of `Mathlib/Data/EReal/Basic.lean`, not 35. Giving the name and the file alone would stay true.

## Questions for the author

- Does the pinned `Analysis/Fourier/MihlinHormander.lean` prove §2.3's Mihlin–Hörmander theorem, and does `TauCeti.W1p.frontierTrace` with its kernel cover `exists_trace`? Either would make another line of the `Suggested.lean` docstring out of date. These files are in untouched text and were not compared statement by statement.

## Previous findings

- The previous review had no finding.
- Its N01 (two Mathlib line numbers one off) is not repaired: lines 242–243 still read `Defs.lean:317` and `Basic.lean:35`. It is N01 above.
- The earlier correction on the `n ≥ 3` descriptions of the pinned Hölder and oscillation theorems stays repaired at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2a mean of an u.s.c. `u` (infimum over continuous majorants; `∫u⁺ − ∫u⁻`, else `−∞`) | `u = 0` on `{|x| ≥ 1}`, `−∞` inside; small sphere centred on `|x| = 1` | sphere meets `{u = −∞}` in positive measure, `∫u⁻ = ∞`, mean `−∞ < 0 = u`; with `−∞ ↦ 0` mean `0` | third Check true; convention excludes the wrong model | none |
| §3.2a definition (sphere sub-mean value), Demailly 4.12 b) | `log|x|` on the unit disc, centre `0`; `n = 1` | circle mean `log r ≥ −∞ = u(0)`; `n = 1`: `u(x) ≤ (u(x−r)+u(x+r))/2`, midpoint convexity | matches 4.12 b), p. 33 | none |
| §3.2a (a): `L¹_loc`, null `−∞` set, monotone means → `u(x)` | two disjoint balls, `0` and `−∞`; `log|x|` | first: subharmonic, `≢ −∞`, not `L¹_loc`; `∫_D |log|x|| = π/2`; circle means `log r ↑`, `→ −∞` | connectedness needed; matches 4.17, 4.18 a), p. 35 | none |
| §3.2a (b) maximum principle | two balls, `0` and `−1` | supremum `0` attained, not constant | connectedness needed; matches Lemma 4.13, p. 33 | none |
| §3.2a bullet: 4.12 d) ⇒ b), e) ⇒ b); agreement with `TauCeti.SubharmonicOn` | pinned structure | `∃ᶠ r in 𝓝[>] 0, u x ≤ ⨍ ball x r` is a sequence `r_ν → 0`, i.e. 4.12 d) | agreement holds for continuous real `u` | none |
| §3.2a route of (a) | `B(x, r)` with mean `−∞` | `u ≤ C` gives mean `−∞` on every larger ball, so `u(y) = −∞` near `x`; complement of the integrable set is open | sound; Gauss step unprovided | C03 |
| §3.4a (a) Riesz formula, `G ≥ 0` | `log|x|`, `n = 2`; `|x|` on `(−1,1)` | `0 − (2π)⁻¹log(1/|x|)·2π = log|x|`; `1 − 2·(1−|x|)/2 = |x|`; Tau Ceti `ballGreenKernel 1 0 y = (1−|y|)/2` | correct; Demailly 4.22 a) with his `G_r ≤ 0` equal to `−G` | none |
| §3.4a (a) mass bound | `log|x|`, `K = {0}`, radial `ψ` | `μ_u(K) = 2π ≤ ∫ψ dμ_u = ∫u Δψ ≤ ‖Δψ‖_∞‖u‖_{L¹(supp ψ)}` | matches the proof of 4.21, p. 36 | none |
| §3.4a (b) Hartogs | `k·log|x|`; `(1/k)log|x|`; constants `0,−1,0,−2,…`; `v/k` | `sup_{|x|≤ρ} = k log ρ → −∞`; `L¹` norm `→ 0`, `u_k(0) = −∞`; zero subsequence; `v(q_m) = −∞` | both alternatives and strict inequality confirmed | none (source not readable) |
| §3.4a third Check bound | `q ∈ D`, `D ⊆ B(q, 2)` | `2π∫₀² r log(2/r) dr = 8π∫₀¹ s log(1/s) ds = 2π`; `Σ_{m≥1} 2^{−m}·2π = 2π` | true | none |
| §3.4a *Needs:* "`ballGreenKernel` vanishes identically for `n = 2`" | definitions at the pin | kernel and corrector carry `(n(n−2)ω_n)⁻¹ = 0⁻¹ = 0` at `n = 2` | true | none |
| §3.4 as cited by §3.4a (affected) | pinned names in §3.4 | `ballGreenKernel`, `ballPoissonKernel`, `ballPoissonIntegral`, `planarGreenKernelDisk` exist; Green representation is a §3.4 target | supplies §3.4a's route | none |
| Contract: `ContDiff.norm_rpow_le_integral_Ioi` / `…_integral` | `r = 2` | `(r−1)‖g‖ʳ + ‖g'‖ʳ = g² + g'²`; `ContDiff ℝ 1`, compact support, `1 ≤ r`, real normed space | matches pin | none |
| §1.6, §5.1, contract: `TauCeti.W1p.isCompactOperator_value_restrictL` | `p = ∞` | only `[Fact (1 ≤ p)]`; any open `Ω`; `closure V` compact inside `Ω`; Haar `mu` | "`1 ≤ p ≤ ∞`" correct | none |
| §1.3, contract: `exists_w1p_value_ae_eq_of_mem_realSobolevFunctions` | `p = 2`, `s = 1` | binders `1 < p`, `p ≠ ⊤`, `1 ≤ s`; a.e. equality for `volume` | matches; pin proves all of §1.3 as sets | C02 |
| Contract: local-boundedness names | `…_of_forall_eLpNorm_le`, `q ↓ 2` | factor `S^{(1−2/q)⁻¹} R^{−(1−2/q)⁻¹}`; the others `[Nonempty ι]`, `R^{−card ι/2}`, `D(λ, Λ, n, Haar)` | matches "every `n ≥ 1`" | none |
| Contract: sign-condition witness | `c = −1`, `c = −4` | `Δ sin(√(−c)x) = c·sin(√(−c)x)`; zero at `0`, `π/√(−c)`; value `1` at the midpoint | correct | none |
| §5.4 bullet: inverse-coercive local boundedness | `ratio` binder | `D` depends on `ratio`, dimension, Haar; hypothesis `Lam ≤ ratio * lam` | matches "a bound for `Λ/λ`" | none |
| §5.4 headlines against the pin | `Suggested.lean` §5.4 statements | pinned `…_of_isUniformlyEllipticAE`: same binders and balls; predicate bodies identical; precise representative a.e. equal to `u` | pin proves both | C01, C05 |
| §1.3 headline against the pin | `k = 0, 1`, `p = 3` | `Lp.memSobolev_natCast_iff_exists_wkp_value_eq`: `1 < p`, `p ≠ ⊤`, every `k`; sets equal, norms not stated | pinned as sets | C02 |
| §§1.5–1.6 headlines against the pin | bounded Lipschitz `Ω`, `p = ∞` | pinned Poincaré–Wirtinger, extension and Rellich for `TauCeti.IsLipschitzDomain`, every Haar measure, `1 ≤ p ≤ ∞` | pinned | C05 |
| Mathlib bullet, line numbers | the pin | `UpperSemicontinuous` 316, `EReal` 36, `LocallyIntegrableOn` 50 | two off by one | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§3.2a, 3.4a, and the changed text of §§1.3, 1.6, 5.1, 5.4 and the contracts | no other roadmap: this roadmap's §§3.1, 3.2a, 3.4, pinned Tau Ceti and Mathlib only | — | — | the change adds, drops or alters no cross-roadmap citation |

- Downstream use: CapacityAndFinePotentialTheory §1.3, the Riesz measure of a superharmonic `s` (on main), in 3 clauses. `−s` subharmonic and `≢ −∞` on each component → PDE §3.2a and its last item. `Δ(−s)` a positive Radon measure → PDE §3.4a (a). The ball formula `s = P[s] + ∫G dμ_s` → PDE §3.4a (a) with `u = −s` and `μ_u = μ_s`. The signs agree.
- Source locators checked against the text: 8 in `demailly-agbook`, Ch. I §4 (4.12, 4.13, 4.14 on pp. 33–34; 4.17, 4.18, 4.19 on p. 35; 4.21, 4.22 on pp. 36–37), plus its version date (21 June 2012). The other seeded targets (1.7, 2.1, 2.2, 5.5, 5.6, 6.2, 6.3, 6.9, 7.3, 8.2) lie in untouched text and were not re-read. In 1.3, 1.6 and 5.1 the change touched only pinned names, which were checked at the pin.
- Library declarations opened at the pinned Tau Ceti (`f98bd9c`): the renamed names of the contracts (`EndpointEstimates`, `LocalCompactness`, `BesselPotential/Basic`, `LocalBoundedness/Basic`, `SignCondition`) and `InverseCoercive` (regularity and ellipticity). Also `SubharmonicOn`, `SubharmonicOn.le_of_le_sphere`, `ballGreenKernel`, `ballGreenCorrector`, `newtonianKernel`, `ballPoissonKernel`, `ballPoissonIntegral`, `planarGreenKernelDisk`, `W1p.ae_eq_preciseRepresentative`, and the Lipschitz-domain Rellich, extension and Poincaré–Wirtinger theorems. None of the five replaced names exists at the pin. At the pinned Mathlib: `UpperSemicontinuous`, `EReal`, `LocallyIntegrableOn`.
- Cross-roadmap citations resolved: the changed sections cite none. CapacityAndFinePotentialTheory on main (§3.2a (a), its last item, §3.4a (a) and the `2πδ₀` Check) and ComplexComparisonPartII at this head (§3.2a, §3.4a (a), (b)) cite the new sections, and each finds what it uses.
- Record of the README at the merge base: no layer or item removed or retitled; 0 headings removed, 2 added. The rewritten §5.4 bullet keeps its statements, now attributed to the pin.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` exits 0, and `declaration uses sorry` (26) is the only warning. The change alters one tactic inside the body of `w1pVanishingOnSubmodule` and no statement, so the `#check @name` comparison and the one-tactic probe were not rerun; the elaborated signatures show no lost binder.
- Other pull requests on this folder: #3027 carries identical PDE text, and #5417 leaves the README as on main, so no rebase order is needed.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity and RealVariableHarmonicAnalysis, and also NewtonianPotentialAndKelvinTransform and RieszPotentialTheory. One object is shared: upper semicontinuous subharmonic functions with their Riesz measure on balls. Its owner is PDE §§3.2a and 3.4a, which CapacityAndFinePotentialTheory (on main) cites. That roadmap's Riesz decomposition on Greenian sets is its own and is not stated here. No other shared object.

Source independence: changed passages only. 9 passages (the §3.2a statement, route, bullet and Checks; the §3.4a statement, routes (a) and (b), and Checks; the reference entry) were compared with 1 source, `demailly-agbook`; none shares more than five consecutive words, and those words are formula fragments. Largest share of the README's locators: Gilbarg–Trudinger, 29 named citations in the layers. Contents were not compared, because no layer was added, removed or reordered.

Research link: §§3.2a and 3.4a give the potential-theoretic base (Demailly, *Complex Analytic and Differential Geometry*, Ch. I §4; Hörmander 1990, Theorem 4.1.9). The Riesz decomposition of CapacityAndFinePotentialTheory and the plurisubharmonic theory of ComplexComparisonPartII (Lelong numbers, Skoda, multiplier ideals) rest on them. Layers 3–5 are the elliptic theory of Gilbarg–Trudinger. This line rests on the README's overview and references and on `demailly-agbook`.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I*, Theorem 4.1.9 (Hartogs' lemma, §3.4a (b)): Springer, no legal open copy, and no text in the sources cache. The statement was checked mathematically (table above) but not against the text.

Automatic checks set aside as false positives: the citation resolver lists `CalderonZygmundOperator.weakType_one` (README line 1353) as found nowhere, but `Suggested.lean` declares it at line 276 inside `namespace TauCetiRoadmap.PDE`.

## Source issues

- **Misprint** in demailly-agbook at proof of Theorem 4.18, p. 35: the source says the inequality `u ⋆ ρ_ε ≥ u` follows from (4.19); it should cite (4.11) with the sub-mean-value inequality 4.12 b), since Corollary 4.19 is derived from 4.18; affects nothing.
- **Misprint** in demailly-agbook at proof of Theorem 4.12, p. 33: the source says implications b) ⇒ c) and d) ⇒ e) follow from (4.10); it should cite (4.9), ball means as averages of sphere means, since (4.10) concerns `C²` functions; affects nothing.

## For the human reviewers

- none
