Verdict: part-ii
Name: PlacedFormatsAndFrequencyMeasuresPartIII
Base: PlacedFormatsAndFrequencyMeasures
Owner: none

## Scope

This is Part III, the last part, of the family PlacedFormatsAndFrequencyMeasures:
- Part I is board target #50370. Its design is submitted on board PR #50443, head efffc2f.
- Part II is board target #50379 (triaged `part-ii`). Its design job DESIGN-PlacedFormatsAndFrequencyMeasuresPartII (#50463) is claimed, so its README is not yet written.

Part III continues the family in the same direction, so the verdict is `part-ii` on the base PlacedFormatsAndFrequencyMeasures, as for Part II:
- its frequency sections (filed §§1–3) study the measures π_V, ν_t and Λ_V that Part II §3 defines;
- its polynomial systems (§§6–7) build label factors of Part I (3.7–3.8) on Part I's Cartesian decompositions, Freiman homomorphisms and scored layouts (1.1, 1.3, 2.5);
- its masks (§§8–10) multiply those factors by Part I's cash (3.8(c)) and test them by Part I's zero-error recoverability (3.9(b)).

**Not a duplicate, but much of Layer 1 is owned elsewhere.** The collection formalised its frequency geometry twice:
- once in its RankCircuits folder, which ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII and PressureLawsAndTaggedPackets restate;
- once in its BSD/H folder, which this family restates.

So several filed statements are already stated by open roadmap pull requests. They must be cited and not planned again. They are listed under Boundaries below. What no roadmap, pull request, board package or library states is the core of this part:
- the polar integration of homogeneous functions over shells (§1(d));
- the series and moment calculus of ν_t (§2(a)–(d));
- the stop-loss transform of the background driving Lévy measure N_s (§2(f));
- Riemann sums under an antitone majorant, the mixing form of ν_t and the convergence ν_t → Λ_V on every Λ_V-integrable function (§3);
- static replication (§4(b));
- graphs of positive linear functionals exact on positive parts and their representing measures (§5);
- direct powers of polynomial semirings, taps, systems of taps and their label factors (§§6–7);
- nonempty lists of pairs, masks, baselines, mask factors, available functions and the tent (§§8–10).

I searched the roadmaps on main, the 496 open roadmap pull requests, the board and both pinned libraries. The report lists the searches.

**Not a merge.** I compared the target by object with every open target and design on the board (report):
- DESIGN-PlacedFormatsAndFrequencyMeasuresPartII (#50463) shares no object. Its triage puts "frequency densities, prices of positive parts of affine functionals, convergence, determination off zero, taps and masks" out of its scope and into this part. This part cites its §§2–3 and does not restate them.
- DESIGN-PlacedFormatsAndFrequencyMeasures (#50411, submitted) is a supplier.
- TARGET-SpectralGatesAndWittVectorTests (#50385) cites Part II only. I checked its issue body: it cites no section of Part III.
- Three board designs touch a neighbouring object. Each gets a Comparison only:
  - SlopeLawsAndMaximisers (#47119, blocked): stop-loss transforms of finite measures on ℝ with finite first moment. N_s is an infinite measure, and §2(f) is one computation.
  - HeightBoundedTensorPrices (#47898, blocked): means as positive functionals on bounded functions. This is not §5's object.
  - ProjectionValuedMeasuresOnRankedRings (#47861): no shared object.

### Ids

Keep the filed numbering. Section k.n carries filed §n and keeps every clause letter:
- Layer 1, frequency measures: 1.1, 1.2, 1.3.
- Layer 2, positive parts of affine functionals: 2.4, 2.5.
- Layer 3, polynomial systems: 3.6, 3.7.
- Layer 4, masks: 4.8, 4.9, 4.10.
- A closing comparison carries filed §11. It has no proof status.

Part I uses the same scheme ("§n(x)" is clause (x) of the section with minor id n, Part I Conventions, Numbering), and so does the Part II triage. New clauses take the next free letter.

Citations of the other parts, translated to their ids. I checked Part I's at head efffc2f. Part II's are the ids its triage fixes.
- Part I: 1.1(a) (F1)–(F3) and splices; 1.3(a) Freiman homomorphisms of order two; 2.5 scored layouts, legs, products, relocation; 2.6(a) t-intermediate points and Int_t; 3.7(d) invariance under bijections; 3.8(a) the monoid; 3.8(c) cash; 3.9(b) confusability and zero-error recoverability; 4.12 the temperature ultrafilter, in the Notation only.
- Part II: 1.2(b)–(c) pairs, f_* and adjoints; 2.3(a)–(c) π_V, ν_t and Λ_V, with the factor c_t of 2.3(b); the closing comparison (filed §18).

### Boundaries: what other roadmaps already own (cite, never re-plan)

The filing names none of these owners except StandardDistributions, InfinitelyDivisibleLawsAndTriangularArrays, LevyProcesses, ArithmeticTensorPrices and SpectralPointsOfPlacedTensors.

**ν_t and Λ, ArithmeticTensorProductFormulaPartII Layer 1** (PR #7877, merge order 575). Its ν_t = M_E(ρ_t) and Λ = M_E(ρ_∞) (1.1) are Part II's measures, as the Part II triage shows. It already states:
- 1.3(b): Λ = ν_t + ∂_t, with ∂_t finite of mass at most 1/t, so ν_t ≤ Λ for every real t. This is filed §3(c) with the constant C = 1, sharper than the filed C ≤ 4√2. It is also the second clause of filed §2(f) on every E, not only on ℝ.
- 1.4(c): the image of ν_t under x ↦ a·x is a·ν_(at), and that of Λ is a·Λ. These are filed §2(b) (second clause) and §1(c)(2).
- 1.4(d): Λ({‖x‖ > s}) < ∞, σ-finiteness, no mass at 0, absolute continuity for every ν_t and Λ. This gives filed §1(c)(4) and half of §1(c)(3) and §3(c)'s null sets.
- 1.4(g): the density Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)) of Λ. This is filed §1(b) with κ_V, and a positive density gives the other half of §1(c)(3).
- 1.5(e): half-space masses. 1.5(f): the hinge formula, the filed §2(e) word for word (with a = −(constant term) > 0), read as 0 at x = 0.
- The remark after 1.5 and its Examples: the line density (2t·sinh(|x|/(2t)))^(−2) of ν_t and the comparison with x^(−2). This is filed §2(f), first sentences, as a derived remark. The design may state it as a clause here, deduced from 1.5(e).

Λ is also PressureLawsAndTaggedPackets §1.2 (PR #7656, merge order 62): σ-finiteness, invariance under linear isometries of E, scaling, unit half-space masses, and moment(slab) = log(b/a). The last is a one-sided special case of filed §1(d) for f = ⟨e, ·⟩. It is a Check for §1(d), not its owner.

So 1.1–1.3 cite these clauses and add only what is new:
- the projection law f†_*Λ_W = Λ_V for a linear isometry f : V → W that need not be onto (§1(c)(1), §2(b) first clause). The route is Tau Ceti `Submodule.map_orthogonalProjectionOnto_stdGaussian` and linearity of M_E.
- Λ_ℝ = π·`TauCeti.Probability.stableLevyMeasure` at (1, 0).
- the shells (§1(d));
- the series, moments and integrability of §2(a), (c), (d);
- the stop-loss transform (§2(f));
- §3(a), (b), (d), and the reverse null-set inclusion of §3(c).

**Determination off zero, ArithmeticTensorProductFormula §11.5(7)** (PR #7719, merge order 569).

What it states: on a separable real Hilbert space, let μ and μ′ be s-finite with no mass at 0, with integrable hinges (⟨x, ·⟩ − a)⁺ (a > 0) of common integral f(x, a), and with a ↦ f(x, a) integrable on (0, ∞). Then μ = μ′.

Filed §4(a) is a Deduction from it:
1. Replace μ and ν by their restrictions to V ∖ {0}. These are s-finite, and the hinges vanish at 0.
2. h_(a,b) ≤ ⟨x, a⟩²/b makes every hinge μ-integrable.
3. Tonelli gives ∫_0^∞ ∫ h_(a,b) dμ db = ∫ (⟨x, a⟩⁺)²/2 dμ ≤ ‖a‖²·∫‖x‖² dμ/2 < ∞. This is the integrability in b that (7) asks for.

The route of (7) there (Fourier transform of k, second differences, a countable cover) is the filed route of §4(c) with χ = id and L = Q = 0. So:
- 2.4(a) should be stated as filed and proved by citation;
- 2.4(b), static replication, stays a general statement of its own, with no owner;
- 2.4(c) becomes an alternative route or a remark (see addition A4).

**Masks, taps and the one-row formula of the RankCircuits formalisation.** These objects have the same roles but are different objects. State each as a Comparison with a Check, and route nothing through them.
- ArithmeticTensorProductFormula §11.2 (masks: a main pair and branch pairs; good masks; N(m) = ∫ (main − profile) dB_0) and §11.4 (root extraction). *Check:* for the mask M with test single(main) and rows single(p_i), β_M = main − min(main, p_i), and "good" is "heads as greatest elements" with strict inequalities. So N(m) = base_1(M) on Site, by ArithmeticTensorProductFormulaPartII 2.1(a) (ν_1 = B_0).
- ArithmeticTensorProductFormulaPartII 6.1–6.2 (pairs, books, devices, taps, rows, masks in one row variable; the hinge cost hc), 7.1 (gain_(r,F)) and 7.4 (the one-row formula). *Check:* for a one-row mask with test c and row single(r), β = (prof_c − r)⁺ = gain_(r,F) for F the pairs of c. So base_t of it is the thermal value of 7.4(d). And base_t(tent(A, B)) = hc(‖x − y‖, (b − a)/t), the filed §10(b) Deduction.
- The collection's multi-row polynomial taps over 𝒮, with label factors of Part I, are not in either roadmap. ArithmeticTensorProductFormulaPartII 6.2 says so itself ("The library has one row variable").

**Positive functionals represented by measures.** MultivariateMomentProblemsAndPositivstellensatze §2.1 (main; Schmüdgen, Theorem 1.8) represents positive functionals on *adapted* subspaces of C(X) by regular measures. It uses the same Riesz extension and Riesz–Markov–Kakutani steps as filed §5(c).
- The span of the hinges on V ∖ {0} is not adapted: no hinge dominates another by an arbitrarily small factor at infinity, since all grow linearly.
- §5 replaces adaptedness by (G1), the finite second moment, through the tail bound L_n → 0.
- So §5 is not an instance of that section. Name it as the nearest general theorem, with this Check.
- ArithmeticTensorProductFormulaPartII 7.4 runs the same representation inside the route of the one-row formula, without stating it.

### Out of scope

- The definitions of π_V, ν_t, Λ_V, pairs and adjoints: Part II 1.2 and 2.3, and through it ArithmeticTensorProductFormulaPartII 1.1.
- Prices, scored prices, sector prices, devices and thermal values: ArithmeticTensorPrices and ArithmeticTensorProductFormula with Parts II ff.
- Lévy processes with values in a vector space (filed §3, general result): no roadmap has them (Risks).

### Generality (final targets beside the filed ones)

The filed statements stay final targets as filed. The routes allow these general forms, which the design also states.
- **G1.** §4(a) on every separable real Hilbert space H, with the second moment of μ weakened to ∫⟨x, a⟩² dμ(x) < ∞ for every a ∈ H. It follows from ArithmeticTensorProductFormula §11.5(7) by the Deduction above. In finite dimension the two moment conditions agree, by summing over an orthonormal basis. Filed (b) already allows arbitrary inner product spaces for its instance.
- **G2.** §10(a), clause (recoverable), for any nonarchimedean absolute value v on K, with λ = log v and λ(0) = −∞. As the filing says, only λ_p enters (a). The price hypothesis is then an instance, not a hypothesis of the clause.
- **G3.** §3(c) with the sharp constant: ν_t ≤ Λ_V for every real t and every V. This is cited from ArithmeticTensorProductFormulaPartII 1.3(b). The filed existence of some C with C ≤ 4√2 stays as stated, with the filed Riemann-sum proof as its route.

## Final targets

Statuses follow the filing:
- *T1*: complete from what is stated.
- *definitions*.
- *General statement*: general mathematics with no owner, stated in full generality and then applied.
- *Deduction*: not claimed as proved in the collection's Lean development.

OAI26lib locators are paths under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H at commit 0364b3e, followed by declaration names. I checked every filed file:line range against that commit: each one falls on the declarations it names.

Throughout, V and W are finite-dimensional real inner product spaces with their Borel σ-algebras, d = dim V, and t is any real number.

1. **The limit measure and shells (1.1, filed §1; T1; (d) first statement a General statement).**
   - (a) Λ_0 = 0.
   - (b) For V ≠ 0, Λ_V has density κ_V·‖x‖^(−d−1) off 0, with κ_V = Γ((d+1)/2)/π^((d−1)/2) (κ = 1/2 for d = 2). This is cited: ArithmeticTensorProductFormulaPartII 1.4(g). Also Λ_ℝ = π·`TauCeti.Probability.stableLevyMeasure` 1 0, whose density is x^(−2)/π off 0 (`TauCeti.Probability.stableLevyDensity_of_ne_zero`).
   - (c) For V ≠ 0:
     - (1) f†_*Λ_W = Λ_V for every linear isometry f : V → W (new);
     - (2) dilation by s > 0 sends Λ_V to s·Λ_V (cited, 1.4(c));
     - (3) Λ_V and volume have the same null sets;
     - (4) every set missing a neighbourhood of 0 has finite outer measure (from 1.4(d)).
   - (d) *General statement (polar integration at the critical homogeneity).* Let ρ be s-finite on V, α > 0 and m ≥ 0, and let μ be the image of m·r^(−1−α) dr ⊗ ρ under (r, θ) ↦ r·θ. Let p ≥ 0 be measurable and 1-homogeneous, and f measurable and α-homogeneous (for r > 0), with f ρ-integrable on {p > 0}. Then for 0 < a ≤ b, f is μ-integrable on {a < p ≤ b}, with integral m·log(b/a)·∫_(p>0) f dρ.
     - *Instance:* for continuous f with f(c·x) = c·f(x) for c ≥ 0 and e ≠ 0, ∫ over {a < |⟨e, q⟩| ≤ b} of f dΛ_V equals log(b/a)·√(2π)·∫ f dγ_V.
     - ‖q‖ is Λ_V-integrable on every closed shell {a ≤ |⟨e, q⟩| ≤ b} with a > 0.
   - General target beside it: addition A1.
   - Locator: Frequency/Lam.lean (space, emit, Lam_zero, Lam_eq, mp_Lam_impl, density_scale, rho, rho_pos, Lam_density_eq, Lam_density_impl, Lam_real_impl, ae_Lam_impl, Lam_dilate_impl, Lam_finite_impl, shell, shell_slice, shell_result, shell_integrable_impl); Frequency/Gaussian.lean (map_adj).
2. **The measures ν_t (1.2, filed §2; T1; the stop-loss transform a General statement).**
   - (a) For V = 0, ν_t = 0. For V ≠ 0, ν_t = c_t·Σ_(n≥0) π_(t,n), where π_(t,n) is the law of (t/(n+1))·u for u ~ π_V (the restriction of Part II 2.3(b) loses no mass). For t > 0 it has infinite total mass.
   - (b) f†_*ν_t(W) = ν_t(V) for linear isometries f with V ≠ 0 (new). The dilation clause is cited from 1.4(c).
   - (c) For V ≠ 0, t > 0 and f ν_t-integrable, Σ_(n≥0) (2/t)·∫ f((t/(n+1))·u) dπ_V(u) converges to ∫ f dν_t.
   - (d) ∫‖x‖² dν_t < ∞ for every t. Every measurable f vanishing on a ball about 0 with |f(x)| ≤ C·(1 + ‖x‖) is ν_t-integrable.
   - (e) For A = (x, a) with a < 0: A⁺ is ν_t-integrable for every t, and ∫ A⁺ dν_t = −‖x‖·log(1 − e^(a/(t‖x‖))) for t > 0, with both sides 0 at x = 0. This is cited: ArithmeticTensorProductFormulaPartII 1.5(f).
   - (f) For t > 0, ν_t on ℝ has density (2t·sinh(x/(2t)))^(−2) = t^(−1)·n_t(x), where n_s(x) = (4s·sinh²(x/(2s)))^(−1). ν_t ≤ Λ_ℝ is cited from 1.3(b).
     - *General statement (stop-loss transform of N_s):* for s, b > 0, N_s((b, ∞)) = 1/(e^(b/s) − 1) and ∫ (y − b)⁺ dN_s(y) = −s·log(1 − e^(−b/s)).
     - *Deduction:* (e) is ‖x‖/t times this transform at s = t and b = −a/‖x‖.
   - The logistic law's Lévy data are addition A2.
   - Locator: Frequency/Nu.lean (coeff, slice, slice_eq_map, nu_zero, nu_neg, nu_eq, mp_nu_impl, nu_dilate_impl, nu_infinite, hasSum_nu, integrable_sq_nu_impl, sq_bound, integrable_nu_of_impl, hinge_integrable_impl, hinge_formula_impl, density_sum, sq_sinh_abs, sinh_geom, nu_real_impl, nu_real_le_impl); Frequency/Gaussian.lean (packet_sq, packet_hom, packet_char, packet_real, map_packet, packet_tail).
3. **Mixing form, comparison and convergence (1.3, filed §3; T1; (a) a General statement).**
   - (a) *General statement (Riemann sums under an antitone majorant).* Let g : (0, ∞) → ℝ be measurable and continuous almost everywhere, with |g| ≤ G for an antitone integrable G ≥ 0, and put W_g(h) = Σ_(n≥1) h·g(n·h). Then:
     - the series converges absolutely, and |W_g(h)| ≤ ∫_0^∞ G;
     - W_g(h) → ∫_0^∞ g as h → 0⁺;
     - W_g > 0 if g > 0.
     - *Instance:* g(y) = y²·e^(−y²/2) and G = 4·e^(−y²/4), with sup W ≤ 4√π and W(h) → √(2π)/2.
   - (b) For V ≠ 0 and t > 0, ν_t is the image under (s, G) ↦ G/s of 2·W(1/(t·s))·(Leb|(0,∞) ⊗ γ_V). Λ_V is the image of the constant density √(2π). *Deduction:* this is Bochner subordination with the mixing density Σ_(n≥1) (2/t)·λ_n·e^(−λ_n·u), λ_n = n²/(2t²) (addition A3, measure part).
   - (c) Some C ≥ 0, independent of V, has ν_t ≤ C·Λ_V for every t; the proof gives C = 2·sup W/√(2π) ≤ 4√2. Every Λ_V-integrable f is ν_t-integrable. For V ≠ 0 and t > 0, ν_t and volume have the same null sets. General target beside it: G3.
   - (d) For every Λ_V-integrable f, ∫ f dν_t → ∫ f dΛ_V as t → +∞.
   - Locator: Frequency/Mix.lean (g, up, w, up_bounds, g_bound, g_up_bound, int_four, w_meas, w_bound, w_limit, w_sum, w_pos, ray_transport, dens, slice_mix, weight, nu_mix, weight_pos, ae_nu_impl, weight_bound, nu_bound_impl, integrable_nu_impl, tendsto_nu_impl); Frequency.lean exports these (mp_nu … hinge_formula, lines 30–117).
4. **Positive parts of affine functionals determine a measure off zero (2.4, filed §4; T1; (b) a General statement).**
   - (a) *Theorem.* Let μ and ν be s-finite on V with ∫‖x‖² dμ < ∞. Suppose that for all a ∈ V and b > 0, h_(a,b) = (⟨·, a⟩ − b)⁺ is ν-integrable with ∫ h_(a,b) dμ = ∫ h_(a,b) dν. Then μ(S) = ν(S) for every measurable S ∌ 0.
     - Nothing is assumed of ν's moments or of masses near 0.
     - Route: the Deduction from ArithmeticTensorProductFormula §11.5(7) in the Scope.
     - General target beside it: G1.
   - (b) *Taylor step.* F(u) − F(0) − u·F′(0) = ∫_0^∞ (F″(b)(u − b)⁺ + F″(−b)(−u − b)⁺) db for F ∈ C²(ℝ, ℂ).
     - *General statement (transfer by static replication):* with |F″| ≤ M, μ having a finite second moment, and the hinges h_(±a,b) ν-integrable with the same integrals, F(⟨·, a⟩) − F(0) − ⟨·, a⟩·F′(0) is integrable for both measures, with equal integrals. This holds on every real inner product space.
     - *Instance:* k(⟨·, a⟩), where k(u) = e^(iu) − 1 − iu.
   - (c) Equality of all k-integrals gives equality off 0. This is ArithmeticTensorProductFormula §11.5(7), steps 3–5, or the general uniqueness A4 with χ = id and L = Q = 0.
   - Locator: Frequency/CW/Uniqueness.lean (e, k, ker, ker_norm, ker_int, ker_bound, Same, same_of_hinge, d, same_diff, restrict_d, restrict_ne_zero); Frequency/Moments/Moments.lean (the composition used by price).
5. **Graphs of positive linear functionals exact on positive parts (2.5, filed §5; definition; T1).**
   - (a) Definition: a relation P between functions V → ℝ and reals with (G1)–(G7) of the filing.
     - *Deduction:* P is the graph of a unique positive linear functional on its first projection (Mathlib `Submodule.existsUnique_from_graph`, `Submodule.toLinearPMap`). The functional is defined on functions vanishing at 0 and equals ∫ · dμ on every h_(a,b), b > 0.
   - (b) *Theorem.* Let μ be s-finite with μ({0}) = 0 and P such a graph for μ. If P(f, u), f is continuous, f vanishes near 0, and 0 ≤ f ≤ C·‖x‖, then f is μ-integrable and ∫ f dμ = u.
   - (c) For such a P and any μ there is a measure ω on V ∖ {0}, finite on compacts, with ∫ g dω ≤ u whenever g ∈ C_c(V ∖ {0}), P(f, u) and g ≤ f. After push-forward to V, every f as in (b) with P(f, u) has ∫ f dω = u. The route is Mathlib `riesz_extension`, `RealRMK.rieszMeasure`, `RealRMK.integral_rieszMeasure` and `RealRMK.regular_rieszMeasure`, the covering, the capture, and 2.4(a).
   - Comparison: MultivariateMomentProblemsAndPositivstellensatze §2.1 and ArithmeticTensorProductFormulaPartII 7.4, with the Check of the Scope.
   - Locator: Frequency/Moments/Moments.lean (cone_functional, h, Good, neg, sum, X, cover, Sandwich, exists_measure, of_inc, dirs, h_limit, integral_limit, capture, price).
6. **Direct powers of the polynomial semiring, taps and systems (3.6, filed §6; definitions; T1).**
   - 𝒮 = ∏_(l∈Λ) K[X_r : r ∈ R] is a commutative semiring (Mathlib `Pi.commSemiring`).
   - Renaming, coefficient change and label pullback are semiring homomorphisms with the stated actions on X_r and on constants (Mathlib `MvPolynomial.rename`, `MvPolynomial.map`, `RingHom.pi`, `Pi.evalRingHom`).
   - The vars calculus of (c): finite for finite Λ; constants and X_r; sums, products, negation, pullback, renaming, moving and concatenation.
   - Locator: Bose.lean (Signal, Tap, Bose, X, C, rename, pull, mapCoeff, vars and its lemmas, Bose.vars, Bose.rename, Bose.pull, Bose.mapCoeff, Bose.move and their vars lemmas).
7. **The factor of a system (3.7, filed §7; definitions; T1).**
   - (a) deg(x) is a Cartesian decomposition over P of R →₀ ℕ along the fibres of x : R → P, for every R. It satisfies Part I 1.1(a) (F1)–(F3), with splices by `Finsupp.filter`. Also f_*deg(x) = deg(f∘x), and additive maps are Freiman homomorphisms of order two (Part I 1.3(a)).
   - (b)–(c) The row layout rows_t(ρ) with score Σ_r (−a_r/t)·n_r (Mathlib `Finsupp.weight`), and the tap layout taps_t(τ) on ℕ^I (Part I 2.5).
   - (d) entry(l; m, n) is the coefficient of Xⁿ in ∏_i (z_i)_l^(m_i): the matrix of Y_i ↦ (z_i)_l in monomial bases (Mathlib `MvPolynomial.bind₁`, `MvPolynomial.aeval_monomial`, `MvPolynomial.basisMonomials`). fac_t(ρ, s) is a label factor of Part I 3.7. The Deductions:
     - the generating-function identity (Mathlib `MvPowerSeries.coeff_prod`);
     - the score of a monomial;
     - invariance under permutations of the list (Part I 3.7(d));
     - the empty system has factor 1 (Part I 3.8(a));
     - independence of inactive row pairs.
   - (e) Int_u for pairs, taps and lists (Mathlib `List.Forall₂`, `List.forall₂_iff_get`), compatible with concatenation and with maps.
   - (f) The span of s at q above h.
   - Locator: Bose.lean (degrees, degrees_agrees, map_degrees, degrees_asep, rows, rows_fmt, rows_score, taps, taps_fmt, taps_score, entry, family, fac, Signal.vars_neg, Zip3, append, of_map, of_refl, Pair.Interp, Tap.Interp, Bose.span).
8. **Nonempty lists of pairs (4.8, filed §8; definitions; T1).**
   - Head and tail, single(A), and maps.
   - Domination in the ordinal sum of antichains keyed by intercept (Mathlib `Sigma.Lex`).
   - The max-affine function prof_c: continuous, attained by a listed pair, convex (Mathlib `Continuous.finset_sup'`, `Finset.exists_mem_eq_sup'`, `ConvexOn.sup`), with prof_c(0) the head's intercept when the head is greatest.
   - Int_u.
   - Locator: Mask.lean (Clause, Pair.Beats, single, pairs, set, nonempty, Proper, map, Interp, profile, profile_le, le_profile, head_le, exists_profile, single_profile, continuous_profile, Proper.profile_zero).
9. **Masks (4.9, filed §9; definitions; T1).**
   - The min–max function prof_M: continuous, with prof_M(0) = prof_test(0) when M has its heads as greatest elements (Mathlib `Finset.le_inf'_iff`, `Continuous.finset_inf'`).
   - The baseline β_M ≥ 0 is continuous, vanishes near 0 when the heads are greatest, and is at most C·(1 + ‖q‖). So base_t(M) = ∫ β_M dν_t is finite by 1.2(d).
   - The system of taps of M. The raw factor raw_t(M; f, z) and the factor fac_t(M; f, z) = raw_t·cash(−base_t(M)) (Part I 3.8(c)) do not depend on the order of the rows.
   - Locator: Mask.lean (Mask, map, Proper, Interp, clause, profile, le_profile, le_profile', profile_le, le_clause, le_test, le_row, continuous_profile, Proper.profile_zero, beta, beta_nonneg, continuous_beta, base, tested, loc, taps, raw, fac, shift).
10. **Available functions and the tent (4.10, filed §10; definitions; T1).**
    - (a) Let E be finite-dimensional, K a field, f : E → P, 𝒜 a label factor and z : Λ → K. A function is available from 𝒜 at z if it is:
      - the affine function of a pair B = (x, b) with z zero-error recoverable from 𝒜 at f(x) (Part I 3.9(b)) and λ(z(l)) ≤ −b/t for every label l; or
      - prof_N for a mask N with heads as greatest elements whose factor fac_t(N; f, z) divides 𝒜.
      The filing takes λ = λ_p from a flexible price with the uniform sum bound. That bound is a citation (Suppliers, A5), and G2 states the clause for any nonarchimedean v.
    - (b) tent(A, B) has heads as greatest elements iff B dominates A. Its min–max function is min(A, B), β = (A − B)⁺, and base_t = ∫ (A − B)⁺ dν_t.
      - *Deduction:* for t > 0 and B dominating A, base_t(tent(A, B)) is 0 if A = B or x = y, and otherwise −‖x − y‖·log(1 − e^((a−b)/(t‖x−y‖))) = hc(‖x − y‖, (b − a)/t). The route is 1.2(e) applied to A − B.
    - Locator: Mask.lean (Avail, tent, tent_test, tent_row, map_tent, tent_proper, tent_profile, tent_beta, base_tent); BSD/Flat/TF.lean (LogVal, TF; the price parameter, lines 23–28 and 87–96).

The closing comparison (filed §11) states no theorem. It cites the manuscripts by printed number, never by the filed PDF line numbers, which do not match the text of the PDFs:
- OAI26RHE: Definitions 3.55 and 3.56 (p. 177), Definition 3.57 (p. 178), the paragraph "One row and one tap" (p. 179), the paragraph "A general profile on one row" (p. 180), Definitions 3.60 (p. 181), 3.61 and Example 3.62 (p. 182).
- OAI26SAC1: §48.2.1 and Definition 48.11 with the calculation after it (pp. 366–368), where C_d = Γ((d+2)/2)/π^(d/2) is κ_V for dim V = d + 1; reference [44] (p. 439).

## Suppliers

This roadmap goes after Part II, which goes after PressureLawsAndTaggedPacketsPartVI (merge order 621). Of its own suppliers, the latest in the merge order is ArithmeticTensorProductFormulaPartII (575).

| Roadmap | Where | Sections | Use |
|---|---|---|---|
| PlacedFormatsAndFrequencyMeasures | board design, PR #50443 | 1.1(a), 1.3(a), 2.5, 2.6(a), 3.7(d), 3.8(a),(c), 3.9(b), 4.12 | Cartesian decompositions, Freiman homomorphisms, scored layouts, Int_u, label factors, cash, recoverability |
| PlacedFormatsAndFrequencyMeasuresPartII | board design job #50463 (claimed) | 1.2(b)–(c), 2.3(a)–(c), closing comparison | pairs, adjoints, π_V, ν_t, Λ_V |
| ArithmeticTensorProductFormulaPartII | PR #7877 (575) | 1.1, 1.3(b), 1.4(c),(d),(g), 1.5(e),(f); 2.1(a); 3.2(b), 3.3(c); 6.1, 6.2, 7.1, 7.4 (Comparisons) | ν_t ≤ Λ, dilations, tails, density, hinge formula; crude prices (5′); devices and the one-row formula |
| ArithmeticTensorProductFormula | PR #7719 (569) | §11.5(7); §§9.1, 11.2, 11.4 (Comparisons) | determination off zero; masks and root extraction on Site |
| PressureLawsAndTaggedPackets | PR #7656 (62) | §1.2 | Λ, invariance, moment(slab) (Check for 1.1(d)) |
| StandardDistributions | main; §§3.11, 11.6 added by PR #7877 | §§3.1, 3.11, 10.1, 11.6, 12.1, 15.2 | Laplace law; Laplace as a Gaussian variance mixture; logistic law and its characteristic function; scale mixtures M_E(ρ); stable Lévy measures on ℝ; home of A1 |
| InfinitelyDivisibleLawsAndTriangularArrays | main | §§3.1, 3.2, 8.1 | Lévy triplets and uniqueness on ℝ; self-decomposable laws; homes of A2 and A4 |
| LevyProcesses | main | Layer 3 | subordinators (real-valued); home of A3 for V = ℝ |
| ArithmeticTensorPrices | main (547) | §§8.3, 8.4, 9.1, 9.2(a) | flexible and local prices; the sum bound at m = 2 |
| SpectralPointsOfPlacedTensors | main (546) | §4.1 | sum constants (Comparison) |
| MultivariateMomentProblemsAndPositivstellensatze | main | §2.1 | representation on adapted spaces (Comparison) |

Mathlib and Tau Ceti. Every declaration the filing cites exists at the pins. Two are generated, not written out:
- `Continuous.finset_inf'` is generated by `@[to_dual]` from `Continuous.finset_sup'` (Topology/Order/Lattice);
- `Finset.le_inf'_iff` is generated from `Finset.sup'_le_iff` (Data/Finset/Lattice/Fold).

The pinned Tau Ceti names are all present:
- `TauCeti.LevyTriplet` (InfinitelyDivisible/LevyTriplet), `TauCeti.LevyTriplet.exponent` (Exponent), `TauCeti.LevyTriplet.exponent_injective` (Uniqueness);
- `TauCeti.Probability.stableLevyMeasure`, `…stableLevyDensity_of_ne_zero`, `…stableLevyMeasure_Ioi`, `…stableLevyMeasure_Iio` (Distributions/Stable/LevyMeasure/Basic);
- `TauCeti.Probability.stdGaussian_eq_withDensity_norm` (Gaussian/Density) and `Submodule.map_orthogonalProjectionOnto_stdGaussian` (Gaussian/Projection);
- `TauCeti.Probability.stdGaussian_map_norm` (Chi/Gaussian), `…integral_id_chiMeasure`, `…integral_sq_chiMeasure` (Chi/Moments);
- `TauCeti.Probability.charFun_laplaceMeasure`, `…cdf_laplaceMeasure_eq` (Laplace/Basic).

Also used: `TauCeti.Probability.charFun_logisticMeasure` (Logistic/Transforms), for A2.

### Additions requested by the filing, after searching

**A1. Isotropic stable Lévy measures in finite dimension, to StandardDistributions Layer 15 (filed §1, "GENERAL RESULT").**

Some cases are stated:
- d = 1: `TauCeti.Probability.stableLevyMeasure` at β = 0 (StandardDistributions §15.2), with its tails.
- α = 1 with m = √(2π), in every dimension: ArithmeticTensorProductFormulaPartII 1.4(c),(d),(g) (Λ, its density, dilation and tails).
- The Gaussian-mixture form is an instance of StandardDistributions §11.6 (PR #7877).

No library or roadmap states the general measure c·‖x‖^(−d−α) vol for 0 < α < 2 and d ≥ 1. I searched Tau Ceti Probability (stable laws are scalar only) and the roadmaps by "isotropic stable", "rotationally invariant stable", "multivariate stable" and the density exponent −d−α. So the whole statement is the addition:
- the Lévy bound and finiteness off neighbourhoods of 0;
- the null sets of volume and the polar form c·σ ⊗ r^(−1−α) dr;
- the case d = 1 as (cπ/(Γ(1+α)·sin(πα/2)))·`TauCeti.Probability.stableLevyMeasure` α 0;
- invariance under orthogonal maps, and scaling by s^α;
- the mixture form with c = m·α·2^(α/2−1)·π^(−d/2)·Γ((d+α)/2);
- the projection law along f† with c′ = c·π^((d−d′)/2)·Γ((d′+α)/2)/Γ((d+α)/2).

I checked the constants by the gamma integral. At α = 1 and m = √(2π) they give ArithmeticTensorProductFormulaPartII 1.4(g).

Home: a new section of StandardDistributions Layer 15, after §15.2 (Layer 15 is "scalar stable laws" and §15.2 is "Existence", so take the next free id at packaging). Its mixture clause needs §11.6, which exists only at PR #7877. 1.1 uses only the α = 1 instance, which the cited sections cover except (c)(1). So A1 is a general target and not a prerequisite of any route here.

**A2. The Lévy data of the logistic law, to InfinitelyDivisibleLawsAndTriangularArrays Layer 8 (filed §2, "general result"; filed home StandardDistributions Layer 3).**

What is already stated:
- The logistic law is StandardDistributions §10.1, not Layer 3.
- Its characteristic function e^(imu)·πsu/sinh(πsu) (and 1 at u = 0) is Tau Ceti `TauCeti.Probability.charFun_logisticMeasure` and `…charFun_logisticMeasure_zero`, cited in §10.1. It is a citation, not an addition.
- The criterion "self-decomposable iff ν(dx) = k(x)/|x| dx with k monotone on each side" is InfinitelyDivisibleLawsAndTriangularArrays §8.1 (`HasLevyTriplet.isSelfDecomposable_iff`, planned; Tau Ceti has no self-decomposability).

Not stated anywhere (searched: "self-decomposable", "selfdecomposable", "background driving" in the roadmaps and Tau Ceti, and the Tau Ceti Logistic folder):
- the Lévy triplet of the logistic law: drift m for the truncation x·1{|x| ≤ 1}, no Gaussian part, Lévy density 1/(|x|·(e^(|x|/s) − 1));
- its self-decomposability;
- the background driving Lévy density −(x/|x|)·k′(x), its definition for such k, and its value (4s·sinh²(x/(2s)))^(−1) for the logistic law.

These are the addition. Home: a new section of InfinitelyDivisibleLawsAndTriangularArrays Layer 8, after §8.1. That roadmap owns Lévy triplets on ℝ and self-decomposable laws. StandardDistributions has neither, and its Layer 3 has no logistic law. The section cites StandardDistributions §10.1 for the law. 1.2(f) does not need A2: its route sums Laplace densities. A2 is the general target the filing names.

**A3. The Lévy measure of subordinated Brownian motion, to LevyProcesses (filed §3, "GENERAL RESULT").**

LevyProcesses is real-valued (its Conventions: "values are real"), and no roadmap has Lévy processes with values in a vector space. I searched "subordinated Brownian", "subordination of Brownian" and "Brownian motion subordinated": no match. RieszPotentialTheory uses "Gaussian subordination" only for kernels. So the whole statement is the addition, in two pieces:
- *Measure piece.* ∫_(0,∞) N_u ρ(du), restricted to V ∖ {0}, equals M_V of the image of ρ under u ↦ √u. If ρ has a density m, this is the image under (s, G) ↦ G/s of 2·s^(−3)·m(s^(−2)) ds ⊗ γ_V. This piece is a change of variables in StandardDistributions §11.6, and it is all the route of 1.3(b) needs. The design may state it in place as a general statement with route T1, citing §11.6.
- *Process piece.* B∘S is a Lévy process with Gaussian part b·id, zero location and that Lévy measure. For V = ℝ it can be a new section of LevyProcesses Layer 3, after §3.2. For general V it needs a theory of vector-valued Lévy processes that no roadmap has (Risks). No route here uses the process piece.

**A4. Uniqueness of Lévy–Khintchine triplets on separable real Hilbert spaces, to InfinitelyDivisibleLawsAndTriangularArrays §3.2 (filed §4, "GENERAL RESULT").**

Stated:
- uniqueness on ℝ with the truncation x·1{|x| ≤ 1}: InfinitelyDivisibleLawsAndTriangularArrays §3.2 (`HasLevyTriplet.unique`), Tau Ceti `TauCeti.LevyTriplet.exponent_injective`;
- the case χ = id, L = Q = 0 with finite second moments: the route of ArithmeticTensorProductFormula §11.5(7), steps 3–5, inside a proof and not as a statement.

So the whole statement is the addition: a general Borel χ with χ(0) = 0, L, Q, and μ off 0, with μ({0}) = 0 giving the whole triplet. I searched for "Lévy–Khintchine" near "Hilbert" and found nothing.

Home caveat: InfinitelyDivisibleLawsAndTriangularArrays works on ℝ only, and ArithmeticTensorProductFormula §11.5 argues that its Hilbert-space statement does not belong there. The design should either:
- request A4 as a new Hilbert-space section of InfinitelyDivisibleLawsAndTriangularArrays Layer 3, or
- state it in place as a general statement.

2.4(a) does not need it: it is a Deduction from §11.5(7).

**A5. The uniform sum bound for flexible prices, filed as an ADDITION to ArithmeticTensorPrices §8.3: already stated, so a citation.**

The bound is law (5′) of the crude prices of ArithmeticTensorProductFormulaPartII §3.3(c): for every nonempty finite s some real c_s has P(L, T + U) ≤ max(P(L, T), P(L, U)) + c_s on all layouts supported in s.

A flexible price F for a nonarchimedean v (ArithmeticTensorPrices §8.3) with this bound, times ln 2, is a crude price of charge 1 with the flag on:
- laws (1) and (2) are §8.3's first two rules;
- (3′) is its scaling rule;
- (4′) with the flag on is monotonicity under O_v-restriction.

This holds after the reading of placed tensors as dense layouts in ArithmeticTensorProductFormulaPartII 3.2(b). The design checks that reading on needs lines.

The filed Deduction, that local prices have the bound with C_S = W(S), is ArithmeticTensorPrices §9.2(a) at m = 2. SpectralPointsOfPlacedTensors §4.1's sum constant is the case of a single constant for all formats. The residual clauses are:
- C_∅ = 0, because a tensor without legs is a scalar, with value log₂ v(c) by ArithmeticTensorPrices §9.1;
- the phrase "for flexible prices".

These are remarks in 4.10. No addition goes to ArithmeticTensorPrices. The collection's BSD/Flat/TF.lean carries the bound as the field add_bound of its tensor functional. By G2, 4.10(a) needs only λ = log v.

**Stated in place, as filed (general statements with no owner):**
- 1.1(d), polar integration at the critical homogeneity. PressureLawsAndTaggedPackets §1.2 has the one-sided case f = ⟨e, ·⟩ as moment(slab). ArithmeticTensorProductFormula §9.2 (after MeanWidthAndCauchyFormulas §3.4) integrates homogeneous functions against invariant measures: this is another statement.
- 1.2(f), the stop-loss transform of N_s.
- 1.3(a), Riemann sums under an antitone majorant. Mathlib has `AntitoneOn.sum_le_integral`, but no limit statement. I found no roadmap owner by "Riemann sum" near "antitone", "monotone" or "improper".
- 2.4(b), static replication. I found no owner by "static replication", "Carr–Madan" or "Breeden".

## Consumers

No roadmap, pull request or board package cites this part yet:
- SpectralGatesAndWittVectorTests (board target #50385) cites Part II ("P2") and Part I only. I checked its issue body.
- The filing names these as consumers. I found each of them nowhere: on main, in an open roadmap pull request, in the merge order or on the board.
  - PencilSectionsAndGlobalRoomCountsPartVI;
  - PressureOfPlacedArraysPartII–PartV;
  - SignalsAndDigitEstimatesAtFinitePlaces and its Part III;
  - SpectralExtensionForCommutingOperators;
  - SpectralGatesAndWittVectorTestsPartVI;
  - RegistersAndSimultaneousApproximationDataPartIII;
  - the end goal LeadingTermsOfLFunctionsOfAbelianVarieties.

  Name them by roadmap name only.
- Once this part is placed, the one-row and tent formulas (2.5, 4.10(b)) are the natural citations for later parts of the collection's pressure of placed arrays.

## Sources

- **OAI26lib.** The collection's formal library in the authors' repository openai/math, at commit 0364b3e. Apache-2.0 (licence class author-page), certified, under the family's key.
  - It is keyed in sources.toml by BSD/H/Frequency/Lam.lean.
  - Frequency/Nu, Frequency/Mix, Frequency/CW/Uniqueness, Frequency/Moments/Moments, Bose, Mask, Frequency/Gaussian and Frequency.lean of BSD/H, and BSD/Flat/TF.lean, were read at the same commit through the sources service.
  - Every filed Source range matches these files at its start and its end.
  - Consulted as text, not built, and cited by path and declaration name.
- **OAI26RHE.** *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19, 2026 edition, at commit 25d68c0 (the family's key and sha256). Author-page, certified. Printed pages equal page positions. Locators: Definitions 3.55–3.56 (p. 177), 3.57 (p. 178), "One row and one tap" (p. 179), "A general profile on one row" (p. 180), 3.60 (p. 181), 3.61 and Example 3.62 (p. 182). Used for the comparison only.
- **OAI26SAC1.** *Synthetic arithmetic cohomology I. Construction and Riemann–Roch*, December 25, 2026 edition, at commit a2bbc6f (the key and sha256 of the other packages). Author-page, certified. Printed pages equal page positions. Locators: §48.2.1 and Definition 48.11 with the calculation after it (pp. 366–368), reference [44] (p. 439). Used for the comparison only.
- No book or paper beyond these is needed for the routes, which rest on the cited roadmaps, Mathlib and Tau Ceti. The general statements (polar integration, Riemann sums, static replication, the stop-loss transform) are elementary and proved in full. A1–A4 are requests to other roadmaps, whose own recorded texts serve them; none is needed for a route here. There is no needs-references request.

## Risks

- **A third copy of the frequency geometry.** The design must not restate what ArithmeticTensorProductFormulaPartII Layer 1, ArithmeticTensorProductFormula §11.5 and PressureLawsAndTaggedPackets §1.2 state. It cites them and adds the new clauses listed in the Scope. The masks, taps, books and devices of the RankCircuits formalisation (ArithmeticTensorProductFormula Layer 11; ArithmeticTensorProductFormulaPartII Layers 6–7) are different objects: compare, with the Checks of the Scope, and route nothing through them.
- **Name collisions.** State each identification once:
  - *tap*, *mask*, *row*: ArithmeticTensorProductFormula §11.2 and ArithmeticTensorProductFormulaPartII 6.1;
  - *profile*: there, the affine function of one pair; here, max-affine and min–max functions;
  - *good* masks there against "heads as greatest elements" here;
  - *Bose*: the collection's file name for systems of taps, against the Bose measure B_q of ArithmeticTensorProductFormula §9.1; say "system of taps";
  - *signal*: the collection's name for elements of 𝒮, against the signal models of PressureLawsAndTaggedPackets §1.3;
  - *hinge*: ArithmeticTensorProductFormula's word for the positive parts of 2.4;
  - *tent*: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is unrelated;
  - *span*, *available*, *baseline*: no clash found.
- **Open-PR and board-only suppliers.**
  - ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII and PressureLawsAndTaggedPackets are open pull requests. StandardDistributions §§3.11 and 11.6 exist only at PR #7877. Recheck every cited id at the heads before packaging.
  - Part I is a board design submission, and Part II's design is not yet written. Cite both unsigned on needs lines while they are board-only, following the board's section-check convention, and check Part II's ids against its README once it is submitted.
  - The additions A1–A4 go on needs lines by layer (for example "StandardDistributions Layer 15"), never by a section id they do not yet have.
- **Foundations far above the library.** The process piece of A3 for vector-valued Brownian motion and subordinators, and A4 on Hilbert spaces, need theories that no roadmap has (LevyProcesses and InfinitelyDivisibleLawsAndTriangularArrays are scalar). Neither is a prerequisite: 1.3(b) needs only the measure piece of A3, and 2.4(a) is a Deduction from ArithmeticTensorProductFormula §11.5(7).
- **Lean effort.**
  - 2.5(c) works on the open subtype V ∖ {0}, which is locally compact, so Mathlib's real Riesz–Markov–Kakutani theorem applies. It pushes the measure forward to V.
  - Label factors live one universe up (Part I's universe convention).
  - 𝒮 is a Pi type of MvPolynomial, and the factor of a system uses `MvPolynomial.bind₁` coefficients over ℕ^I × (R →₀ ℕ).
  - The real parameter t includes t ≤ 0, where ν_t = 0 and quotients by t read as 0.
  - Junk conventions (`integral_undef`, `Real.log_zero`, λ_p(0) = −∞ in `WithBot ℝ`) appear as remarks, with honest hypotheses in statements.
- **Generality.** G1–G3 add clauses. They must not renumber the filed ones.
- **Sources.** The manuscripts and the library are machine-written and unrefereed. Every route rests on cited sections and library declarations, and the manuscripts are compared only. The filed PDF line numbers match neither manuscript's text: cite printed numbers.
