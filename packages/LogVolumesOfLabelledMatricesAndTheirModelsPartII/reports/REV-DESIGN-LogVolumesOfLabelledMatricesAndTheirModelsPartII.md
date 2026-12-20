<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40059#issuecomment-7881455413 -->
Review (claude) of 0ee05b2

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation, log volumes of matrices). All four headlines and the central notions (realisation, window of a label, step lattice, step) are carried only by LSABC26, a GitHub repository (2026, unrefereed; four files read at its commit). It is a rewriting of the Alpöge et al. release, not that repository; 814 cached files of the release show none of these notions, so decision 1 is not applied. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 23 passages compared with 1 source (the 15 locator lines with their statements and routes, and 8 further passages: the Summary, the convention on the direction of π, the routes of 9.2(a), 11.1, 11.2(c), 11.2(d), 12.3 and 13.4(b), against the docstrings and proof comments of Convexity.lean, Realization.lean and Steps.lean of LSABC26); no passage copied; one route (11.1(b)) shares two short statements of fact of 9 and 8 consecutive words (C02); largest share LSABC26, 15 of 15 locator lines; contents compared with the section headings and import order of those three files: independent (Layer 10 takes part of Realization.lean and adds 10.1, 10.3(c), 10.4(b); Layer 11 joins the frame section of Realization.lean with the first block of Steps.lean; the order 10 → 11 → 12 → 13 is forced by the needs of 11.2 (10.2), 12.1 (11.2), 13.1 (12.3) and 13.4 (13.3)).

**Research link:** the source uses the steps, their dimensions and the counts for homogeneous log volumes to build its Gaussian model, and orders with local coefficients and counts on step lattices for the lattices at the primes of its adelic model, towards its Lean proofs of abc-type statements (Sernau, with Alpöge et al., 2026, unrefereed). This rests on the docstrings of LSABC26 and the README's consumers; no published result is named.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release and not that release itself. The design is accepted: all 15 sections were recomputed, every source locator was read at its declaration, all 79 supplier citations resolve to sections that state what is used, and every Mathlib name exists at the pin; there is no finding. There are five small corrections and three format notes, none blocking. The first correction matters for scheduling: one supplier, LatticeSystemsAtAPlaceAndIntegralStructures, is a board design that is still under repair and is not yet in the merge order.

Source independence: 23 passages compared with 1 source (the 15 locator lines with their statements and routes, and 8 further passages: the Summary, the convention on the direction of π, the routes of 9.2(a), 11.1, 11.2(c), 11.2(d), 12.3 and 13.4(b), against the docstrings and proof comments of Convexity.lean, Realization.lean and Steps.lean of LSABC26); no passage copied; one route (11.1(b)) shares two short statements of fact of 9 and 8 consecutive words (C02); largest share LSABC26, 15 of 15 locator lines; contents compared with the section headings and import order of those three files: independent (Layer 10 takes part of Realization.lean and adds 10.1, 10.3(c), 10.4(b); Layer 11 joins the frame section of Realization.lean with the first block of Steps.lean; the order 10 → 11 → 12 → 13 is forced by the needs of 11.2 (10.2), 12.1 (11.2), 13.1 (12.3) and 13.4 (13.3)).

Research link: the source uses the steps, their dimensions and the counts for homogeneous log volumes to build its Gaussian model, and orders with local coefficients and counts on step lattices for the lattices at the primes of its adelic model, towards its Lean proofs of abc-type statements (Sernau, with Alpöge et al., 2026, unrefereed). This rests on the docstrings of LSABC26 and the README's consumers; no published result is named.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra and number theory (lattices with a modular valuation, log volumes of matrices). All four headlines and the central notions (realisation, window of a label, step lattice, step) are carried only by LSABC26, a GitHub repository (2026, unrefereed; four files read at its commit). It is a rewriting of the Alpöge et al. release, not that repository; 814 cached files of the release show none of these notions, so decision 1 is not applied. No refereed source is cited.

## C01 — The supplier LatticeSystemsAtAPlaceAndIntegralStructures is a design under repair and is not yet in the merge order, so 18 citations rest on sections that are not accepted.

Layers 10–13 cite its §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1, 3.2 and 4.1–4.3 (the needs lines at lines 151, 172, 258, 296, 334, 371, 396, 419 and 442). That roadmap is neither on main nor an open pull request; it is a design on the board (at 73da260) whose first review asked for changes. I read that design: all ten sections exist and state what is used here (the table below), and the three findings of its review concern its 6.5(c), the wording of glosses and Checks in its 2.1, 3.1 and 5.3, and one Check of 3.1; none changes a statement cited here. Its own suppliers are all early in the order, so it will stand before this roadmap and the edge is not upward. Restating its Layers 1–4 here would create a second owner, so citing is right.

Nothing in the README needs to change for this. What must happen: the supplier's design is accepted and inserted in the merge order before this roadmap is ported, the merge-order paragraph of this roadmap names it, and the ten citations are resolved again at the package stage against the supplier's repaired text. One detail for the supplier's side: its consumer line lists §§3.3 and 3.4 for this roadmap, which uses §3.2 instead.

## C02 — The route of 11.1(b) keeps two sentences of the source's proof comments.

In the route of 11.1(b), line 230, "A linear function less a convex one is concave" is word for word a comment of the source (LSABC26, Realization.lean, in the proof of inf_le_inf_sup_inf_of_mem_segment; LSABC26 line 246; 9 consecutive words), and "is the sum of the four shifts less" is shared with the comment before it (LSABC26 line 239; 8 consecutive words), in the same order of clauses. Each is a short statement of fact, which the mathematics largely forces, so this is no finding; but the roadmap is published under the project's licence and the sentences are easily made its own. For instance: "By (P6) of DimensionModulesAndDefinableSubspaces §1.1, val of this meet equals β_0 + β_1 + β_2 + β_3 − val(c·U[a_0] + U[a_1] × U[a_2] × U[a_3]), where β_i is the shift of a_i. The subtracted term is convex by 10.1(c) with κ = 1 and ρ = 3 and the sum of shifts is linear, so the difference is concave (Mathlib `LinearMap.concaveOn`, `ConcaveOn.sub`), and 9.2(b) applies."

## C03 — The Words list fixes "lattice" as a subspace of the calculus of a realisation, but Layer 9 uses it in the order-theoretic sense.

The Conventions say (line 34) that a lattice "is a subspace of the calculus C of a realisation … it is not a lattice in a vector space or a lattice chain", and that the words keep the meaning fixed there. Layer 9 (lines 18 and 46, and the Summary's second headline) then takes "a lattice L" with joins and meets and a positive valuation, where no realisation exists yet. A reader who applies the Words list to Layer 9 is misled. Add to that bullet: "In Layer 9, and in the phrase 'the lattice of subspaces', a lattice is an ordered set with binary joins and meets (Mathlib `Lattice`)."

## C04 — The needs line of 13.3 omits 11.2, whose windows of labels its route uses.

The route of 13.3(b), line 414, writes win_(0,n)(∏_i U(t·p_i)) = ∏_i win_n(t·p_i) and lets these tend to ∏_i Σ_n(p_i); win_n(t·p_i) is the window of a label, defined in 11.2. Line 419 lists §§10.3, 12.1 and 13.1 only, so 11.2 is reached only through 12.1. Add 11.2 to the needs line of 13.3 and to the sentence on 13.3 in the Dependencies of Layer 13 (line 455); no cycle arises, as 11.2 needs nothing from Layer 13.

## C05 — Three sentences give material to roadmaps that do not exist.

"Outside this roadmap" (lines 490–491) says that the Gaussian model and the lattices at the primes of the adelic model "belong to later parts of this family", and that reduction modulo π^n and the local pairing "belong to the part of LatticeSystemsAtAPlaceAndIntegralStructures that its scope names"; "Downstream consumers" (lines 459–460) says that later parts "use" 13.1, 13.2, 13.4 and 10.4(c). No such part is on main, in an open pull request or on the board (the supplier's own scope calls its second part a subject, not a roadmap). Say that these are outside this roadmap and planned, and, in the consumers, that a later part "would use" the named sections. The locators into LSABC26 can stay.

## N01 — Eight Checks narrate the author's computation ("Verified with exact rationals on 3000 random instances", "Verified on 400 random integer matrices", "152,960 cases", "Recomputed for …"; lines 81, 176, 177, 200, 303, 400, 446, 447). The Checks stand without these clauses.

## N02 — Some letters carry two meanings within a section: in the route of 11.2(c), b is both an endpoint of the segment and the b of 11.1; S is the monoid of symmetries, a subspace in 13.1(a) and a set of indices in the Checks of 13.3 and 13.4; Σ(p) stands beside sums Σ_j. Another letter in each place would help.

## N03 — The convention on sources (line 40) says the source's name "step lattice" is not used for declarations here, while Layer 12 is titled "Step lattices" and uses the term throughout; say that the term is kept and only the declaration names differ. The convention on formal statements (line 42) plans to restate the suppliers' definitions with identical bodies: the headlines 12.3, 13.2 and 13.4 need rays and the module of rays, whose operations are limits, so the package should expect to name some headlines in the module docstring as not statable rather than restate a long chain.

## Questions for the author

- 10.1 keeps the clause val Φ(c, φ)X = val X + #ι·c in the definition of a realisation although 10.1(a) proves it from the others. Is it kept only so that the base's existence statement is literally a realisation? If so, one sentence saying that would stop an implementer from treating it as an independent axiom.

## Verified sound

**Sources (step 2).** All 15 sampled targets (the whole roadmap) were checked against the three files of LSABC26 at the named declarations; no locator was flagged by the author as unverified.

- 9.1: Convexity.lean, sup_inf_sup_le_of_concaveOn_of_convexOn (LSABC26 lines 38–56), hypotheses concave/convex as stated; the source states ≤, the README the equality, which its route proves.
- 9.2: sup_inf_sup_le_of_convexOn and inf_le_inf_sup_inf_of_concaveOn (lines 61–91), for val∘u linear; "affine is this roadmap's" is accurate.
- 10.1: Realization.lean, val_box, val_bordered, lattice_mono, val_lattice, continuous_lattice, convexOn_val_mapSup (lines 127–157, 188–196).
- 10.2: placeModule, twist_lattice, ball_eq_lattice, action, action_lattice, val_lattice_sup_ball (lines 80–146); the last is for integer φ, as the README says.
- 10.3: conditions_ball, conditions_inf_box (lines 159–174).
- 10.4: smul_mem_hom (lines 251–256), one direction, e ∈ ℕ, as the README says.
- 11.1: sup_inf_sup_le_of_mem_segment, inf_le_inf_sup_inf_of_mem_segment (lines 198–247).
- 11.2: Steps.lean, layers, layer_mem_uIcc, layers_zero, monotone_layers, antitone_layers (lines 64–112).
- 12.1: stepLattice, tendsto_layers, stepLattice_smul, stepLattice_le, le_stepLattice (lines 114–150).
- 12.2: stepLattice_add_mem_uIcc (lines 152–168), for c = a + b.
- 12.3: isRay_stepLattice (lines 170–196).
- 13.1: step, monotone_step, le_step, step_smul, step_add_mem_uIcc (lines 200–234); step(0) = ⊤ is inside one_le_dim_step_add_dim_step (line 245).
- 13.2: one_le_dim_step_add_dim_step, dim_step_le, pairLogVolume_sub_le (lines 240–278).
- 13.3: tendsto_conditions (lines 284–309), with the hypothesis B_n(ρ) ≤ D.
- 13.4: conditions_ball_smul, conditions_mul_depth, conditions_eq_mul (lines 311–371); the source's GaussianLogVolume has homogeneity and the two tail bounds (LogVolume/Basic.lean, the structure GaussianLogVolume), and its proofs here use homogeneity only, as the README says.

**Adversarial pass (step 3).** Values computed by hand, and by an exact-arithmetic script where a count is given.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 | route with r = θp + θ′q; L = ℝ, u = abs, p = −1, q = 1, r = 0; ℝ² with u(a) = (a, −a); 5000 random diagonal instances | val X + val Y ≤ val(u(p) ⊔ u(q)) + val u(r) and val(X ⊔ Y) ≥ val(u(p) ⊔ u(q)), so val(X ⊓ Y) ≤ val u(r); abs: 1 ≠ 0; diagonal: (0,1) ⊓ (1,0) = (0,0) = u(0); random: 0 failures | true; concavity needed | none |
| 9.2(a) | route at the point (b − r, 0, b − r, 0) with w = (a, a, a, a); ℓ = (a, −a), p = −1, q = 1, r = 0, b = 2; u = abs, b = 0 | F(t·w) = t·h(a), so val w(a) = val w(0) + h(a); (2,1) ⊓ (2,−1) = (2,−1) < (2,0); abs: 1 ≤ 0 false | true; inclusion strict; affinity needed | none |
| 9.2(b) | same instance; order dual with −val | (0,−2) < (−1,−2) ⊔ (1,−2) = (1,−2); 5000 random: 0 failures | true | none |
| 10.1 definition, (a) | κ = ∅; Φ(1, 1)o; sign variant; zero ring | f(1_ρ renumbered, q) = Σγ_j by (V1) both ways and (C1); val U(zero, 1) = 1 = val o + 1, variant gives −1; no convex log volume over the zero ring (base §6.1(b)) | true; sign of Φ pinned; value clause redundant via exactness against o^ι | none |
| 10.1(b), (e) | p = q; (x, β), (x, γ); J₀, Δ_ℓ | 2β − 2β = 0; 2·max(β, γ) − β − γ = abs(β − γ); pair = max(β, r), so d(U(x, β), U(zero, β)) = 0 | true | none |
| 10.1(c), (d) | κ = 3, ρ = 1 with one g; β ≤ γ | f([v ∣ 1], ·) at frames, [v ∣ 1] surjective, (C3) allows a family (g_i); join = U(zero, max), Φ(c, φ)U(zero, β) = U(φ(zero), β + c) = U(zero, β + c) | true | none |
| 10.2 (A3)–(A5), (a)–(c) | s = 0, ±1; Φ(c, ψ) with c ≠ 0 | π⁰ = Φ(0, 1) = id; π¹o = U(zero, −1) ≤ o; val U(zero, −s)^ι = −s·#ι; (0, ψ)(−s, 1) = (−s, ψ) = (−s, 1)(0, ψ); Φ(c, ψ)o has value c ≠ 0 | true | none |
| direction of π | π¹o; opposite choice | val −1; opposite gives U(zero, 1) of value 1 > val o, against (A4) | pinned | none |
| 10.3(a), J₀ | bases of [v ∣ 1] with labels 0 and −n | max = −n·(#ρ − rank v), plus n·#ρ gives n·rank v | true | none |
| 10.3(a), Δ_ℓ | ℓ = 2, 3; v with at most 2 rows and 2 columns, entries −2…3, d_j ≤ 2 | 24,228 cases: ℓ^(Δ_ℓ + Σd) equals a direct count of the image | true | none |
| 10.3(b), (c) | Δ_2, X = o, p = (zero, −1), v = (1), q = (zero, −3) | left −1 + 3 = 2; right (−1 + 4) − (0 + 1) = 2 (minors of rows (1 1 0), (1 0 1): −1, −3, −4); in (c) the Σβ_i cancel | true | none |
| 10.4(a) | Δ_ℓ, a ≠ 0; unit; e ≤ 0; J₀ | max(−ord a, −e) = −e iff ord a ≥ e; unit: value ≥ 0 > −e; e ≤ 0: always; J₀: only a = 0 for e > 0 | true both ways | none |
| 10.4(b) | Δ_2: I_(1/2) = 2ℤ, I_1 = 2ℤ; route through Φ(−e, 1) | I_(1/2)·I_(1/2) = 4ℤ ⊊ 2ℤ; Φ(−e, 1) sends hom(o, U(zero, −e′)) into hom(U(zero, −e), U(zero, −e − e′)) | true; strict possible | none |
| 10.4(c) | e = 0; (O) of base §7.1 | 𝔭⁰ = 𝓞_K maps o into o; (O) gives order ≥ e over A_𝔭 | true | none |
| 11.1 | b = r; J₀ chain; (b) by (P6) | equality at b = r; min(max(β_b, β_p), max(β_b, β_q)) ≤ max(β_b, β_r); value of the meet = Σβ_i − convex | true | C02 (wording) |
| 11.2(a)–(d) | (zero, β), β ≥ 0, −n ≤ β < 0, β < −n; a = (0,0), b = (0,−1), c = (0,−2), n = 2 | value max(min(β, 0), −n) = max(β, −n) − max(β, 0) in all three ranges; B_1 ≰ B_2 off the segment; (d): win(t·p) = win(0) ⊓ win(t·p) ≤ win(s·p) | true | none |
| 12.1 | p = (zero, −1/2), n = 1; β at 0; c > 0 | win_1 value −1/2, Σ_1 value −1; balls for β < 0, o for β ≥ 0; {tc} = ℝ≥0 | true; right-continuous only | none |
| 12.2 | s = s′ = 0; a = (0, 1), b = (0, −1) | Σ(0) = o ≰ B_1; o for s ≥ s′, balls for s < s′ | true; s + s′ > 0 needed | none |
| 12.3 | D_(s,l) on win(y, γ); win(zero, −1/2) | win_(s,n)(win_(0,s+n+l)(U)) = win_(s,n)(U) = win_n(y, γ + s); tα + s ≤ tβ for t ≥ s/(β − α); window values −1/2 ≠ −n/2 | true | none |
| 13.1(b), (d) | β = 0, β = −1/4; depthwise bounds | o for every t; B_n once t ≥ 4n; ray meet ≤ depthwise meet ≤ step(c) ≤ depthwise join ≤ ray join | true | none |
| 13.2(a)–(d) | J₀, β ∈ (1/4)ℤ, abs(β) ≤ 3, n ≤ 5 | 1 ≤ [β ≥ 0] + [β ≤ 0]; [β ≥ 0] ≤ max(β + 1, 0); max(β, 0) − max(β, −n) ≤ n·[β < 0], equality for β ≤ −n; β = 0: 1 > 0 without the shift | true | none |
| 13.3(b) | J₀, v = (1), p = (zero, −1), n = 1, D = B_2 | counts max(−t, −2) + 2 → 0, count on B_1 is 1 | true; B_n(ρ) ≤ D needed | C04 (needs line) |
| 13.4(a), (b) | J₀; Δ_ℓ, v = (ℓ), ℓ = 2, 3, 5, n ≤ 5; n = 0 | N(n) = n·rank v_S; Δ_ℓ: N(n) = n − 1 (0, 1, 2, 3, 4), and 1 against 2·0 in (a); N(0) = 0 | true under (H); fails without | none |

Context: Layers 10–13 open with "(C, U, Φ) is a realisation of f"; Layer 9 with its lattice and valuation; 13.3(c) stands under the hypothesis B_n(ρ) ≤ D of its section. Vacuity: realisations exist for J₀ and Δ_ℓ (base §§8.1 and 8.3). Definitions: the realisation is pinned by the value formula (which gives val U(x, β) = β) and the sign Check of Φ; the window by the Check that the cut by o matters; the step by the Check that the limit differs from the window.

**Duplication audit (step 4).** The pinned Tau Ceti has no positive valuation on a lattice, no calculus of subspaces, no lattice system and no log volume (searched by object). The nineteen Mathlib names of the contracts exist at the pin in the files named (`ConvexOn`, `ConcaveOn`, `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `LinearMap.concaveOn`, `ConcaveOn.sub`, `neg_convexOn_iff` in Analysis/Convex/Function.lean; `segment`; `OrderDual`; `NNReal`; `Filter.atTop`; `Filter.Tendsto.eventually_ge_atTop`; `Filter.Tendsto.const_mul_atTop`; `le_of_tendsto_of_tendsto` and its primed form; `tendsto_nhds_unique`; `tendsto_pi_nhds`; `Matrix.fromCols`, `Matrix.fromRows`), and `Order.Frame` exists. On main and in the open roadmap pull requests, "convex log volume", "lattice system at a place" and "module of rays" occur nowhere; "step lattice" occurs only for other objects (lattices of integral forms on a Shimura variety). The neighbours named in the Scope were opened: GaussianModelsFromPlanarPricesPartII §1.1 (steps St(γ, c, b) of rays of a tag functional), EntropyProfilesAndGaussianModelsPartII, Conventions (steps (F x)_a), ReductiveGroupsPartII (periodic lattice chains): other objects, as the README says. 10.1(b) and (c) repeat the base's §§8.1(b), (c) and 8.2 for every realisation, and the Scope says so in one clause. The base and the supplier of C01 both assign the lattice system of a convex log volume and the steps of labels to this roadmap. No overlap facts: no other pull request changes this roadmap, and no cited id is dropped or defined only by a revision.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals (and ArakelovDegreesOnArithmeticGaussianGeometries, GaussianModelsFromPlanarPricesPartII); nothing shared.

**Supplier-order audit (step 5).** Dependency check:

    candidate: LogVolumesOfLabelledMatricesAndTheirModelsPartII is not in the merge order yet; checked as if placed after LogVolumesOfLabelledMatricesAndTheirModels (the intake inserts it when its design is accepted)
    depcheck: 53 roadmaps, 183 edges, 0 problem(s)

No UPWARD or CYCLE line. The check does not see the edge to LatticeSystemsAtAPlaceAndIntegralStructures (C01).

Section check: 79 lines, all of the form `UNRESOLVED: … <Supplier> §x.y: no roadmap has that name`, and the closing line `sections: 79 finding(s) against 0401df7e7380`. By supplier: DimensionModulesAndDefinableSubspaces 28, LogVolumesOfLabelledMatricesAndTheirModels 23, LatticeSystemsAtAPlaceAndIntegralStructures 18, ContinuousRankLatticesAndFiltrationsPartIII 9, DimensionModulesAndDefinableSubspacesPartII 1. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. None of the five suppliers is on main (three are accepted board designs in the merge order, one is an open pull request, one is the design of C01), so the check cannot resolve them; I resolved all 79 by hand:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a) comparable elements of equal value are equal |
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.2 | yes | yes | (b), for a convex function on any real vector space |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (c) order dual with k − val |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a) symmetries fix zero |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, order, actions |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | convexity in the labels for a family (g_i) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.1 | yes | yes | (C1), (C3), (b); J₀ and Δ_ℓ in its Checks |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | (a), (b): strict, complete, monotone, value formula |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | Φ with (a), (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | completeness in every arity |
| 10.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strict calculi |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) ⊔ = 1A + B, (b) empty arity |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (b) 0A + B = B |
| 10.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a), (c); the formula 2·val(A ⊔ B) − val A − val B follows from both |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b) lax maps keep boxes |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps, (a), (c) |
| 10.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1) with a permutation matrix, both ways |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.1 | yes (C01) | yes | (A1)–(A5) as the README names them |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes (C01) | yes | (a) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.4 | yes (C01) | yes | symmetries, (a) submonoid |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a) |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | ψ·(x, β) |
| 10.2 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c) powers as boxes |
| 10.2 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps |
| 10.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes (C01) | yes | cond and (c), in every strict calculus |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (d) box over ι ⊔ κ |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | orders, (b) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §7.1 | yes | yes | (O), local coefficients |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | existence |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | existence |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | hom a submodule, (P2), (a) |
| 10.4 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness |
| 10.4 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (a) |
| 10.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) exact maps are lax |
| 11.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | frames |
| 11.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P6) |
| 11.1 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | points |
| 11.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | boxes |
| 11.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) |
| 11.2 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (C01) | yes | (a), (b), (c), (d) |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | dilations of labels |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) |
| 12.1 | LatticeSystemsAtAPlaceAndIntegralStructures §3.2 | yes (C01) | yes | any nonempty directed preorder, decreasing case |
| 12.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) val 1-Lipschitz |
| 12.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (c) |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (c) closed order, for a metric |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e) |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) |
| 12.2 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (c) |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e) |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (C01) | yes | (f), with s + n ≤ m |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §3.1 | yes (C01) | yes | depth shifts, rays, (a) |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (c) |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (C01) | yes | (g) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes (C01) | yes | (b), (c); its Checks on joins and meets of rays exist |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.3 | yes (C01) | yes | action of symmetries |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | (a) |
| 13.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (b) isometry |
| 13.2 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes (C01) | yes | (a), (b) |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | (a) |
| 13.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a), applied to the dimension module Rays(P) |
| 13.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes | yes | (b), needs ⊥ with value 0 |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes (C01) | yes | (c) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes (C01) | yes | (c) lax |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes (C01) | yes | cond |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes (C01) | yes | (b) A ↦ A_n lax |
| 13.3 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) |
| 13.3 | DimensionModulesAndDefinableSubspaces §4.4 | yes | yes | (b) |
| 13.3 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b) |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes (C01) | yes | (b) |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.2 | yes (C01) | yes | growth rate |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §3.1 | yes | yes | (c); c·zero = zero follows from c·x_ξ = x_(cξ) |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | dilations |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.4 | yes | yes | (H) |
| 13.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | (b) images with ⊥ |

"yes (C01)" means: found in the board's design of that roadmap, which is not accepted yet. The other board suppliers were read in their accepted designs, and ContinuousRankLatticesAndFiltrationsPartIII at the head of its open pull request. No gap, no "must provide" line, no supplier addition; the plan's list of gaps is empty.

**Completeness (step 6).** Every section has its hypotheses, a locator or the statement that the claim is this roadmap's, a needs line and Checks; every layer ends with Examples and Dependencies. All 39 Checks were evaluated at the instances they name (the larger sweeps in part, see "Not verifiable") and are true; each tests something (a non-example, a computed value or a sign). The needs lines carry prerequisites only and use full names with signs; one omission (C04). The five layers are named by their mathematics and no sentence says the README follows a source. No LaTeX delimiters, no machine path, no pull-request number in the README, the plan or the manifest. The plan agrees with the README: 5 layers, 15 targets, 39 tests, no gaps. Elaboration: not available (this lane does not elaborate); a design has no Lean file.

**Headline theorems (step 7).** From the Summary: orders as inclusions (10.4(a), (b)); convex values force inclusions (9.2(a), with 11.1); steps (13.1(d), 13.2(a), (b)); counts for homogeneous log volumes (13.4(b)). Each is stated in its layer with the same hypotheses as in the Summary. There is no Lean file at this stage, so no padding probe was run; N03 records what the package should expect.

- Downstream use: counts for homogeneous f (13.4(b), named by the first consumer), 9 clauses: convex log volume f → base §6.1; (H) → base §6.4; realisation → 10.1; lattice system P → 10.2 with supplier §1.1 (C01); steps step(p_i) → 13.1; the box A in Rays(P) → supplier §4.1 with DimensionModulesAndDefinableSubspaces §3.2; A_n → 13.3(a); cond(·; v, B_n(ρ)) → supplier §§1.3 and 2.2; dim(v·A) → DimensionModulesAndDefinableSubspaces §3.4(b) with supplier §4.1(a).
- Downstream use: orders with local coefficients (10.4(c), named by the second consumer), 6 clauses: family (J, Δ_𝔭) with coefficients (A_𝔭) → base §7.1; nonzero prime 𝔭 and a ∈ 𝔭^e → Mathlib; realisation of Δ_𝔭 over A_𝔭 → 10.1; o and π^e → 10.2; image of a in A_𝔭 → the algebra structure of base §7.1; hom(o, π^e o) → DimensionModulesAndDefinableSubspaces §1.1.
- Downstream use: counts on products of step lattices (13.3(b), (c), named by the second consumer), 6 clauses: matrix v and labels p_i, q_j → base §4.1; D with B_n(ρ) ≤ D → supplier §1.3; cond → supplier §2.2; the limit along t → ∞ → Mathlib `Filter.atTop` on `NNReal`; A_n = ∏ Σ_n(p_i) → 13.3(a) with 12.1; values of f → 10.3(c).

Every declaration of Steps.lean, and every declaration of Realization.lean after the construction of the system, has a section here, so the two consumer files of the source find what they read.

**Copyright (step 8).** Wording: 23 passages compared (above); C02 is the only overlap. Arrangement: independent (above). Reuse: no table, figure, list of examples or data is taken from the source; the worked examples (the diagonal models, J₀, Δ_ℓ, the counts) are the roadmap's own or the base's.

## Not verifiable

- The numerical claims of the Checks beyond what I recomputed: the 152,960 cases of the Check of 10.3 (I recomputed 24,228 of the same kind, with entries −2…3 and d_j ≤ 2, and no three-column case), and the stated ranges of the Checks of 10.4, 12.1, 13.2 and 13.4 (I recomputed the instances in the table).
- The supplier of C01 as it will be after its repair: the citations were checked against its design as first submitted.
- Elaboration and the one-tactic probe: no Lean file exists at the design stage.

## Source issues

- none

## For the human reviewers

- Scope: all headlines and central notions are carried only by LSABC26 (GitHub repository lsernau/abc-lean, 2026, unrefereed), a rewriting of the Alpöge et al. release; 814 cached files of that release show none of these notions, so decision 1 was not applied.
- Licence: LSABC26 is recorded in the manifest as Apache-2.0 with a NOTICE; the routes of Layers 9–13 follow the ideas of its proofs in the roadmap's own words (one exception, C02). Whether that licence asks for more than the citation is yours to read.
- Licence: the manifest classes the repository's raw files as an author's page (`sources.toml`, LSABC26); the repository owner is named as the author of the rewriting, with the proof credited to others.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0ee05b279f1ac035e31c9b54b4e2d50ca645547a", "job": "REV-DESIGN-LogVolumesOfLabelledMatricesAndTheirModelsPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
