# Review of PDE (pull request #6706 at 750d48d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 252 changed lines since `2eed295`. The two new sections, §3.2a (upper semicontinuous subharmonic functions) and §3.4a (the Riesz representation on balls and Hartogs' lemma), were read against Demailly, Ch. I §4, with every Check recomputed; every Tau Ceti declaration the change names was opened at the pin, and `Suggested.lean` elaborates. No finding remains. There are five small corrections and one format note, none blocking: the folder's text is the one the previous review read, so its remarks stand, two of them sharpened here (the pin proves all of §1.3, norms included, and it already has the monotonicity of sphere means that §3.2a's route derives from Gauss's formula). Nothing is left for a human to decide.

## C01 — The rewritten §5.4 still plans its two headline theorems, which the pinned Tau Ceti proves under the same inverse-coercive predicate

An implementer reading §5.4 would set out to prove a ball Hölder estimate and a Harnack inequality that the library already has. The changed bullet (lines 2460–2462) names the inverse-coercive local-boundedness theorems of `Analysis/PDE/Regularity/InverseCoercive.lean`. The same file proves `TauCeti.PDE.exists_holderOnWith_preciseRepresentative_of_isUniformlyEllipticAE` and `TauCeti.PDE.exists_ae_ae_value_le_mul_value_of_isUniformlyEllipticAE`: the ball statement and the pairwise Harnack inequality of §5.4, with the same binders (`ratio`, `Lam ≤ ratio * lam`, the balls `B(x₀, 2r)` and `B(x₀, 4r)`, the constant `C r^(−α) r^(−n/2) ‖u‖_{L²}`). The Hölder conclusion is for the precise representative, which agrees with `u` almost everywhere. `TauCeti.PDE.IsUniformlyEllipticAE` (`Analysis/PDE/Ellipticity/InverseCoercive.lean`) has the same body as the predicate of the Conventions. The pinned proofs are the route the changed paragraph describes: the operator-bound theorem with `λ = 1`, `Λ = ratio`, through the adapter between the predicates. The file also proves the weak Harnack inequality (`exists_ae_setAverage_rpow_rpow_inv_le_mul_value_of_isUniformlyEllipticAE`).

The smallest repair keeps the statements and adds an *In Tau Ceti:* line to §5.4 naming these declarations, with the route paragraph cut to a sentence. The restatements in `Suggested.lean` are covered by C05.

## C02 — All of §1.3 is proved at the pin, but the changed sentence names only the order-one inclusion and the `Suggested.lean` docstring calls the theorem not statable

The changed sentence at lines 803–806 presents the comparison as open apart from `H^{1,2} ⊆ W^{1,2}`. At the pin, `MeasureTheory.Lp.memSobolev_natCast_iff_exists_wkp_value_eq` (`Analysis/Sobolev/BesselPotential/Basic.lean`) proves, for `1 < p < ∞` and every natural `k`, that a real `Lᵖ` function lies in Mathlib's `MemSobolev k p` exactly when it is the value of an element of `W^{k,p}(ℝⁿ)`: Calderón's agreement as an equality of spaces. `Analysis/Sobolev/BesselPotential/NormEquivalence/Basic.lean` then gives the equivalence of norms: `TauCeti.Wkp.toBesselPotentialSpace` is a continuous linear map `W^{k,p} → H^{k,p}`, and `TauCeti.Wkp.exists_norm_le_mul_norm_toBesselPotentialSpace` is the reverse bound. `NormEquivalence/PolynomialMultiplier.lean` proves that the identification commutes with iterated derivatives and with Fourier multipliers of polynomial symbols, which are §1.3's two bullets. The new contract bullet (lines 384–388) cites the real carrier `realSobolevFunctions`, which contradicts the docstring's reason for leaving §1.3 unstated (lines 42–45 of `Suggested.lean`: the general-`p` statement "needs the real Bessel-potential carrier of §1.3").

Suggested repair: keep the statement of §1.3 and add an *In Tau Ceti:* line naming these declarations; in the docstring, move §1.3 to the sentence listing headline theorems already proved at the pin; the Tau Ceti bullet of the scope (line 62, "the `H^{1,2} ⊆ W^{1,2}` half of the Bessel comparison") would then read "the Bessel comparison with equivalent norms".

## C03 — §3.2a's route takes the monotonicity of sphere means from Gauss's formula, which nothing on its *Needs:* line supplies; the pin has the monotonicity itself

Lines 1634–1636 take the radial derivative of the sphere mean of a smooth function to be the normalised integral of its Laplacian over the ball (Demailly's (4.10)). Neither §3.1 nor any declaration on the *Needs:* line states that formula, and Mathlib has no divergence theorem on balls at the pin. What the step is used for is pinned, though: `TauCeti.integral_toSphere_le_integral_toSphere_of_laplacian_nonneg` (`Analysis/InnerProductSpace/Harmonic/MeanValue/Basic.lean`) says that for `f` of class `C²` on a ball, continuous on its closure, with `Δf ≥ 0`, the sphere integrals increase with the radius, and `TauCeti.mul_setIntegral_ball_le_mul_integral_toSphere_of_laplacian_nonneg` bounds the ball mean by the sphere mean. Add the first (and, if wanted, the second) to the *Needs:* line and let the sentence cite it for `u ∗ ρ_ε`, in place of the derivative formula.

## C04 — The description lists only the two new PDE sections, though the change also rewrites PDE's Tau Ceti supplier contract

The description's PDE entry reads "Two sections each in … PDE (upper semicontinuous subharmonic functions; the Riesz representation and Hartogs' lemma)". The change does more. It replaces five Tau Ceti names that do not exist at the pin (`TauCeti.sq_le_integral_Ioi_sq_add_deriv_sq`, `TauCeti.W1p.isCompactOperator_valueL_restrictL`, `MeasureTheory.Lp.exists_w1p_value_eq_of_memSobolev_one`, `…_of_inv_add_eq_inv`, `TauCeti.exists_neg_constant_laplacian_eq_mul_eq_zero_on_frontier_pos`) in the supplier contracts and in §§1.3, 1.6, 5.1 and 5.4; it changes the pinned De Giorgi results from `n ≥ 3` to every `n ≥ 1`, which makes the `n = 1, 2` arguments of §5.4 alternative routes; and it shortens one proof in `Suggested.lean`. Text that would be right: "PDE also updates the Tau Ceti declarations its supplier contracts and §§1.3, 1.6, 5.1 and 5.4 cite to their names at the pin, records that the pinned De Giorgi–Nash–Moser results hold in every dimension `n ≥ 1` (the `n = 1, 2` arguments of §5.4 become alternative routes), and shortens one proof in its `Suggested.lean`."

## C05 — Untouched text (`Suggested.lean`, and §§1.5–1.6 of the README): five headline theorems are restated with `sorry` although the pinned Tau Ceti proves them

At the pin Tau Ceti has an intrinsic Lipschitz-domain predicate, `Set.IsLipschitzDomain`, and proves for it, for every additive Haar measure and every `1 ≤ p ≤ ∞` (`Analysis/Sobolev/LipschitzDomain/RellichKondrachov.lean` and `GlobalExtension.lean`):

- `exists_poincare_wirtinger` (§1.5) as `TauCeti.W1p.exists_eLpNorm_value_sub_setAverage_le_of_isLipschitzDomain`, which also allows the mean over any subset of positive measure and needs no `p ≠ ∞`;
- `exists_extension` (§1.6) as `TauCeti.W1p.exists_extensionL_of_isLipschitzDomain`;
- `isCompactOperator_valueL_of_isLipschitzDomain` (§1.6) as `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomain`.

`exists_holderOnWith_of_isWeakSolution_ball` and `harnack_of_isWeakSolution_ball` are the two theorems of C01, and the file's `IsUniformlyEllipticAE` repeats `TauCeti.PDE.IsUniformlyEllipticAE` word for word. The clause "the target is the statement up to the boundary" in §1.6 (line 986) is out of date for the same reason.

For a separate pull request: name these declarations on *In Tau Ceti:* lines in §§1.5, 1.6 and 5.4, keeping the statements; in `Suggested.lean`, either drop the restatements and list them with the theorems already proved at the pin, or state only what is left, the agreement of the roadmap's chart predicate with the library's on `ℝ^{n+1}`.

## N01 — Two line numbers in the new Mathlib contract bullet are off by one at the pin

In the bullet at lines 242–243, `UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean`, not 317, and `EReal` at line 36 of `Mathlib/Data/EReal/Basic.lean`, not 35. The name and the file alone would stay true.

## Questions for the author

- Does the pinned `Analysis/Fourier/MihlinHormander.lean` prove §2.3's Mihlin–Hörmander theorem, and does `TauCeti.W1p.frontierTrace` with its kernel cover `exists_trace`? Either would make another line of the `Suggested.lean` docstring out of date. These lie in untouched text and were not compared statement by statement.

## Previous findings

- The previous review (at `bc395f8`) had no finding. The folder's two files are unchanged since that head, so its five small corrections and its format note are not repaired; they are C01–C05 and N01 above, with C02 and C03 corrected against the pin (the previous text of C02 said the equivalence of norms was not at the pin; it is, and the previous C03 did not notice the pinned monotonicity theorem).
- The description's PDE entry is unchanged as well (C04).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2a mean of an u.s.c. `u` (`∫u⁺ − ∫u⁻`, else `−∞`) | `0` on `{|x| ≥ 1}`, `−∞` inside; small sphere centred on `|x| = 1` | sphere meets `{u = −∞}` in positive measure: mean `−∞ < 0 = u`; with `−∞ ↦ 0` mean `0` | third Check true; convention excludes the wrong model | none |
| §3.2a definition (sphere sub-mean), Demailly 4.12 b) | `log|x|`, centre `0`; `n = 1` | circle mean `log r ≥ −∞`; `n = 1`: `u(x) ≤ (u(x−r)+u(x+r))/2` | matches 4.12 b), p. 33 | none |
| §3.2a (a) | two disjoint balls, `0` and `−∞`; `log|x|` | first: subharmonic, `≢ −∞`, not `L¹_loc`; `∫_D |log|x|| = π/2`; means `log r ↑`, limit `−∞ = u(0)` | connectedness needed; matches 4.17, 4.18 a) | none |
| §3.2a (b) maximum principle | two balls, `0` and `−1` | supremum `0` attained, not constant | connectedness needed; Lemma 4.13 is per component | none |
| §3.2a bullet: agreement with `TauCeti.SubharmonicOn` | structure at the pin | field `∃ᶠ r in 𝓝[>] 0, u x ≤ ⨍ ball x r` gives a sequence `r_ν → 0`: 4.12 d) | holds for continuous real `u` | none |
| §3.2a route, monotone sphere means | pin | `integral_toSphere_le_integral_toSphere_of_laplacian_nonneg`: `C²`, `Δf ≥ 0`, `0 ≤ s ≤ R` | pinned; Gauss formula itself unprovided | C03 |
| §3.4a (a) Riesz formula, `G ≥ 0` | `log|x|`, `n = 2`; `|x|` on `(−1,1)` | `0 − (2π)⁻¹log(1/|x|)·2π = log|x|`; `1 − 2(1−|x|)/2 = |x|`; pin: `ballGreenKernel 1 0 y = −|y|/2 + 1/2` | correct; Demailly 4.22 a) with `G_r ≤ 0` | none |
| §3.4a (a) mass bound | `ψ = 1` on `K`, `0 ≤ ψ ≤ 1` | `μ_u(K) ≤ ∫ψ dμ_u = ∫uΔψ ≤ ‖Δψ‖_∞‖u‖_{L¹(supp ψ)}` | matches the proof of 4.21, p. 36 | none |
| §3.4a (b) Hartogs | `k log|x|`; `(1/k)log|x|`; constants `0,−1,0,−2,…` | `sup_{|x|≤ρ} = k log ρ → −∞`; `L¹` norm `π/(2k) → 0`, `u_k(0) = −∞ < 0`; zero subsequence converges | both alternatives occur; `limsup ≤ u` by ball means | none (Hörmander not readable) |
| §3.4a third Check | `q ∈ D ⊆ B(q, 2)` | `2π∫₀² r log(2/r) dr = 8π∫₀¹ s log(1/s) ds = 2π`; `Σ 2^{−m} = 1` | `‖v‖_{L¹(D)} ≤ 2π` true | none |
| §3.4a *Needs:* "`ballGreenKernel` vanishes for `n = 2`" | definitions at the pin | kernel and corrector carry `(n(n−2)ω_n)⁻¹ = 0⁻¹ = 0` | true | none |
| §3.4 as cited by §3.4a (seeded, affected) | pinned names | `ballGreenKernel`, `ballPoissonKernel`, `ballPoissonIntegral`, `planarGreenKernelDisk` exist; Green representation is a §3.4 target | supplies §3.4a | none |
| Contract: `ContDiff.norm_rpow_le_integral_Ioi` | `r = 2` | `(r−1)‖g‖ʳ + ‖g'‖ʳ = g² + g'²`; `ContDiff ℝ 1`, compact support, `1 ≤ r` | matches pin | none |
| §§1.6, 5.1: `W1p.isCompactOperator_value_restrictL` | `p = ∞` | only `[Fact (1 ≤ p)]`; `closure V` compact inside `Ω`; `p = ∞` branch in the proof | "`1 ≤ p ≤ ∞`" correct | none |
| §1.3: `exists_w1p_value_ae_eq_of_mem_realSobolevFunctions` | `p = 2`, `s = 1` | binders `1 < p`, `p ≠ ⊤`, `1 ≤ s`; a.e. equality | matches; pin proves all of §1.3 | C02 |
| §1.3 headline against the pin | `k = 0`; norms | iff for every `k`, `1 < p < ∞`; `‖u‖_W ≤ C‖Ju‖_H`, `J` continuous | pinned with norms | C02 |
| Contract: local boundedness (seeded §5.4) | `q ↓ 2`; `ι` empty | `…_of_forall_eLpNorm_le` under a Sobolev hypothesis; the others `[Nonempty ι]` only | "every `n ≥ 1`" correct | none |
| Contract: sign-condition witness | `c = −1`, `c = −4` | `(sin(√(−c)x))'' = c sin(√(−c)x)`; zero at `0`, `π/√(−c)`; `1` at the midpoint | correct; pinned for `c < 0` | none |
| §5.4 headlines against the pin | `Suggested.lean` statements | same binders, balls and constant; predicate bodies identical | pin proves both | C01, C05 |
| §§1.5–1.6 headlines against the pin | bounded Lipschitz `U`, `p = ∞` | pinned Poincaré–Wirtinger, extension, Rellich: Haar `mu`, `[Fact (1 ≤ p)]` only | pinned | C05 |
| Mathlib bullet, line numbers | the pin | `UpperSemicontinuous` 316, `EReal` 36, `LocallyIntegrableOn` 50 | two off by one | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§3.2a, 3.4a, and the changed text of §§1.3, 1.6, 5.1, 5.4 and the contracts | no other roadmap: this roadmap's §§3.1, 3.2a, 3.4, pinned Tau Ceti and Mathlib only | — | — | the change adds, drops or alters no cross-roadmap citation |

- Downstream use: CapacityAndFinePotentialTheory §1.3, the Riesz measure of a superharmonic `s` (on main), 3 clauses: `−s` subharmonic, `≢ −∞` on components → PDE §3.2a; `Δ(−s)` a positive Radon measure → PDE §3.4a (a); the ball formula `s = P[s] + ∫G dμ_s` → PDE §3.4a (a) with `u = −s`.
- Source locators checked against the text: 8 in `demailly-agbook`, Ch. I §4 (4.12, 4.13 on p. 33, 4.14 on p. 34; 4.17, 4.18, 4.19; 4.21 on p. 36, 4.22 on p. 37; `demailly-agbook` lines 1523–1737) and the version date (line 11). Of the seeded targets, 3.4a and 5.4 lie in the change and 3.4 is affected by it; 1.4, 1.7, 2.3, 3.3, 4.1, 5.2, 5.5, 5.6, 5.7, 7.2, 7.3 and 8.1 are untouched and unaffected and were not re-read.
- Library declarations opened at the pinned Tau Ceti (`f98bd9c`): 9 renamed contract names (`EndpointEstimates`, `LocalCompactness`, `BesselPotential/Basic`, `LocalBoundedness/Basic`, `SignCondition`, `Regularity/InverseCoercive`), `Ellipticity/InverseCoercive`, `NormEquivalence/Basic`, the sphere-mean theorems of `MeanValue/Basic`, `SubharmonicOn`, `SubharmonicOn.le_of_le_sphere`, `ballGreenKernel`, `ballGreenCorrector`, `newtonianKernel`, `ballPoissonKernel`, `ballPoissonIntegral`, `planarGreenKernelDisk`, and the three Lipschitz-domain theorems. None of the five replaced names exists at the pin. At the pinned Mathlib: `UpperSemicontinuous`, `EReal`, `LocallyIntegrableOn`.
- Cross-roadmap citations resolved: the changed sections cite none. CapacityAndFinePotentialTheory on main and ComplexComparisonPartII at this head cite §§3.2a and 3.4a, and the sections exist with what they use.
- Record of the README at the merge base: no layer or item removed or retitled; 0 headings removed, 2 added; 0 Lean declarations removed, added or restated.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` exits 0; `declaration uses sorry` (26) is the only warning. The change alters one tactic inside the body of `w1pVanishingOnSubmodule` and no statement, so the `#check @name` comparison and the one-tactic probe were not rerun; the elaborated signatures show no lost binder.
- Other pull requests on this folder: #3027 and #5417 change it; neither conflicts with this head inside `TauCetiRoadmap/PDE/` (the conflicts with #3027 lie in other folders), so no order is needed here.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity and RealVariableHarmonicAnalysis. One object is shared with the first: upper semicontinuous subharmonic functions with their Riesz measure on balls; its owner is PDE §§3.2a and 3.4a, which CapacityAndFinePotentialTheory (on main) cites, keeping its own Riesz decomposition on Greenian sets. Nothing else shared in the changed text.

Source independence: changed passages only. 9 passages (the §3.2a statement, route, bullet and Checks; the §3.4a statement, routes (a) and (b), and Checks; the reference entry) compared with 1 source, `demailly-agbook`; none shares more than five consecutive words, those being formula fragments. Largest share of the README's locators: Gilbarg–Trudinger. Contents not compared: no layer added, removed or reordered.

Research link: §§3.2a and 3.4a are the potential-theoretic base (Demailly, *Complex Analytic and Differential Geometry*, 2012, Ch. I §4; Hörmander 1990, Theorem 4.1.9) under the Riesz decomposition of CapacityAndFinePotentialTheory and the plurisubharmonic theory of ComplexComparisonPartII; Layers 3–5 are the elliptic theory of Gilbarg–Trudinger. Rests on the README's overview and references and on `demailly-agbook`.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I*, Theorem 4.1.9 (Hartogs' lemma, §3.4a (b)): a Springer book with no legal open copy and no text in the sources cache. The statement was checked mathematically (table above), not against the text.

Automatic checks set aside as false positives: the citation resolver reports the name `CalderonZygmundOperator.weakType_one` (README line 1353) as found nowhere, but `Suggested.lean` declares it at line 276 inside `namespace TauCetiRoadmap.PDE`.

## Source issues

- **Misprint** in demailly-agbook at proof of Theorem 4.18, p. 35: the source says the inequality `u ⋆ ρ_ε ≥ u` follows from (4.19); it should cite (4.11) with the sub-mean-value inequality 4.12 b), since Corollary 4.19 is derived from 4.18; affects nothing.
- **Misprint** in demailly-agbook at proof of Theorem 4.12, p. 33: the source says implications b) ⇒ c) and d) ⇒ e) follow from (4.10); it should cite (4.9), ball means as averages of sphere means, since (4.10) concerns `C²` functions; affects nothing.

## For the human reviewers

- none
