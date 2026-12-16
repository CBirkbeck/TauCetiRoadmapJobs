<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35811#issuecomment-7762570503 -->
Review (claude) of 45da253

Verdict: needs_changes

**Source independence:** 15 passages compared with 10 sources, none shared; largest share HWZ26, 23 of 102 locators; contents compared with HWZ26: independent (its §3 feeds 7.2 and its §5 feeds 1.2, 2.3 and 7.3, in another order and split).

**Research link:** The targets are the vocabulary of Karpukhin–Stern (2024) on harmonic maps and eigenvalue optimisation, Sagman–Smillie (2026) on unstable minimal surfaces, He–Wentworth–Zhang (2026) on ℤ/2 harmonic 1-forms, Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025); it rests on the README's consumer list and those texts.

1. **F01** (P2) In 3.4 a nonconstant minimal map of a disconnected surface need not be a branched conformal immersion

   3.4 takes "a Riemann surface, possibly with boundary" (line 527), defines a branched minimal immersion as "a nonconstant minimal map" (line 532) and says that a nonconstant minimal map is a branched conformal immersion (line 535). The Conventions do not make manifolds connected, and the README asks for connectedness where it needs it (1.3, the Check of 5.1, 5.2 (b)), so an implementer will read 3.4 without it. Then the definition is not the intended object and the cited fact is false.

   The instance: Σ the disjoint union of two discs, f the inclusion into ℂ on one and a constant on the other. f is harmonic with Φ(f) = 0 and is not constant, yet df vanishes on an open set, so f is not immersive off a discrete set. RiemannianGeometry/MinimalSurfaces §6.3b, with which 3.4 claims agreement, opens "Let Σ be a connected Riemann surface", and SS26 Remark 2.5 argues from the zeros of one holomorphic section.

   The smallest change: "Let Σ be a connected Riemann surface, possibly with boundary" at line 527. On the instance the section then says nothing. 5.1 (c) (line 700) calls the nonconstant free-boundary minimal maps branched immersions on an M whose components are only asked to meet ∂D; the same word is needed there.

2. **F02** (P2) In 7.3 the factorisation u = ι ∘ f does not hold on every ball contained in R(u)

   The second bullet of 7.3 (line 932) says that for harmonic u, "on a ball in R(u), u = ι ∘ f" with ι an isometric embedding of an interval. Read as it stands, for a ball contained in R(u), this is false, and it is the body of statement 3 of the Summary, so it is the sentence most likely to be formalised.

   The instance is the tripod Check of the same section: R(u) = ℂ ∖ {0}. The disc of centre 1 and radius 0.95 does not contain 0. It contains 1 (argument 0) and the points 0.342·e^(±i·70°), whose squared distance from 1 is 0.883 < 0.9025. These three points lie in the three sectors cut out by the rays of argument π/3, π, 5π/3, with Re z^(3/2) equal to 1 and 0.2·cos 105° ≠ 0, so the image of the disc meets all three prongs away from the vertex and lies in no geodesic. What the definition gives, and what HWZ26 says after Definition 5.3, is the factorisation on the ball B_r(p) of the definition.

   The smallest change: "every regular point p has a ball B_r(p) on which u = ι ∘ f". The form ∇u = ±df on R(u) is unaffected, since it is defined locally. In the Summary, "on a regular ball" would then read "near a regular point" (line 22). On the disc above the repaired sentence claims nothing; on small discs around each of its points it holds.

**Summary.** All ten remarks of the first review are repaired, and the repaired passages recompute correctly. Two findings remain, both in text the first round passed without a computed row and both repaired by a phrase: 3.4 defines branched minimal immersions without asking the surface to be connected, and 7.3 puts the factorisation u = ι ∘ f on "a ball in R(u)", which the section's own tripod Check refutes for balls other than those of the definition. There are three small corrections and no format note.

## Repairs of the first review

| id | state | the repaired passage |
|---|---|---|
| F01 | repaired | Summary 2: "Equality holds when f is weakly conformal and, if E(f) is finite, only then." 3.2, third Check, separates the two directions; the fourth Check is the negative control (2x, y) on ℂ. |
| C01 | repaired | 1.3, last Check: "the leaf space of the lifted horizontal foliation of Φ … p is locally 2 Im w". |
| C02 | repaired | 5.2, last Check: "A list that omits the eigenvalue 0 … would give ind_S = 0 for the disc. The count includes σ_0 = 0". |
| C03 | repaired | 7.2: "a continuous single-valued 1-form α"; "Extended by 0 over Z, v is a section of T*M/±1 over all of M". 7.3: "π*v = ∇u on R(u) for v extended by 0 over its zero locus". |
| C04 | repaired | 3.1: "PW26 §3.2, the display after (3.1), p. 18"; "The function Hopf(X, Y) of PW26 §3.2". |
| C05 | repaired | 7.2 *Needs* and the Dependencies of Layer 7: "RiemannianGeometry R4.6"; 1.2 now cites HopfRinow Layer 2 and R4.6 for the comparison with HWZ26. |
| C06 | repaired | 7.3: "HWZ26 uses the one symbol |∇u| for the square root of its density (16) and for the norm of the two-valued form". |
| N01 | repaired | 2.3 and the contracts cite "CATZeroSpaces §6.4", with the inequality written out; the time-bound sentence is gone. |
| N02 | repaired | 4.1: the flat-circle Check, Q_u(v) = ∫|dw|². |
| N03 | repaired | 1.2, last Check: the open unit disc, Ω_ε = {|x| < 1 − ε}. |

## C01 — Remark 5.13 of HWZ26 is on p. 19

7.3 (line 943) gives "HWZ26 Remark 5.13 and Theorem 5.15, p. 20". Theorem 5.15 is on p. 20; Remark 5.13 stands before the page break, on p. 19 (HWZ26 line 864, the page marker for 20 is at line 899). Write "Remark 5.13, p. 19, and Theorem 5.15, p. 20".

## C02 — The annuli of DiffeomorphismGroupsOfThreeManifolds §5.2 are not instances of 3.3

The last sentence of the Downstream consumers (line 991) says the least-area annuli and tori of that section "are instances of 3.3". 3.3 is stated for a closed surface Σ (line 492), and the annuli of §5.2 are preimages of a geodesic line in a circle-fibred cover, which are not compact. Say that the tori are instances and the annuli a non-compact analogue, or drop "annuli".

## C03 — SS26 Remark 2.5 gives less than 3.4 cites it for

3.4 cites SS26 Remark 2.5 for "a nonconstant minimal map is a branched conformal immersion", which in 3.4 includes the normal form f*h = |z|^(2k) e^(2v)|dz|² with v smooth. The remark proves only that such a map is an immersion off a discrete set. The normal form follows in one line (∂f = z^k ψ with ψ(0) ≠ 0 holomorphic, so f*h = 2|ψ|²|z|^(2k)|dz|²), and saying so, or citing MinimalSurfaces §6.3b's branch order beside the remark, would make the citation exact.

## Questions for the author

- 4.2, last Check (line 642): on an arbitrary open Ω, does multiplying an element of V(u) ∩ W^(1,2)_0(Ω, ℝ^L) by cutoffs converge in W^(1,2)? I could verify the conclusion (equal indices) by another route, approximating by P_u applied to truncated C_c^∞ fields, along which Q_u converges by dominated convergence, but not the cutoff route without a Hardy inequality at ∂Ω.

## Verified sound

**Sources (sampled targets; 11 texts available, KS93 and Str85 uncertified).** Found at the locator, with the hypotheses as the README states them:

- 1.1: KS24 §2, p. 11 (KS24 line 478); SS26 §2.2, p. 11 (line 503); JLS25 (1.1), p. 1 (line 33).
- 1.2: HWZ26 §5.1, pp. 16–17 (lines 713–750): locally L², (16) with 1/(ω_(n−1)ε^(n−1)), Theorem 1.10 of KS93 as quoted there, Lipschitz fields.
- 2.1: KS24 (2.1) with Δ = d*d (lines 481–487); Wen16 (3.6), p. 28 (line 1162); JLS25 p. 2 (line 54).
- 2.2: KS24 p. 11 (lines 512–513); SS26 Definition 2.3 (line 487); Wen16 Definition 3.10, p. 28 (line 1166).
- 2.3: HWZ26 p. 17 (lines 751–754) and p. 22 (lines 1064–1065); PW26 §3.3, pp. 18–19 (lines 823–848); DDW98 Theorem 3.1, p. 6 (line 182). KS93 §2.2 not read.
- 3.1: PW26 §3.2, p. 18 (lines 799–806); SS26 p. 11 (lines 488–489).
- 3.3: SS26 §1.1, pp. 2–3 (lines 80–96): E_ρ(S) as the energy of the harmonic map, as the README says.
- 3.4: SS26 Definition 2.4 and Remark 2.5 (lines 492, 510–513); KS24b §2.3, p. 15 (lines 645–651).
- 4.1, 4.2, 4.3: KS24 (2.2), (2.3), V(u), ind_E, the display without "max", stable, locally stable, pp. 11–12 (lines 489–532).
- 5.1: KS24 Definition 4.17, p. 48 (lines 2332–2333); KS24b §2.4, p. 16 (lines 687–692).
- 5.2: KS24 Definition 4.8, p. 41 (line 1978); Definition 4.17, pp. 48–49 (lines 2340–2349: ind_S(u) = m iff σ_(m−1) < σ_m = 1); KS24b §2.3, p. 14 (lines 628–631).
- 7.1: HWZ26 (5), p. 7 (line 317); TW20 p. 1 (lines 19–25).
- 7.3: HWZ26 Definition 5.3, p. 17 (lines 772–779); Theorem 5.15, p. 20 (line 969, with the hypotheses of §5.3, lines 961–964); Theorem 5.19 (3)–(4), p. 22 (lines 1027–1028); GS92 definition and Theorem 6.4, printed p. 225 (lines 2147–2155). Remark 5.13: C01.

The author flagged no locator as unverified beyond the two uncertified works.

**Adversarial table** (sampled targets, the four statements of the Summary, the passages the repairs changed, the planned supplier section).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary 1 / 2.1 | id of Sⁿ; u = x² on ℝ; KS24 (2.1) | Δx = −nx, ǀduǀ² = n, τ = 0; τ = 2, d*∇du = −2; Δ⁺u + ⟨II, du*du⟩ = 0 is Δ_g u − tr II(du, du) = 0 | agree | none |
| 2.2 weak equation | sphere, II = −⟨X,Y⟩y; x/ǀxǀ on B³ | ∫⟨du,dφ⟩ = ∫ǀduǀ²⟨u,φ⟩; ǀduǀ² = 2/r², ∫ = 8π, Δ(x/r) = −2x/r³ | agree | none |
| 2.3 interval Check | [s,t] in a geodesic space; great-circle arc longer than π | minimizers satisfy d(u(s),u(t)) = cǀs − tǀ for all s, t; the arc has τ = 0 and is not minimizing | agree | none |
| 2.3 u = ι ∘ f | I = [0, ∞), competitor g real-valued | projection of ℝ onto I is 1-Lipschitz, so f minimizes among all real competitors | agree | none |
| CATZeroSpaces §6.4 | points z, m, x, y with m a midpoint; a ≥ b | four-point gives d(z,m) ≤ max(a,b) − c/2; a − c/2 ≥ 0 since a ≥ (a+b)/2 ≥ c/2; (a − c/2)² ≤ (a²+b²)/2 − c²/4 ⟺ (a − c)² ≤ b²; holds for pseudometrics | true; matches the class field `dist_sq_le_of_dist_eq_half` | none |
| 1.2 constant | C¹ map; n = 1; L-Lipschitz | c_n·ω_(n−1)ǀduǀ²/n = ǀduǀ²; c_1 = ½ = 1/ω_0; e_ε ≤ nL² | agree | none |
| 1.2 `toSphere` | total mass | n·vol(Bⁿ) = ω_(n−1); c_n σ_x = toSphere/vol(Bⁿ) | agree | none |
| 1.3 leaf space (repaired) | Φ = dw², p = 2 Im w | ǀdpǀ² = 4, E_ρ = ½·4·‖Φ‖ = 2‖Φ‖; PW26 (3.4) reads 2‖Φ‖ on Hor(Φ) | agree | none |
| 3.1 | f = (ax, by); z + ½z̄ = (3x/2, y/2); v ↦ Jv | ¼(a² − b²); ½ and ¼(9/4 − 1/4) = ½; Φ(Jv) = −Φ(v) | agree | none |
| Summary 2 / 3.2 (repaired) | (2x, y) on the square and on ℂ; (a,b,c) = (4,1,0), (1,1,1) | e² − 4ǀφǀ² = ab − c²; Area 2 < E = 5/2; on ℂ both ∞ with Φ = ¾dz²; √0 < 1 | repaired text holds on all | none |
| 3.3 | T² ⊂ T³; trivial ρ, N = ℝ; competitor classes | degree-1 projection gives area ≥ area(T²); E_ρ(S) = 0; inf Area ≤ inf E_ρ since J ≤ e | agree | none |
| 3.4 | z^d; (z², z³); id ⊔ constant on two discs | d²ǀzǀ^(2(d−1)); ǀzǀ²(4 + 9ǀzǀ²); nonconstant, minimal, df = 0 on an open set | false without connectedness | R01 |
| 4.1 | S^k; equator, v = e₃; flat circle (repaired), w = cos θ | π(u + tv) = u + tv − (t²/2)ǀvǀ²u; Q = −2π; ǀdvǀ² = ǀdwǀ² + w²ǀjǀ², Q = ∫ǀdwǀ² | agree | none |
| 4.2 | id of S²; constants | Q = ∫(ǀdαǀ² + ǀδαǀ² − 2ǀαǀ²) ≥ 0, kernel 3 + 3 = 6; Q = ∫ǀdvǀ² | agree | question on the last Check |
| 4.3 | u on an interval; x/ǀxǀ on B³ | d/dt E(u ∘ Φ_t) = ½∫u′²X′ = −(integral of the definition); S = x̂x̂ᵀ/r², divergence (3 + 1 − 4)x_i/r⁴ = 0, flux ε⁻²·ε²∫x̂ = 0 | agree | none |
| Summary 4 / 5.1 | constant in S^k; id of the disc; nonconstant u | u⁻¹(S^k) = M ≠ ∂M; ∂_ν x = x; Δǀuǀ² = 2ǀduǀ², Hopf lemma gives λ = ⟨∂_ν u, u⟩ > 0, ǀ∂_ν uǀ = λ; ∫ǀduǀ² = ∫_∂ λ | agree | none |
| 5.2 | id of Sⁿ; disc; closed surface | −n, 0 (n+1 times), n+2; Steklov 0,1,1,2,2, one below 1; Rayleigh quotient of g_u below 2 iff ∫(ǀdfǀ² − ǀduǀ²f²) < 0 | agree with KS24 Definition 4.17 and KS24b | none |
| 7.1 | ±(Re √z, Im √z); [a], [b] | ǀvǀ = ǀzǀ^(1/2), holonomy −1; d = 0 iff b = ±a | agree | none |
| 7.2 (repaired) | ±d Re z^(3/2) on ℂ × ℝ; ±dy on the Klein bottle; ±α on compact M | ǀvǀ² = (9/4)ǀzǀ, ball integral ≤ 3πr⁴; glide sends dy to −dy, no continuous α; ∫_(B_r)ǀαǀ² ≤ C r^(n+2) | agree | none |
| Summary 3 / 7.3 | tripod; disc of centre 1, radius 0.95; n = 1, 2, 3 | Re z^(3/2) = 0 on the three rays, ǀ∇uǀ² = ǀzǀ; the disc lies in R(u) and meets three prongs; HWZ26 density ǀdfǀ²/n | factorisation false on that disc | R02 |

**Supplier citations of the passages the repairs changed** (each opened on main now).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | Completed/HopfRinow Layer 1, Layer 2 | yes | yes | exponential map; normal neighbourhoods and the Gauss lemma |
| 1.2, 7.2 | RiemannianGeometry R4.6 | yes | yes | injectivity radius |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 2.3 | CATZeroSpaces §1.1, §3.3 | yes | yes | CN midpoint form; nearest-point projection |
| 2.3 | CATZeroSpaces §6.4 | no | stated in the contract | the planned addition: Layer 6 ends at 6.3 and the supplier names no 6.4, so the id is free |
| 2.3, 7.3 | ContinuumRandomTrees §1.1, §1.3 | yes | yes | real trees; the four-point condition |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4; TeichmullerGeometry §0.1, §0.4, §4.5 | yes | yes | |
| 3.2 | SobolevMapsBetweenManifolds §10.1, §10.4; DifferentialGeometry 12.4 | yes | yes | |
| 4.1 | RiemannianGeometry R3, R5a; SobolevMapsBetweenManifolds §9.2, §10.1 | yes | yes | |
| 5.2 | RiemannianGeometry R5c, R5e | yes | yes | R5e: weights ρ > 0, variational σ_j for j ≥ 0 |

The remaining citations were resolved again by heading: SobolevMapsBetweenManifolds §4.1, §4.8, §5.1, §5.4; RiemannianGeometry/Surfaces §5.1; MinimalSurfaces §6.3b–d; TeichmullerGeometry §1.2; Poincare3D §9.2, §9.5; PDE §3.2; SingularRicciFlows §5.1; DifferentialGeometry 12.3–12.5 (12.5's outward unit normal, boundary measure and divergence theorem are what R5e itself consumes).

**Library declarations.** All 43 backticked names exist at the pins. Opened: `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`; a pseudometric geodesic space with the CN inequality at every midpoint), `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae` and `TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff` (`TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`; no finiteness hypothesis, `ℝ≥0∞`-valued, as 3.2 says), `TauCeti.mapDirichletEnergyDensity` (half the squared Frobenius norm), `TauCeti.UniversalCover.deckFundamentalGroupEquiv_symm_op` (sends `op g` to `loopDeck g⁻¹`, as the Conventions say), `CovariantDerivative.pullback` (`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongMap/Pullback.lean`).

**Duplication and ownership.** Searched main and the 317 open heads for the tension field, Hopf differential, Korevaar–Schoen energy, weakly harmonic maps into manifolds, the heat flow, free-boundary harmonic maps and ℤ/2 harmonic 1-forms: no roadmap defines them (the hits for "weakly harmonic" are scalar, PDE §3.1 and its users). The pinned Tau Ceti and Mathlib have none of them. The planned CATZeroSpaces section is a remark in the Examples of that roadmap's Layer 1, marked there as not a target; no open pull request or board package adds a unit to its Layer 6.

Overlap check: read MinimalSurfaces, Surfaces, RiemannianGeometry (main) and PositiveMass, Varifolds, Yamabe, ManifoldOptimization (open, by search); shared object: branched minimal immersions, owner MinimalSurfaces §6.3b for m ≥ 3 and Poincare3D §9.5 for spheres in surfaces, both cited by 3.4, which owns the remaining cases.

**Supplier order.** Output of the dependency check:

    candidate: HarmonicMapsDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 36 roadmaps, 140 edges, 0 problem(s)

No UPWARD or CYCLE line. The eleven supplier roadmaps are on main. HigherTeichmullerTheoryDictionary and DiffeomorphismGroupsOfThreeManifolds are named only as possible consumers.

**Organisation, residue.** The layers follow the dependency lines; none is named after a source's section. No machine path, pull-request number, gap token or LaTeX delimiter in the README.

**Elaboration.** Not available in this lane, and a design has no `Suggested.lean`: the one-tactic probe and the `#check` comparison do not apply.

Downstream use: HWZ26 Theorem 5.15, 7 clauses: universal cover and π₁-action → 1.3; ℝ-tree with isometric action → ContinuumRandomTrees §1.1 and 1.3; equivariant harmonic map → 2.3; R(u) and ∇u → 7.3 (after R02); ℤ/2 harmonic 1-form on M → 7.2; pull-back π*v → 7.1; v on the part of R(u) over Z → 7.2, extension by 0.

Downstream use: KS24 Theorem 1.1, 6 clauses: closed N ⊂ ℝ^L → Conventions; no stable minimal two-spheres → 3.4 and MinimalSurfaces §6.3c–d; π_ℓ(N) ≠ 0 → Mathlib `HomotopyGroup`; stationary harmonic map → 2.2 and 4.3; ind_E(u) ≤ ℓ + 1 → 4.2; dimension of the singular set → Mathlib `dimH`.

Downstream use: SS26 Theorem B, 4 clauses: ρ-equivariant map → 1.3; minimal map → 3.4; area → 3.2; index for area → MinimalSurfaces §6.3c–d.

Source independence: 15 passages compared with 10 sources, none shared; largest share HWZ26, 23 of 102 locators; contents compared with HWZ26: independent (its §3 feeds 7.2 and its §5 feeds 1.2, 2.3 and 7.3, in another order and split).

Research link: The targets are the vocabulary of Karpukhin–Stern (2024) on harmonic maps and eigenvalue optimisation, Sagman–Smillie (2026) on unstable minimal surfaces, He–Wentworth–Zhang (2026) on ℤ/2 harmonic 1-forms, Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025); it rests on the README's consumer list and those texts.

## Not verifiable

- KS93 (Theorem 1.10, §2.2) and Str85 (Theorem 4.1): uncertified, no text; the README states their content from HWZ26 and JLS25.
- PW26: the extraction is OCR; (3.4) reads as E = 2‖Φ‖ and I relied on that reading.
- 6.1 and 6.2 are outside this round's sample: their locators (JLS25 §2.2.1, JL22 (1.2)) rest on the first round's rows; I recomputed their Checks (rQ_r = k sin Q, energy 4πk, decay r^(−k−2)) but did not reopen those pages.

## Source issues

- **Error** in HWZ26 at (16), p. 16: the approximate density is normalised by the area of the unit sphere, giving ǀdfǀ²/n for u = ι ∘ f; it should carry the factor n for ǀ∇uǀ to be the norm of ∇u = ±df used in §5.3; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 16: the supremum is over test functions on M; it should be over test functions on Ω; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17: harmonic maps are introduced for maps into ℝ; it should be maps into X; affects nothing.
- **Misprint** in KS24 at §2, p. 12: the display for the index on a domain is a set of dimensions; it should be the maximum of that set; affects nothing.
- **Misprint** in KS24 at §2, p. 11: sections of the pull-back bundle are required to lie in the tangent space at du(x); it should be at u(x); affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "45da253e37188e29e0350fc49dad4de258d4ee58", "job": "REV-DESIGN-HarmonicMapsDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
