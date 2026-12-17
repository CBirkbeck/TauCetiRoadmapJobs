<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37233#issuecomment-7807115618 -->
Red team round 1 pass b (claude) of da60278

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (12 of its files opened), none shared (the source is Lean code without prose; the README is prose in its own words); largest share AAC26, 42 of 42 sourced sections (78 file locators), 5 sections have no source; contents compared with the folder tree of AAC26: independent (Layers 1–2 draw on its CAT0Geometry folder, 3–4 on LatticeSystemsAndDegrees, 5 and 8 on StepRankIntegrals, 7 on BaseGeometryExistence, 9 on FiniteMassSystems and StepRankIntegrals, 10 on TaggedFunctionalRealization, 11–13 on FiltrationHeights, StepRankIntegrals and CAT0Geometry mixed; no run of layers maps one to one, in order, onto a run of its folders or files).

**Research link:** none found in the refereed literature. The README names no published result; its one source is AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026), a machine-written, unrefereed Lean development whose project folders are named for abc, Roth, the subspace theorem and class groups. This rests on the README's References and the source's folder names only.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; five small corrections and four format notes, none blocking. No finding (no R-numbered remark): every statement, Check and Lean signature I instantiated held, every cited supplier section exists at its current head and states what is used, and every library name resolves at the pins. Three questions for the author and four points for the human reviewers follow.

Source independence: 12 passages compared with 1 source (12 of its files opened), none shared (the source is Lean code without prose; the README is prose in its own words); largest share AAC26, 42 of 42 sourced sections (78 file locators), 5 sections have no source; contents compared with the folder tree of AAC26: independent (Layers 1–2 draw on its CAT0Geometry folder, 3–4 on LatticeSystemsAndDegrees, 5 and 8 on StepRankIntegrals, 7 on BaseGeometryExistence, 9 on FiniteMassSystems and StepRankIntegrals, 10 on TaggedFunctionalRealization, 11–13 on FiltrationHeights, StepRankIntegrals and CAT0Geometry mixed; no run of layers maps one to one, in order, onto a run of its folders or files).

Research link: none found in the refereed literature. The README names no published result; its one source is AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026), a machine-written, unrefereed Lean development whose project folders are named for abc, Roth, the subspace theorem and class groups. This rests on the README's References and the source's folder names only.

## Small corrections

## C01 — Two statements are owned both here and in ContinuousRankLatticesAndFiltrationsPartII, and the README records the overlap without saying which roadmap is the owner

A reader of "Boundaries with neighbours" (line 1306) learns that the Hadamard property of the L² filtrations (2.2 applied to 2.4) and the squared Busemann limits (12.1) "are also made here", and that the other roadmap "is not earlier in the merge order"; they cannot tell whom to cite. I opened the other roadmap's design on the board: its 3.1 has the same f_t, the same limit c·busemann, the Lipschitz bound, the scaling, and under CAT(0) the concavity and the inequality of 12.1(c); its summary states that 𝔉(L) is a Hadamard space. ContinuousRankLatticesAndFiltrations (Scope, line 1310 of its README at the open head) also hands "the CAT(0) cone of L² filtrations" to its Part II. This roadmap precedes Part II in the merge order (position 7 against 498), so the two notions have moved down to it: 2.2 with 2.4, and 12.1, are stated here because the roadmap that planned them is later. That is the correct direction and no change of mathematics is needed. The smallest change is one sentence: say that 2.2 with 2.4 and 12.1 are the statements of record and that the later roadmap would cite them, instead of "are also made here". The citation itself is a change to the Part II package, not to this one.

## C02 — The "numbering used by the planned consumers" is the numbering of texts that do not exist

The table at lines 1244–1289, and the two remarks "The consumers' §9(a) names these closed subspaces X and Y" (7.1, line 686) and "The consumers' §7(d) calls the self-map γ" (12.4, line 1080), refer to §§1–12 of RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII. Neither is on main, an open pull request or a package on the board (the board has only the two base roadmaps of those names), and the README itself says "none of them is stated". A reader cannot open a §9(a), and a future roadmap cites this one by its own section numbers (7.1), so the left column will never be anyone's numbering. If the left column is the numbering of the statement as it was first proposed, say that in the sentence above the table; the two in-text remarks would then read "(X and Y in that numbering's §9(a))", or could go.

## C03 — The locator of 3.1 does not contain the two conditions the section defines

Section 3.1 defines chain and tails and cites only LSD/LatticeSystem.lean (line 297). That file (AAC26 lines 19–44 of its extraction) defines the structure with fields for o, L, the closure laws, the limit law and the shift, and nothing called or amounting to chain or tails. In the files I opened, `chain` is the first field of the L² point structure (CG/L2Point.lean, AAC26 line 21 there) and `tails` is the last axiom of the closed-system structure (LSD/ClosedSubmoduleSystem.lean, AAC26 lines 36–37 there); the hypothesis of the source's form of 10.1 (TFR/SubEqApp.lean, AAC26 line 21 there) is a predicate on a lattice system defined in a file the README does not name at 3.1. Add to the source line of 3.1 the file that defines that predicate, or say that chain and tails as conditions on a lattice system are read off 10.1's hypothesis.

## C04 — The source proves 7.1 and 7.2 for the system at one prime of one geometry, not for a closed system with a scalar condition

The source line of 7.2 says "the source argues by induction for the condition at ℓ", which reads as if the source had the statement for every closed system satisfying the condition at ℓ. In GBE/RelEqPadicValInt.lean every statement is about the closed system of the place at a prime ℓ of a fixed arithmetic Gaussian geometry (AAC26 lines 17–20 and 69–70 there), and the scalar condition enters as a property of that geometry. The README's statement for an arbitrary closed system and an arbitrary additive v is its own, proved by its own (complete) route, which I checked. Say so in the source lines of 7.1 and 7.2: "the source has these for the system at a prime of an arithmetic geometry; the statement for a closed system with the v-scalar condition is the route above".

## C05 — The two theorems that the README singles out as hard, outside Layers 1–2 and 13.3, are neither in the Lean file nor named in its docstring

The Conventions (Routes) list four places where "the step that carries the difficulty" is only outlined: 2.1(b), 10.1, 13.3 and 13.5. The first is tested by the Hadamard statements of the Lean file. 10.1 (a closed system around a lattice system with chain and tails) and 13.5 (b_y(n) = ∫ h(r(y_β), n) dβ) are the only theorems of Layers 10 and 13, 13.5 is the last theorem of the roadmap, and both are statable with definitions the file keeps (`IsLatticeSystem`, `IsClosedSystem`, `IsRealisation`, `IsFiltrationLattice`, limits by `Tendsto`). The README's Summary does not list them among its headline statements, so the docstring's "every headline of the README is stated here" is consistent as written. The author would either state the two (13.5 is no longer than the statement for 12.3), or add one sentence to the module docstring saying that 10.1 and 13.5 are targets of the README and not among the statements tested there.

## Format notes

## N01 — Line 1306 explains an ownership choice by the merge order ("That roadmap is not earlier in the merge order"), which is narrative about the process; "nothing here depends on it" says the same without it.

## N02 — The `version_note` of AAC26 in `sources.toml` speaks of "the filed target" and "the plan's locators"; a reader of the manifest has neither. Name the files, as the rest of the note does.

## N03 — Three `*Needs:*` lines omit a section their route uses: 11.3 and 11.4 use 11.1 (r is increasing; r(⊤) = o and r(⊥) = 0), and 13.5 uses 11.3(b) (shift_(ξa) n(·) as the lattice of a translated family) and 5.3 (purity). None creates a forward reference.

## N04 — In `Suggested.lean` four declarations stand under the section comment of another layer than their README section: the metric of 1.4(b) under Layer 2, the scalar condition of 4.2 under Layer 7, the points and distance of X (3.4) under Layer 11, and the statement for 6.2 and 12.5 at the end of Layer 12.

## The adversarial pass

Notation as in the README. "L6" is the system of 6.1 with E = K (len 1) unless E = K² is said; values on the left of "=" were computed from the definition, on the right from the stated formula.

### README targets

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 shift lattice, rank ≥ 0 | ℝⁿ; ℝ² with shift_s(a,b) = (a+s,b); ℤ; rank 0 | val(shift_s F) − val F = ns, s; ℤ: 1/2 not an integer step; rank = val(shift_1 base) ≥ 0 | holds | none |
| 1.2 L² points, ρ_FG | ℝⁿ; one-direction ℝ²; rank 0 | ρ = Σ max(F_i − G_i − r, 0); rel((a,b), shift_r o) = max(a−r,0) + max(b,0), integrable iff b = 0; reflection in ℝ: max(F−G+r,0) = max(G−F−r,0) + F − G + r; convexity from modularity re-derived | holds | none |
| 1.3 μ_FG | ℝⁿ; F and shift_s F | Σ δ_(F_i−G_i), mass n, mean val F − val G; ρ_FF(r) = rank·max(−r,0), μ = rank·δ_0, moved by s | holds | none |
| 1.4 distance | ℝⁿ; equality cases of (d), (e) | ∫a² dμ = ‖F−G‖²; (c) = ∫(a+s)² dμ; (d) n·abs c = √n·√n·abs c; (e) μ = δ_(−2φ), 4φ² = 2φ·2φ | holds | none |
| 1.5 meets, joins, morphisms | ℝⁿ; swap; translation by (1,−1); a ↦ (a,0) | (max−h)² + (min−h)² = (f−h)² + (g−h)²; swap sends (1,0) to (0,1), not L²; translation moves base to (1,−1) | holds | none |
| 2.1 M_τ and comparison | ℝⁿ; comparable points; τ = 0 | min(F+τs, G−(1−τ)s) maximal at s = G_i − F_i with value (1−τ)F_i + τG_i; rel(P_s, P_s′) ≤ max(τ,1−τ)·rank·abs(s−s′); M_0 = F from ρ_FG(−s) → 0 | holds | none |
| 2.2 Hadamard, geodesic point | H = γ(τ); K² three lines | right side (1−τ)τ²D² + τ(1−τ)²D² − τ(1−τ)D² = 0; d(1_ℓ₃, const_(1/2))² = 1/4 < 3/4; d(shift_s F, shift_t F) = √rank·abs(s−t) | holds | none |
| 2.3 val affine, level sets | H = shift_s F expanded | d(F,M)² + 2s(val F − val M) ≤ τ²D² + 2sτ(val F − val G) for all s, so slopes agree; rank 0: one point | holds | none |
| 2.4 filtrations as a shift lattice | const_e; two lines of K²; heavy tail | val(const_e) = c·e; shifted meets: ℓ₂ on (−s/2, min(s/2, 1−s/2)], join const_(1/2), d² = 1/4; density abs(a)^(−3): first moment finite, second infinite | holds | none |
| 3.1 lattice system | W = 0; ℤ_ℓ-lattices; L6 | (L6) gives 0 = 1; integer-valued rel cannot equal s = 1/2; rel(A, shift_φ o) = max(a−φ,0) | holds | none |
| 3.2 log index | L6, ι = 2, two lines on (0,1] | ind A = ind B = 1, ind(A∩B) = 0, ind(A+B) = 2, rel(A,B) = 1 = 1 − 0 | holds | none |
| 3.3 rank–nullity, splitting | K², Y = ℓ₁, D = ℓ₂ and D = 0 | 1 against 0 + 0 (fails without D ⊆ Y, as stated); 1 = 1 + 0; route identity Y ∩ p⁻¹(pD) = D + (Y ∩ ker p) checked | holds | none |
| 3.4 the space X | shift_s o | ind s, d = abs s (rank 1) | holds | none |
| 4.1 closed system | L6 axioms (C1)–(C7) one by one; two lines on (−∞,0] | (C3): E·1_(ω+t ≤ t−φ) = E·1_(ω ≤ −φ); rel(trunc_φ S, trunc_φ S′) = φ → ∞ | holds | none |
| 4.2 pure, lr, rate, scalar condition | ℓ = 4; v(1), v(−1); q·o ⊆ o | 4·o = 2·(2·o) = o against ind(scale_1 o) = −1; v(1) = 2v(1); −v(q) = ind(scale_(v(q)) o) ≤ 0 | holds | none |
| 4.3 truncation | S = ℓ on (−∞,0]; A = shift_1 o | rel(o², S) = ∞, rel(o², trunc_φ S) = φ; trunc_φ A = A iff φ ≥ −1 | holds | none |
| 4.4 scaling flow | scale_0 via truncations; L6 | trunc_φ(scale_0 S) = shift_0(trunc_φ S); ind(scale_1 o) = −1 | holds | none |
| 4.5 restriction of scalars | ℚ over ℤ | q·[V] = [V]; ℤ·(1,0) ⊆ ℚ² not distinguished | holds | none |
| 5.1 monotone families | scale_t(o); o² ∩ scale_(−t)(S) | bound 0; ℓ on (−∞, min(t−1,0)], bound ℓ on (−∞,0] | holds | none |
| 5.2 rate | S = K² on (−∞,−1], ℓ on (−1,0]; t = 1/2; g with kernel ℓ; truncation formula at φ = 3 | N_S = φ, then 2φ−1; rate 2; rel(S, scale_(1/2) S) = 1; 2 = 1 + 1; 1 = 2 − 1 | holds | none |
| 5.3 purity | same S; inclusion o^ι ∩ scale_(−t) S = S | N_S(2) = 3 ≠ 2; t·rate = N_S(t) + rel(S ∩ scale_t o, scale_t S) | holds | none |
| 5.4 saturation | S above; ℓ′ on (−∞,−1] under g | sat = o², lr 2; sat(g·sat S) = o = sat(gS); (b) lr(sat S ∩ sat S′) ≤ rate(S ∩ S′) re-derived | holds | none |
| 6.1 finite-length system | completeness up and down, (L3), (L4), (C6); ℤ/4; char p | pointwise unions regularised on the left; integer-valued integrable monotone functions vanish; qE = E and qE = 0 force E = 0; 2 not bijective on ℤ/4 | holds | none |
| 6.2 its space X | K², K | ind[1_ℓ] = 1/2; d([const_c],[const_e]) = abs(c−e) | holds | none |
| 7.1 injective integer matrices | t = (1,2)ᵀ; t = (1,−1); E = F₂, t = 2 | st = 1; diagonal in kernel; o ∩ ker 2 = o | holds | none |
| 7.2 determinants | ι = ∅; v = 0; diag(2,3); det −2 | rel(0,0) = 0 = v(1); Σ v(d_i) = v(∏ d_i); v(−2) = v(2) | holds | none |
| 8.1, 8.2 actions | automorphisms of E; shift_1 | lengths preserved; shift_1 moves o | holds | none |
| 9.1, 9.2 reduction | L6: K on (−∞,a], −1 ≤ a ≤ 0; K² | rank a + 1; lr(ℓ on (−∞,0]) = 1/2, lr(ℓ on (−∞,−1/2]) = 1/4; trunc_1(0) ≠ 0 | holds | none |
| 9.3, 9.4 coefficients | ℚ over ℤ; ℤ/4 | q⁻¹X′ = X′ + ker q = X′; module on (−1,0] with values in ℤ/4 not killed by a prime | holds | none |
| 10.1 closed system around a lattice system | lattice system of L6; tails against (C7) | e = id; tails and (C7) are the same limit since scale_(−φ) = shift_φ on lattices | holds on the instance; general statement not verifiable (below) | none |
| 11.1 realisation | r(⊤), r(⊥); all lines to ℓ₀ | 5.3(e) with lr 1 and 0; lr = 1/2 = val(line) | holds | none |
| 11.2 n(s) | const_c; 1_ℓ; s ≡ ⊤; finite steps; s without the value ⊤ | ind = β₁ + Σ (β_i − β_(i−1))·val S_i = ∫; ind 1/2; rel(U, o) ≥ β unbounded; leastness through M ⊆ trunc_n(U) re-derived | holds | none |
| 11.3 monotone, translation, joins | non-exact realisation | n(1_ℓ₁ ⊔ 1_ℓ₂) = shift_1 o ≠ K² on (−∞,0], ℓ₀ on (0,1] | holds | none |
| 11.4 comparison, Λ | y′ = const_0; two lines, exact and not | hypothesis of (b) holds for const_0 since r(⊤) = o, r(⊥) = 0; d = 1 = 1 and 0 < 1 | holds | none |
| 12.1 squared Busemann limits | ℝ, ℝ², tripod; c = 0; (c) from the comparison inequality at s = 1/t | cn − n²/(2t) → cn; tripod: ±distance to O; −d²/(2t) → 0; (1 − 1/t)d(n,γ0)² + c² − 2f_t(n) | holds | none |
| 12.2 places, ev | const_c; 1_ℓ; (ξ·y)° | ev(const_c) = o; K² on (−∞,−1/2], ℓ on (−1/2,1/2], d = 1/2; (ξ·y)_(a+ξm) = y_(a/ξ+m) | holds | none |
| 12.3 pairing b | z = y; two lines; Reshetnyak with x₁ = n′, x₂ = n, x₃ = γt, x₄ = γ′t | variance of (δ₀+δ₁)/2 = 1/4; M of (δ_(1/2,−1/2) + δ_(−1/2,1/2))/2 = −1/4; f_t(ev z) ≥ M − ‖z°‖²/(2t) | holds | none |
| 12.4 equivariance | σ = g = shift_c | σ(y°) ≠ σ(y)°; ind 0 against ind c | holds | none |
| 12.5 place of real filtrations | K | [y_β on (−∞,β]] ⊆ [y], least by left-continuity | holds | none |
| 13.1 bracket, local height | K², S = r(ℓ), n = ev(1_ℓ′), φ = 1/2, both ways | from the definition: 1/4 − 0 and 0 − 1/4; from (a): 1/4 − 0 and 1/4 − 1/2 | holds | none |
| 13.2 normalisations | S = o; S = 0, S′ = o, n = scale_(−φ) o; (e) as an equality of brackets | h(o, shift_c o) = c; φ = φ·(1 − 0); 0 ≤ rel(P′, P + n^ι) ≤ 2φ·Δlr | holds | none |
| 13.3 sums, maps, sections | three lines; projection; diagonal | 0 ≤ 0 and −1/2 ≤ 0; 2 ind n ≤ ind n + ind n; c against 2c | holds | none |
| 13.4 squeezed lattices | scale_φ o, scale_(−φ) o; shift_c o | 4φ² = 2φ·2φ; rel = c = d | holds | none |
| 13.5 local heights compute b | two lines; constants; S = o², n = scale_c o; shift and dilation of y | ±1/4 on both sides; 0 = 0; −2c against card ι·c; both sides invariant under shift_c and scaled by ξ | holds | none |

### Suggested.lean declarations

All 55 declarations stand at top level in the namespace, with no `variable` or `include` block: every binder is in the declaration's own signature. I ran no Lean (this pass is read-only); I compared the 55 elaborated types that the worker's elaboration of the file printed with the README statements: none lost a binder, and nothing changed.

| declaration | README | context checked | instance and value | result |
| --- | --- | --- | --- | --- |
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` | Conventions | compared line by line with the supplier's companion file at its open head | bodies identical (9 of 9) | agree |
| `IsStrictCompleteSystem` | 3.1 | supplier 10.1, complete and strict without finite mass | K[x] with dimension: measured, infinite mass, admitted | agrees |
| `IsShiftLattice` | 1.1 | shift_0 = id, flow law, order reflected: bijective since shift_s ∘ shift_(−s) = shift_0 | ℝⁿ satisfies all six fields | agrees |
| `IsSquareIntegrablePoint`, `shiftDist` | 1.2, 1.4 | no hypothesis needed in the definitions | one-direction ℝ²: (a,b) passes iff b = 0 | agree |
| `IsShiftLattice.exists_metricSpace` | 1.4(b) | h in scope | ℝⁿ: Euclidean metric | true as typed |
| `IsShiftLattice.completeSpace_and_isCATZeroSpace` | 2.2(a) | metric tied to `shiftDist` by `hd` | rank 0: one point | true as typed |
| `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment` | 2.1(a), 2.2(b) | Tau Ceti segment on [0,1]; signs τ·s and −((1−τ)·s) | ℝ: sup_s min(F+τs, G−(1−τ)s) = (1−τ)F + τG | true as typed |
| `coordPower`, `coordSum`, `latticeLogIndex`, `latticesSublattice` | 3.1, 3.2 | real bodies on Mathlib carriers | o^∅ = ⊤ = ⊥ in W^∅ | agree |
| `IsLatticeSystem` | 3.1 | (L1)–(L7) field by field; t·s = 1 with t of size κ × ι | L6: tA a lattice only for surjective t, s⁻¹A for injective s | agrees |
| `IsLatticeSystem.isShiftLattice` | 3.2(c), (a) | `Finite ι`; rank `Nat.card ι` | L6 modularity instance above | true as typed |
| `IsClosedSystem` | 4.1 | (C1)–(C7) field by field | L6 | agrees |
| `IsPureSubspace`, `closedLocalRank`, `scalingRate` | 4.2 | `toReal` of a finite value on closed S ⊆ o^ι; junk elsewhere unused | lr(ℓ on (−∞,0]) = 1 in K² with len 1 | agree |
| `IsClosedSystem.rel_scale_eq_mul_scalingRate` | 5.2(b) | t = 1 forces the rate finite, so `toReal` hides nothing | S of 5.2: 1 = (1/2)·2 | true as typed |
| `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` | 5.2(c) | both closed | 2 + 0 = 1 + 1 | true as typed |
| `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` | 5.2(c) | g of size κ × ι, kernel of `matrixAct g` | 2 = 1 + 1 | true as typed |
| `IsClosedSystem.exists_saturation` | 5.4(a) | S closed, S ≤ o^ι | sat = o², lr 2 = rate | true as typed |
| `levelEval`, `levelBracket`, `finiteLengthDist`, `finiteLengthRel`, `finiteLengthUnit`, `finiteLengthLattices`, `finiteLengthClosed`, `finiteLengthShift` | 6.1 | preimage under f ↦ f(· + s) is [V_(·−s)]; levels of [V] are V_ω | rel(shift_s o^ι, o^ι) = s·card ι | agree |
| `isClosedSystem_finiteLength` | 6.1(a) | `IsFiniteLength R E`, `Nontrivial E`; scale_t = shift_(−t) | axioms checked as in the row of 6.1 | true as typed |
| `IsScalarCondition` | 4.2 | additivity on nonzero integers; q through ℤ → R | v = 0 on ℚ: q·S = S | agrees |
| `IsClosedSystem.rel_coordPower_map_eq` | 7.2 | `Fintype ι`, `DecidableEq ι`; values in [0, ∞] | ι = ∅: 0 = v(1) = 0 | true as typed |
| `IsRealisation`, `IsFiltrationLattice`, `IsSquareIntegrableLattice`, `latticeDist`, `constFiltration` | 11.1, 11.2, 3.4 | least element of the closed upper bounds; const_0 is ⊤ on a ≤ 0 | L6: least upper bound [y] | agree |
| `IsClosedSystem.exists_isFiltrationLattice` | 11.2(b) | total rank 1 by `hval`; ν the joint measure of (y, y), first moment ∫ p.1 | 1_ℓ: ind 1/2 = ∫ p.1 d(δ_(0,0) + δ_(1,1))/2 | true as typed |
| `IsClosedSystem.latticeDist_le_filtrationDist` | 11.4(a) | both bounds given by the predicate | two lines: 1 ≤ 1, and 0 ≤ 1 for the non-exact r | true as typed |
| `exists_tendsto_sqBusemann` | 12.1(a)–(c) | CAT(0) metric space; speed condition on s, t ≥ 0; ray t ↦ γ(t/c) on [0, ∞) | ℝ: b = cn; c = 0: b = 0 | true as typed |
| `IsClosedSystem.integral_centred_mul_le_sqBusemann` | 12.2(d), 12.3(a), (b), (d) | y_(a/t + m(y)) is (t·y°)_a; z_(a + m(z)) is z°_a; ν joint measure of (y, z) | two lines: −1/4 ≤ b = −1/4 | true as typed |
| `lengthRatio`, `unitStep`, `unitBracket` | 6.2, 12.5 | `toNat` of finite lengths | lr(unitStep S) = len S / len E | agree |
| `isRealisation_unitStep_and_unitBracket` | 6.2(b), 12.5 | same hypotheses as 6.1 | shift_β(unitStep y_β) ≤ [y]; distances equal by rel([y], shift_r[y′]) = I(y, y′, r) | true as typed |

Headline theorems (README Summary) and their Lean statements: the Hadamard space of L² points and its geodesic points (three statements); the shift lattice of lattices, the rate with its bound, modularity and rank–nullity, the saturation, the determinant formula (six); the finite-length closed system and its space X (two); the lattice of a filtration, its Lipschitz bound, the squared Busemann limit and the pairing (four). All sixteen are present; none goes through a stand-in. No declaration is padding by the one-tactic probe: no theorem restates a definition or follows from one library lemma, and every definition is used by a stated theorem.

## Supplier citations

ContinuousRankLatticesAndFiltrations is read at the head of its open pull request (it adds the roadmap; it precedes this one in the merge order), CATZeroSpaces on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, 1.1, 9.1, 9.2, 10.1, 3.1–3.3, 4.2–4.3, 5.1, 7.2(d) | yes | yes | rel, rd, matrix action, A ⊕ B and U^ι, const_c, dilation, m, M, I, d, centring |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | real-valued lattice without bounds; monotone val |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.1, 1.2 | yes | yes | triangle inequality for rel, 1.2(a) |
| 1.4 | ContinuousRankLatticesAndFiltrations 1.2, 5.3 | yes | yes | 5.3 for its two-weight route, not its statement |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.1–1.3 | yes | yes | 1.3(b) holds without ⊤ when val is bounded above |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | 1.3(c) completeness of rd; 1.2(c) closedness of ≤ |
| 2.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete space; gives the Tau Ceti class |
| 2.3 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.1, 1.3, 3.1, 4.2, 4.3, 5.1 | yes | yes | conditions (1)–(6); μ_x; I and d |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | complete and strict are defined apart from finite mass |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | triangle, axioms (ii)–(iv) |
| 3.3 | ContinuousRankLatticesAndFiltrations 9.2, 10.1 | yes | yes | products; contractions under images and preimages |
| 4.1, 4.3, 5.1, 5.2, 7.1, 9.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(A + C, B + C) = rel(A, B + C) is in its route |
| 4.5 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | the route of 1.3(d) uses only 1.2(c) and 1.3(b), as claimed |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.4(a), 9.1, 10.1 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.4, 3.1, 4.3, 5.1 | yes | yes | |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.1, 10.2, 12.3 | yes | yes | 12.3 does not assume finite mass of the ambient system |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 12.1 | yes | yes | |
| 10.1 | ContinuousRankLatticesAndFiltrations 10.1, 11.6 | yes | yes | completion of any measured system, rel-preserving |
| 11.2 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 4.3, 5.1, 10.3, 12.3 | yes | yes | interval [B, A] as the one-coordinate lattice of a sub-quotient |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2, 4.3, 5.1, 6.4 | yes | yes | 6.4(a) density |
| 12.2 | CATZeroSpaces 3.1 | yes | yes | |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3, 4.4, 5.1, 7.2 | yes | yes | 7.2(d): at total rank 1 the shift by −m(y) is centred |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.3, 4.4, 5.1 | yes | yes | d² = M + M − 2M; ν of a dilated pair |
| 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | |

Library names: the 10 Tau Ceti declarations of the supplier contracts were opened at the pin (the CAT(0) class and its comparison and quadruple inequalities, geodesic segments and their uniqueness, the convexity of the squared distance, the Busemann function, its approximants, their convergence and the Lipschitz bound) and say what the routes use; of the Mathlib names, the 19 that are theorems or less common definitions were found at the pin under the names given, among them `Submodule.exists_smith_normal_form_of_rank_eq` (over a principal ideal domain, equal rank), `padicValInt.mul` (for a prime) and `MeasureTheory.Measure.ext_of_Ioc`.

Dependency check, run on the package README against the merge order:

    depcheck: 40 roadmaps, 146 edges, 0 problem(s)

Moves recorded: the Hadamard property of the L² filtrations and the squared Busemann limits were planned by ContinuousRankLatticesAndFiltrationsPartII, which is later in the merge order; they are stated here (2.2 with 2.4, and 12.1) and not cited from it (C01).

## Verified sound

- Declarations read: 55 of 55 (16 theorems, 39 definitions and structures). Targets read: 47 of 47 sections, with their routes. Checks: 117 read; those with a computable value (about 80, at least one in every section that has Checks, listed in the table) recomputed, none false, none vacuous: each negative control separates the stated hypothesis (the one-direction flow for the integrability conditions, the swap and the translation for 1.5(b), the non-exact realisation for 11.3(c) and 11.4, ℓ = 4 for the scalar condition, F₂ for 7.1).
- Locators: 12 of the source's files opened (LSD/LatticeSystem, LSD/ClosedSubmoduleSystem, CG/L2Point, CG/IntegralIdentityIdentity, CG/HstTendstoCoeAtTop, SRI/MatrixZMod, SRI/GeometryPlace, FH/CmpPure, FH/BoundedDegree, FMS/Lift, TFR/SubEqApp, GBE/RelEqPadicValInt). They support the source lines of 1.2, 2.2, 2.3, 3.1–3.4, 4.1, 4.2, 5.2, 7.1, 7.2, 9.1, 10.1 (statement), 11.1, 11.2, 12.1–12.4 and 13.1–13.5 as far as each file is cited, with the two reservations of C03 and C04. The README's remarks about the source were confirmed where I could read them: closed systems over ℤ only; level sets assumed nonempty in 2.3; 4φ in place of 2φ in 13.4(d) (FH/BoundedDegree, AAC26 line 177 there); (e) of 12.3 for points of log index 0 only (SRI/GeometryPlace, AAC26 lines 148–149 there); least upper bounds among all one-coordinate subspaces in the definition of a place (lines 40–41 there); the scalar condition written for any natural number (LSD/ClosedSubmoduleSystem, lines 58–59 there).
- Sibling citations: 26 rows above, all found and all stating what is used. Neighbours named without an edge (ReductiveGroupsPartII, ArithmeticDynamics, AnabelianGeometryAndNonabelianChabauty, TropicalAndBerkovichArithmetic, GibbsMeasuresAndTheIsingModel on main; SlopesOfHermitianVectorBundles, MetzlerMatricesAndPositiveSystems, RealisationOfMatrixRankFunctionals on the board; ClassicalArithmeticCompletion 3.3 and 3.40 on main, both about Smith normal form) exist where the README places them.
- Ownership: no roadmap on main, no open pull request among those I could read, and neither pinned library states shift lattices, lattice or closed systems, the rate, saturation, places or these local heights (searched by object and by name). The only shared objects are those of C01.
- The README's description of the Lean file (Conventions, "Formal statements") matches the file; every Lean name occurs in the README and every name of this roadmap in the README is declared.
- Policy: no `lemma`, no `set_option`, no sorry'd data, no placeholder, no machine path, no pull-request number in the README or the Lean file; the package changes nothing outside its folder and makes no supplier addition (`additions.json` is empty, and none is needed: no gap token, no "must provide").

## Not verifiable

- 10.1 for an arbitrary commutative ring R. The source states it over ℤ, the README's route is an outline of five steps, and the two steps it names as hard are not written out. I could test only the trivial instance. See the first question.
- 2.1(b), the grid estimate, beyond Euclidean space and the three-lines instance: the route is an outline and I did not reconstruct the limit of the telescoping sums.
- The remaining 31 files of the source that the README names were not opened in this pass; their locators (among them those of 1.3–1.5, 2.1, 4.3, 4.4, 5.1, 5.3, 5.4, 8.1, 8.2, 9.2–9.4, 11.3, 11.4 and the tower files of 10.1) were not checked here.
- Whether the Lean file elaborates was not re-run here; I relied on the elaborated types already produced for it.

## Questions for the author

1. 10.1 is stated for every commutative ring R, with the remark that the source's tower lemmas are over any commutative ring. Is the closedness of the image of e under limits, which the route names as one of its two hard steps, also proved in the source without using ℤ? I could not open the tower files to see.
2. In 10.1, e is said to commute with the shifts, with A ↦ tA for t with a right inverse, with (A, B) ↦ A ∩ t⁻¹B and with ⊕. Axiom (L3) has two more operations, (A, B) ↦ tA + B for arbitrary t and A ↦ s⁻¹A. Does e commute with them? The file defining the source's comparison of two lattice systems was not among those I read.
3. Layer 7 and 9.3(a) are conditional on a v-scalar condition with v ≠ 0, and the README says that no closed system in it satisfies one. Is a closed system with v ≠ 0 known to exist independently of the later roadmaps (so that 7.2 is not vacuous for v ≠ 0)? I did not construct one.

## Source issues

- none

## For the human reviewers

- **Scope.** The only source is AAC26, a machine-written, unrefereed Lean development of 2026 (`sources.toml`); the README cites no refereed text, and I found no published statement of shift lattices, closed systems or these local heights.
- **Scope.** Five sections have no source at all (2.4, 4.5, 6.1, 6.2, 12.5; README lines 257, 480, 637, 658, 1097); 6.1 with 6.2 is one of the four headline statements. Their routes are written out and I checked them.
- **Licence.** `IsLatticeSystem`, `IsClosedSystem`, `IsPureSubspace` and `closedLocalRank` in `Suggested.lean` have the same axioms, in the same order, as the structures of LSD/LatticeSystem.lean and LSD/ClosedSubmoduleSystem.lean of GitHub AndrewVSutherland/alpoge-anon-claude (Apache-2.0 per `sources.toml`); the names differ.
- **Not tested.** 31 of the 43 source files the README names were not opened in this pass; the wording comparison rests on the 12 listed under "Verified sound".

<!-- tauceti-roadmap-review {"agent": "claude", "head": "da602782da00feb3fbb0715400d28afe9a5b6ced", "job": "RT-LatticeSystemsWithRealScalingAndPlaces~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
