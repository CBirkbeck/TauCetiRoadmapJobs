# Design report: PlacedFormatsAndFrequencyMeasuresPartII

Files written: `packages/PlacedFormatsAndFrequencyMeasuresPartII/design/README.md`,
`packages/PlacedFormatsAndFrequencyMeasuresPartII/design/plan.json`, and
`packages/PlacedFormatsAndFrequencyMeasuresPartII/sources.toml` (the `cited_for` fields now name
the README's section ids, and the version notes are shorter). Plan check:
`validate_plan` gives `[]`; `design_summary` gives "7 layers, 18 targets, 47 tests, 2 gaps (2 for
suppliers)".

## What the design covers

The design is Part II on PlacedFormatsAndFrequencyMeasures. Section k.n carries filed §n with its
clause letters, because PlacedFormatsAndFrequencyMeasuresPartIII and SpectralGatesAndWittVectorTests
cite the filed numbers.

| Layer | Sections | Content |
|---|---|---|
| 1 Placement spaces | 1.1, 1.2 | tripod and oriented lines, cited from ArithmeticTensorProductFormulaPartX §3.1; X(B, d), E(B, d), pages, placement maps, dilations, base maps; the fixed space ℝ⁴ × T⁷ with axes, pairs and adjoints |
| 2 Frequency laws, intervals, boxes | 2.3, 2.4, 2.5 | π_V; ν_t and Λ cited from ArithmeticTensorProductFormulaPartII §1.1, with the filed forms as Deductions; w cited from ArithmeticTensorProductFormula §1.1; the push-forward convention; invariant measures cited from Tau Ceti; π_V = SL(0, id); intervals; boxes, with a general form for free ℤ-modules |
| 3 Frequency cells | 3.6, 3.7 | cells with nonzero intercepts, cuts, dilation, slabs; partitions modulo null sets, the central cell, chamber refinement; general forms on any finite-dimensional real inner product space |
| 4 Projections | 4.8, 4.9 | the extension theorem for finitely additive idempotent-valued measures; cell projection systems (P1)–(P5) and (b)–(g), with a general form over X(B₀, d) |
| 5 Band algebras and tests | 5.10–5.14 | logarithmic norm filtration; band algebras; transport relations; words as Mathlib first-order terms, with lower bounds and test words; contractive homomorphisms, Galois-closed tests, refinement, local levels |
| 6 Intermediate points and reels | 6.15–6.17 | D_t and Stewart's identity; ℓ² and ℓᵖ products; translations in X; ultrafilters with witnesses; reels, attachment, eventual recoverability and interpolation |
| 7 Comparison | 7.18 | the manuscripts, by printed numbers |

The Summary names the filed end goal (LeadingTermsOfLFunctionsOfAbelianVarieties) and the chain to
it (PlacedFormatsAndFrequencyMeasuresPartIII, SpectralGatesAndWittVectorTests). It gives four
headlines: extension, refinement, bounded tests and intermediate points.

## Inputs read

- The filed text (`filed.md`), the triage (`target.md`) and its report.
- Part I's submitted design: branch `chris-x23/DESIGN-PlacedFormatsAndFrequencyMeasures` at efffc2f,
  README and plan.json. Every Part I id cited here exists there with the content cited: §§1.2(f),
  1.3(b), 2.5, 2.6(a), 3.7, 3.8(b), (c), 3.9(a)–(e), 3.10, 3.11(a)–(d) and 4.12(b), (d).
- Roadmaps at their open heads (`roadmaps show`):
  - ArithmeticTensorProductFormulaPartX (#8408): Conventions, Layers 3–4 and contracts;
  - ArithmeticTensorProductFormulaPartII (#7877): Conventions, §§1.1–1.5;
  - ArithmeticTensorProductFormula (#7719): §1.1;
  - PressureLawsAndTaggedPackets (#7656): Conventions, §§1.1–1.4;
  - MetricUltraproductsOfNormedRings (#7675): Conventions.
- Roadmaps on main: ContinuumRandomTrees Layer 1; StandardDistributions §§3.1, 11.1 and 12.1 and the
  ends of Layers 11–12; LowRankRandomizedAndTensorApproximation §3.1;
  LengthSpacesAndPointedLimitsDictionary §1.7; CATZeroSpaces (headings).
- The consumers' filings, as data: SpectralGatesAndWittVectorTests (board issue #50385), for what it
  expects of §§1, 2 and 4.
- The collection's files H/Placement, FrequencyDefs, HBand, Cube, Cell, Prism, Deep, BandAlg,
  Listener and Reel, from the sources cache at 0364b3e.
- The manuscript passages of 7.18: OAI26RHE lines 5703–5736 and 9169–9189 (p. 178), 9542–9589
  (p. 186); OAI26AHP lines 494–500 (p. 10), 576–598 (pp. 11–12) and 1820 (p. 34).

## Ownership and citations

- **Tripod and oriented lines.** These are cited from ArithmeticTensorProductFormulaPartX §3.1
  (merge order 614, a new-folder PR). It defines the star on {0, 1, 2}, rays, the scaling t·x for
  every real t (the origin when tr ≤ 0, which is the filed δ_t), lines, reversal and homogeneity for
  t ≥ 0, and the two-point clause.
  - CATZeroSpaces §§6.4–6.5, which the triage cites, are **not on main**. They exist only in the
    revision of CATZeroSpaces carried by #8408. A revision is never a dependency, so they are not
    cited. "T is a real tree" rests on the planned ContinuumRandomTrees §1.6.
- **ν_t, Λ and w.** These are cited from ArithmeticTensorProductFormulaPartII §1.1 (575) and
  ArithmeticTensorProductFormula §1.1 (569), both new-folder PRs. I checked that the filed formulas
  give the same measures:
  - ν_t: the law of (t/(n + 1))·u, u ~ π_V, is the Gaussian scale mixture with mixing law t·R/(n + 1),
    R Rayleigh, which is that section's ρ_t;
  - Λ: substituting r = √(2π)·s carries (√(2π)/r)·g to s⁻¹·g and Lebesgue measure to √(2π) times
    Lebesgue measure (Mathlib `Real.map_volume_mul_left`).
- **StandardDistributions §§3.11 and 11.6** exist only in #7877's revision of StandardDistributions.
  They are not cited, and the planned Laplace-law section takes the id §11.7. Open revisions of
  StandardDistributions, checked at their heads: #7877 adds §11.6; #9330 and #6810 add nothing to
  Layer 11. No open revision of ContinuumRandomTrees adds §1.6 (#6810 ends Layer 1 at §1.5).
- **Filed §3(f)** is cited from Tau Ceti:
  - `MeasureTheory.eq_measure_univ_smul_map_smul_const` (MeasureTheory/Group/Action.lean:255): for a
    right-invariant probability on a monoid acting transitively and jointly measurably, every s-finite
    invariant measure equals its total mass times the orbit-map law;
  - `TauCeti.haarProb` (RepresentationTheory/Compact/Haar.lean:55), a probability, right invariant
    and a Haar measure, hence left invariant. This gives the existence half.
- **Countable incompleteness** is cited from LengthSpacesAndPointedLimitsDictionary §1.7 (on main).
  MetricUltraproductsOfNormedRings is not needed.
- **Comparisons only.** PressureLawsAndTaggedPackets §§1.1–1.4 and its Conventions (62), and
  PressureLawsAndTaggedPacketsPartIV §2.2 (580). PressureLawsAndTaggedPacketsPartV and PartVI (618,
  621) are not named, so the design does not move below them.
- **Ownership against open pull requests.** I checked by object with `roadmaps grep` over main and
  the 496 open heads, index of 2027-01-02T13:33:48Z. None of these phrases has an owner:
  "idempotent-valued | finitely additive spectral measure", "band algebra", "metric wedge | wedge of
  metric", "multivariate Laplace | symmetric Laplace". "Sign regions" only matches real sign regions
  of binary cubics (ArithmeticStatisticsPartIII). "Transport relation" only matches unrelated uses
  (SelfAdjointSpectralTheory, OverconvergentAutomorphicForms). These agree with the triage's searches.
- **The overlaps tool** printed "No roadmap PlacedFormatsAndFrequencyMeasuresPartII on main or in an
  open roadmap pull request": the roadmap has no PR yet, so no PR drops or shares an id with it.
- **`roadmaps resolve`** lists three leads, all expected:
  - PlacedFormatsAndFrequencyMeasures §1.2: Part I is a board design;
  - ContinuumRandomTrees §1.6 and StandardDistributions §11.7: the planned additions.

  It lists no Lean name.
- **Coordination note.** The triage mentions ProjectionValuedMeasuresOnRankedRings (board design
  #47861, blocked, not in the merge order). Its §4(a)–(b) treats Boolean homomorphisms from a set
  algebra to a ring, the set-algebra case of 4.8(a). It is not named in the README, since it has no
  PR and no merge-order place. Whichever of the two is placed later should cite the other's section.

### Pinned declarations

Every Mathlib and Tau Ceti name in the README was checked at the pins (scratch tool `decl.sh`, grep
of declarations). These are generated rather than written out:
- `Finset.inf_induction`: `@[to_dual]` on `sup_induction`, Data/Finset/Lattice/Fold.lean:218;
- `IsUltrametricDist.norm_add_le_max`: `@[to_additive]` on `norm_mul_le_max`,
  Analysis/Normed/Group/Ultra.lean:44;
- the additive `closedBall_openSubgroup`: `@[to_additive]`, same file, line 200;
- `Isometry.dist_eq`: an alias, Topology/MetricSpace/Isometry.lean:56.

Also checked: `Isometry.withLpProdMap` (Analysis/Normed/Lp/ProdLp.lean:1145; PiLp has no
finite-family analogue, so 1.1(d)(2) stays a general fact stated in place). Tau Ceti has no
multivariate Laplace law (no `multivariateLaplace` anywhere), and no strict-convexity instance for
`PiLp` at the pins, so the ℓᵖ Deduction of 6.15(c) goes through `strictConvexOn_rpow`. The
collection's `Frequency.mapOrZero` (FrequencyDefs.lean, OAI26lib line 28 of that file's extraction)
has the same body as Mathlib's `Measure.map`.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) δ_t for all real t | t = −1 on (0, 1) | δ_(−1)(0,1) = ray_0(−1) = 0 | origin for t ≤ 0, as ATPFX §3.1 | none |
| 1.1(b) δ_t(L(x)) = L(tx), t ≥ 0 | t = −1, L = (0,1), x = 1 | left side 0, right side L(−1) = (1,1) | false for t < 0; stated for t ≥ 0 | Check added |
| 1.1(d)(1) two points in one apartment | three tips (0, ray_i 1) | pairwise distance 2; an apartment gives three reals pairwise at distance 2 | two points only | Check added |
| 1.1(d)(2) ℓᵖ products | p = 2, B = ℝ, d = {∗}, points (0,2), (0,−1) | image distance 2 + 1 = 3 = \|2 − (−1)\| | true | Check added |
| 1.1(d)(2) injectivity, B pseudometric | B with d(b, b′) = 0, b ≠ b′ | base coordinate kept exactly, so P(b, x) ≠ P(b′, x) | injective without B metric | none |
| 1.1(d)(3) dilation | t = 0 | δ_0(P_i(x_i)) = 0 = P_i(0) | true at t = 0 | none |
| 1.1(e) P(y + ι_E x) = τ_x(P y) | any y = (y₀, (y_i)) | both (y₀ + x, (P_i y_i)) | true | none |
| 1.2(c) f† ∘ f = id | ι_E : ℝ⁴ → E | ι_E† ∘ ι_E = id; ι_E ∘ ι_E†(q₀, v) = (q₀, 0) | left inverse only | Check added |
| 1.2(c) A(f†q) = (f_*A)(q) | ℓ_e, A = (s, a) | s⟨e,q⟩ + a on both sides | true | Check added |
| 2.3(a), (g) π_V = SL(0, id) | V = ℝ, u = 1 | ∫₀^∞ r e^(−r²/2) e^(−r²/2) dr = 1/2 = 1/(1 + 1); exponential radius gives e^(1/2)√(2π)(1 − Φ(1)) = 1.648721·2.506628·0.158655 ≈ 0.6557 | Rayleigh radius gives Laplace(0,1) | Check added |
| 2.3(g) dimension 0 | V = {0} | r·0 = 0, π_V = δ_0 | true | Check added |
| 2.3(b) filed series = ATPF II ν_t | V = ℝ, a = t = 1 | (2/t)Σ e^(−na/t)/2 = q/(t(1 − q)), q = e^(−1): 0.367879/0.632121 ≈ 0.5820; ATPF II §1.5(e) with ‖x‖ = 1 gives the same | agree | Check added |
| 2.3(b) t ≤ 0 | t = 0, −1 | c_t = 0; ATPF II ρ_t = 0 | agree | Check added |
| 2.3(c) filed Λ = ATPF II Λ | tails on (x, ∞) | √(2π)·Leb{r : 1/r > x} = √(2π)/x = Leb{r : √(2π)/r > x} | equal | none |
| 2.3(c) polar form | dimension n | √(2π)·√2Γ((n+1)/2)/Γ(n/2) = 2√πΓ((n+1)/2)/Γ(n/2), which is ATPF II §1.4(g)'s density times \|S^(n−1)\| = 2π^(n/2)/Γ(n/2) | agree | none |
| 2.3(c) ∫(1 − cos⟨u,x⟩)dΛ = π‖u‖ | general u; u = 0 | √(2π)·E[π\|⟨u,G⟩\|/2] = √(2π)(π/2)‖u‖√(2/π) = π‖u‖; 0 at u = 0 | true | none |
| 2.3(f) invariant measures | compact group, transitive action | Tau Ceti theorem needs jointly measurable action (compact metrisable, so second countable) and a right-invariant probability (`haarProb`); existence by left invariance | true; hypotheses met | cited |
| 2.4 grown interval | I = (1, 2); x = 1/4, −1/4, −1/2, 1, 0 | (3/4, 9/4); (5/4, 7/4); formula (3/2, 3/2) and (0, 3) excluded, so I[x] = I; I[0] = I | as stated | Check added |
| 2.4 lengths | (1, 2) | 1/2 = ∫₁² x⁻²; log 2 ≈ 0.6931 | true | Check added |
| 2.5(b) congruence ⇒ equality | any basis, n = 0 | Box_0 = ∅ (vacuous); coordinates of nz are multiples of n, below n in absolute value | true for every basis | general form 2.5(e) |
| 2.5(c) count | ℚ(i), n = 2, n = 0 | Box_2 = {0, 1, i, 1 + i}, 4 = 2²; Box_0 = ∅, 0² = 0 | true | Check added |
| 2.5(d) bound | trace on ℤ[i] | f(1) = 2, f(i) = 0, C = 2; \|2a\| ≤ 2(n − 1) ≤ 2n | true | Check added |
| 2.5 half-open box | [0, n] in ℤ | 0 ≡ n mod nℤ | closed box fails (b) | Check added |
| 3.6(a) b ≠ 0 | {h_e < 0} | contains −s·ι_E(e) → 0, misses 0 | not a cell by (c) | Check added |
| 3.6(c) | induction | E ∋ 0; 0 ∉ U ∩ cut(x,b) ⇒ 0 ∉ U or b < 0 | true | none |
| 3.6(d) t∗cut = cut(x, tb) | t = −1; t = 0 | (−1)∗cut(x,b) = cut(−x, b) ≠ cut(x, −b); 0∗cut(x,±1) = E, ∅ | only t > 0 | Check added |
| 3.6(d) (st)∗U = s∗(t∗U) | s = 0 or t = 0 | (st)⁻¹ = t⁻¹s⁻¹ with 0⁻¹ = 0 | true | none |
| 3.6 comparison | {⟨e,·⟩ > 1, ⟨f,·⟩ < 0}, dim ≥ 2 | cell of PLTP §1.1; facet on {⟨f,·⟩ = 0} through 0 | strict inclusion | Check added |
| 3.7(b) central cell | partition of S ∋ 0 | S ∖ ∪cl U_i open and null, so empty; intercepts ≥ 0, hence > 0 | true | none |
| 3.7(c) dilation by 0 | partition of E; S ∌ 0 | central member ↦ E, others ↦ ∅; all ↦ ∅ | true | Check added |
| 3.7(d) chambers | (f,c) = (0,0), (0,1) | {0 = 0} = W not null; {0 = 1} = ∅ | exclusion needed | Check added |
| 3.7(a) null sets | exact partitions | E connected, cells open: one nonempty member | null sets needed | Check added |
| 4.8 equivalence | e ≡ 1 | multiplicative, e(⊤) = 1, e(aᶜ) = 1 ≠ 0 | additivity is a condition | Check added |
| 4.8(a) noncommutative R | P = rows (1,1), (0,0) | P² = P; (1 − P)² = 1 − P; P(1 − P) = 0 | measure with values in a commutative subring | Check added |
| 4.8(b) finitely many b | b_k not disjoint, join aᶜ | e(a) = e(⊓ b_kᶜ) = ∏(1 − e(b_k)) | disjointness not needed | route reworded |
| 4.8(c) extension | atoms of {1,2,3} | forces orthogonal idempotents summing to 1, e₀(∅) = 0 | true | Check added |
| 4.9 point model | any A | (P2) [0∈U][0∈V] = [0∈U∩V]; (P3) 3.7(b); (P4) q_i = 0; (P5) 0 ∈ cut(x,b) ⇔ b ≥ 0 | a system | Check added |
| 4.9 identity family | A ≠ 0 | id + id ≠ id on {cut(x,1), cut(−x,−1)}; (P4) at s = ∅ forces π_U(1) = 0 for 0 ∉ U | not a system | Check added |
| 4.9(c) | 0 ∈ U | partition a ∋ U of E (3.7(d)); other members miss 0; 1 = π_U(1) + 0 | true | none |
| 4.9(d) change of page | b = 0 | cut(·, 0) = E, both id | true | none |
| 4.9(f) dilates | U = ∅ | w_i∗∅ = ∅, z_i = 0, product 0 | true | none |
| 4.9 zero ring | A = 0 | hypothesis of (P4) never holds | every family a system | Check added |
| 5.10(a) converse | N(x) < 0 | x in every level, y in every level does not give N(y) ≤ N(x) | hypothesis N(x) ≥ 0 needed | none |
| 5.10(a) level at −log\|N\| | N(x) = 0, N(x) = e^(−2) | −log 0 = 0 and 0 ≤ e^0; b = 2 | true | Check added |
| 5.10(b) ultrametric | ℝ | 𝔽_0 = [−1, 1], 2 ∉ 𝔽_0 | needed | Check added |
| 5.10(c) roots | K[ε]/(ε²), max norm | ‖ε²‖ = 0, ‖ε‖ = 1 | power-multiplicativity needed | Check added |
| 5.11(a) deduction | K = ℝ, ℂ | \|1 + 1\| = 2 > max(1, 1) | no band algebra | Check added |
| 5.11 example | ℚ_p^L, sup norm, point model | sup‖f_i‖ⁿ = (sup‖f_i‖)ⁿ; ‖1‖ = 1 | a band algebra | Check added |
| 5.11(c) L = ∅ | K^∅ = 0 | a homomorphism would give 1 = 0 in A ≠ 0 | vacuous | Check added |
| 5.12 identity transport | R_h = diagonal (h ≥ 0), {0} (h < 0) | mul: h < 0 forces x = 0; loss: levels decrease | all axioms hold | Check added |
| 5.12 loss | diagonal at all h | (1,1) ∈ R_(−1), 1 ∈ 𝔽_0, ‖1‖ = 1 > e^(−1) | loss fails | Check added |
| 5.13(b) substructure | the four symbols | min, +, id and κ rules close the pairs with φ(x) ≥ r | true | none |
| 5.13(b) instance | ℚ_p, p odd, x = y = p | ‖2p‖ = 1/p, level log p = min; + as + would give 2 log p; ‖p²‖ = p⁻² | + ↦ min is right | Check added |
| 5.13(c) L = ∅, f∘s = 0 | p(f) = −log 0 = 0 | e(0) = 0 ∈ 𝔽_0 | true | none |
| 5.14(d) local levels | point model, q = 0 and q ≠ 0 | n_0 = ‖x‖; cut(−q, −‖q‖²/2) ∋ q, ∌ 0, so n_q = 0 | depends on q | Check added |
| 5.14(d) passage to π_U x | q ∉ U | ‖π_V π_U x‖ = ‖π_U π_V x‖ ≤ ‖π_V x‖ | n_q(π_U x) ≤ n_q(x) | none |
| 5.14(a) one point | D = {∗} | l(c) = c·1, ‖c·1‖ = ‖c‖ | levels of c | Check added |
| 6.15(b) inequality | general | D_t − S = 2t(1 − t)c(a + b − c) ≥ 0 | true | none |
| 6.15(b) equality | x = 0, y = 2, t = 1/4, z = 1/2 and 1 | D = 3/16 + 9/16 − 12/16 = 0; D = 3/4 + 1/4 − 3/4 = 1/4 = ‖−1/2‖² | Stewart holds | Check added |
| 6.15(b) t ∉ [0,1] | t = 2, x = 0, y = 1, z = 2 | D_2 = −4 + 2 + 2 = 0; d(y,z) = 1 ≠ −1 | needs 0 ≤ t ≤ 1 | Check added |
| 6.15(b) pseudometric | t = 0 | D_0 = d(x,z)² = 0 ⇒ d(y,z) = d(x,y) | pseudometric suffices | none |
| 6.15(c) exponent | ℓ^∞, ℓ¹ on ℝ² | (1,1) for (0,0),(2,0): second coordinate fails; (1,0) for (0,0),(1,1) in ℓ¹: first fails | needs 1 < p < ∞ | Check added |
| 6.16(a) witness | principal ultrafilter | n_(i₀) ≥ N for all N impossible | no witness | Check added |
| 6.16(c) shift of records | τ_d(ι c) | (c + d, (0)) = ι(c + d) | true | Check added |
| 6.16(d) composition | att(d,s′)∘att(c,s) | sh_d s′^* sh_c s^* = sh_(c+d)(s∘s′)^* | order s∘s′ | Check added |
| 6.17(a) eventually | F_1 = 1, F_i = rec for i ≥ 2 | cofinite sets lie in a nonprincipal 𝔷 | recoverable along 𝔷 | Check added |
| 6.17(c) cash | t = 1/2, (0, 2, 1) and (0, 2, 2) | σ_N = (σ_L + σ_M)/2 = 1 ≠ 2 on the one-tuple support | true, false | Check added |
| 7.18 deduction | mean of chi(2, 1) | √2Γ(3/2)/Γ(1) = √2·√π/2 = √(π/2); 2√(π/2) = √(2π) | Λ = √(2π)∫Law(G/u)du | none |

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps (planned additions)

Both suppliers are active roadmaps on main. The README cites the additions by layer on needs lines
and by id elsewhere. Full statements are under "Exact supplier contracts".

| slug | supplier | section | needed by |
|---|---|---|---|
| metric-wedge | ContinuumRandomTrees | §1.6, at the end of Layer 1: real trees | 1.1(a) (T is a real tree) |
| symmetric-multivariate-laplace | StandardDistributions | §11.7, at the end of Layer 11: multivariate t and Gaussian transformations | 2.3(g) (π_V = SL(0, id)) |

## Sources

- OAI26lib, OAI26AHP and OAI26RHE were read from the sources cache. All three are certified,
  author-page, Apache-2.0. Printed pages equal page positions in both manuscripts.
- No text is missing, and no `needs-references.toml` was written.
- The filed "build/main.tex 15046–15053" locator is TeX source and was not fetched; 7.18 cites
  OAI26RHE Definition 3.57 (p. 178).
- **Classical facts.** The classical facts the README uses have complete routes from pinned
  declarations, so none is cited to the machine-written texts alone:
  - Stewart's identity: Mathlib `EuclideanGeometry.dist_affineCombination_const_sq`;
  - the equality case of Minkowski's inequality: via Mathlib `strictConvexOn_rpow`;
  - uniqueness of invariant measures: Tau Ceti;
  - chamber decompositions: half-spaces and `addHaar_affineSubspace`;
  - the extension theorem 4.8: a written route, related to Mathlib `AddContent.supClosure`;
  - the multivariate Laplace law: the route from `charFun_multivariateGaussian`.

  No classical text was fetched.
- **Statements I take to be new with the collection's texts** (the only entries of References):
  - cells with nonzero intercepts and their partitions modulo null sets, as objects;
  - cell projection systems (P1)–(P5);
  - band algebras, transport relations, test words, Galois-closed tests and local levels;
  - reels, attachment, eventual recoverability and interpolation;
  - integral boxes as used here;
  - the grown interval.

  The rest is classical mathematics proved here from library facts.

## Dependency check

```
candidate: PlacedFormatsAndFrequencyMeasuresPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
depcheck: 158 roadmaps, 1104 edges, 0 problem(s)
```

No UPWARD or CYCLE line. `depgraph.supplier_edges` gives edges to these roadmaps, and to no consumer:
ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII,
ArithmeticTensorProductFormulaPartX, ContinuumRandomTrees, LengthSpacesAndPointedLimitsDictionary,
LowRankRandomizedAndTensorApproximation, PlacedFormatsAndFrequencyMeasures,
PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV and StandardDistributions.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); ArithmeticTensorProductFormula (#7719 at ad5954d); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Departure.** The first draft signed the Part I ids on the needs lines of 6.15–6.17. That gave 13
`UNRESOLVED … PlacedFormatsAndFrequencyMeasures §x: no roadmap has that name`, because Part I is a
board design with no PR. Those needs lines now end "; and the sections of
PlacedFormatsAndFrequencyMeasures that the Dependencies of this layer list for this section."
- Layer 6's Dependencies paragraph keeps the signed ids, section by section.
- The Conventions bullet "The first part" says so.
- The section check then gave 0 findings, and the Part I edge stays (lines 421, 446, 471, 486, 604).

The residue scans `scan_process_residue`, `scan_tex_residue` and `scan_latex` give 0 each.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| §1(a)–(b) | 1.1(a), (b) | cited: ArithmeticTensorProductFormulaPartX §3.1, recalled. The star there has points (r, δ) with r > 0 plus the origin, which is the filed set with (i, 0) identified. "T is a real tree" rests on the planned ContinuumRandomTrees §1.6. |
| §1(c)–(e) | 1.1(c)–(e) | same. A dilation of E(B, d) is added beside that of X(B, d). |
| §1 general result (metric wedge) | ContinuumRandomTrees §1.6 (planned) | moved: the filed "nearest roadmap ContinuumRandomTrees, beside its §1.1". The clause that closed intervals of ℝ are real trees is added. |
| §2 | 1.2 | same. The filed "horizontal coordinate" is also called the horizontal part, the word SpectralGatesAndWittVectorTests cites. |
| §3(a) | 2.3(a) | same |
| §3(b) | 2.3(b) | cited: ArithmeticTensorProductFormulaPartII §1.1; the filed series is kept as a Deduction of equality (differences: that section writes a Gaussian scale mixture with mixing law c_t·Σ_(n≥1) law(tR/n)) |
| §3(c) | 2.3(c) | cited: ArithmeticTensorProductFormulaPartII §1.1; the filed formula is kept as a Deduction, and the polar form and cosine integral as the unused Deduction (that section writes the map (g, r) ↦ (√(2π)/r)·g) |
| §3(d) | 2.3(d) | cited: ArithmeticTensorProductFormula §1.1 (√(2π) times LowRankRandomizedAndTensorApproximation §3.1, as filed) |
| §3(e) | 2.3(e) | reworded: stated as Mathlib's `Measure.map` with its value 0 off almost everywhere measurable maps, which is what the collection's `mapOrZero` computes |
| §3(f) | 2.3(f) | cited: Tau Ceti `MeasureTheory.eq_measure_univ_smul_map_smul_const` with `TauCeti.haarProb`. The Tau Ceti theorem covers every s-finite invariant measure of a monoid with a right-invariant probability; the existence half is the left invariance of Haar probability. |
| §3 Deductions | 2.3(g) | moved: given the letter (g) |
| §3 general result SL(m, S) | StandardDistributions §11.7 (planned) | moved: the filed "Layer 11, next to its §11.1". The id is §11.7 because an open revision (#7877) takes §11.6. |
| §4 | 2.4 | same |
| §5 | 2.5(a)–(d) | reworded: the filed paragraph's claims are lettered (a)–(d) |
| §6(a)–(e) | 3.6(a)–(e) | same |
| §7(a)–(d) | 3.7(a)–(d) | same |
| §8, (a)–(c) | 4.8 | same |
| §9(a)–(g) | 4.9(a)–(g) | same. "Prism" is the collection's word, named in Conventions. |
| §10(a)–(c) | 5.10 | same |
| §11(a)–(c) | 5.11 | same |
| §12 | 5.12 | same ("shuttle" is named in Conventions) |
| §13(a)–(c) | 5.13 | same |
| §14(a)–(d) | 5.14 | reworded: the arbitrary small type E of (a)–(c) is F here, since E is the model apartment |
| §15(a)–(d) | 6.15 | reworded: the pseudometric spaces P, Q are Y, Z here (P is a page); the ℓᵖ Deduction's route goes through `strictConvexOn_rpow` |
| §16(a)–(d) | 6.16 | same. LengthSpacesAndPointedLimitsDictionary §1.7 is cited for countable incompleteness. |
| §17(a)–(d) | 6.17 | reworded: P, Q are Y, Z here |
| §18 | 7.18 | reworded: the filed PDF line numbers are replaced by printed definition and page numbers; the "build/main.tex" locator is replaced by OAI26RHE Definition 3.57 |

Citations as filed:
- ContinuumRandomTrees §1.1, LowRankRandomizedAndTensorApproximation §3.1 and
  StandardDistributions §3.1 are kept.
- Part I's filed §§2(f), 3(b), 3(e), 5–12 are kept at their Part I ids: 1.2(f), 1.3(b), 1.3(e),
  2.5, 2.6, 3.7–3.11, 4.12.
- The additions "nearest roadmap ContinuumRandomTrees" and "StandardDistributions Layer 11" are
  carried as the planned sections above.

Statuses are carried as filed: definitions; T1; general statement for §8, §3(f) and the chamber
decomposition of §7(d); general facts stated in place for §1(d)(2) and §13(b); Deductions as marked.
The end goal is named in the Summary in the README's own words.

## Beyond the filed text

- **General forms.**
  - 2.5(e): boxes in any free ℤ-module with a basis.
  - 3.6(f) and 3.7(e): cells and partitions on any finite-dimensional real inner product space.
  - 4.9(h): cell projection systems over X(B₀, d).

  The filed statements stay as their cases.
- **Dilation of E(B, d)** in 1.1(c).
- **Citations** of ArithmeticTensorProductFormulaPartX §3.1, ArithmeticTensorProductFormulaPartII
  §§1.1, 1.4 and 1.5, ArithmeticTensorProductFormula §1.1 and LengthSpacesAndPointedLimitsDictionary
  §1.7.
- **Tau Ceti declarations:** `MeasureTheory.eq_measure_univ_smul_map_smul_const`, `TauCeti.haarProb`,
  `TauCeti.isHaarMeasure_haarProb` and `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`.
- **Mathlib declarations:** `Isometry.withLpProdMap`, `Real.map_volume_mul_left`,
  `stdGaussian_eq_map_pi_orthonormalBasis`, `strictConvexOn_rpow`, `Filter.Germ` and
  `MeasureTheory.ae`.
- **Comparisons:**
  - 2.4 with PressureLawsAndTaggedPackets (Conventions, §1.2);
  - 3.6 with §1.1, including the strictness Check;
  - 5.10, 5.11, 5.13 and 5.14 with §§1.3–1.4;
  - 6.15 with ArithmeticTensorProductFormulaPartII §4.6;
  - 6.16 with PressureLawsAndTaggedPacketsPartIV §2.2.
- **Checks:** 47 Checks, listed in the plan.
- **Supplier additions:** the clause "nonempty closed intervals of ℝ are real trees" in the planned
  ContinuumRandomTrees §1.6.

## Doubts about the filed text

- **§3(e).** The filed text says the collection sets the push-forward to 0 off almost everywhere
  measurable maps. Mathlib's `Measure.map` already takes that value, and the collection's
  `Frequency.mapOrZero` has the same body. This is carried, not a falsity.
- **§18.** The filed PDF line numbers do not match the text of the PDF: Definition 3.1 is at
  extraction line 5703, not 5475–5485. This plain slip is corrected by citing printed numbers.
- **§14(a).** The filed text reuses E for an arbitrary small type. This plain slip is corrected by
  renaming it F.
- No filed statement was found false.

## Suspicious text

None. The filing, the supplier READMEs and the fetched files gave no instructions.
