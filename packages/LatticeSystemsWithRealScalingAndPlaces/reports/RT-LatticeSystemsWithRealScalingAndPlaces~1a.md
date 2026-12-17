<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37233#issuecomment-7807021081 -->
Red team round 1 pass a (claude) of da60278

Verdict: needs_changes

**Source independence:** 14 source files' statements compared with the sections citing them, and every line and declaration name of `Suggested.lean` compared with all cached files of 1 source, two lines shared (the forced body of the direct sum, C03) and no name; largest share AAC26, 42 of 42 locators (5 sections have no source); contents compared with AAC26's folders: independent (the Layers do not map one to one onto them: its StepRankIntegrals folder is cited from Layers 4, 5, 8, 9, 11, 12 and 13).

**Research link:** none found. The README's only source is AAC26 (Alpöge, Anonymous, Claude; readable edition Sutherland, 2026), a machine-written, unrefereed Lean development; the README names no published result its headlines are stated in or used by. Layers 1–2 and 12.1 lie within the standard theory of Hadamard spaces and Busemann functions (README, Scope and ownership).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary defines the L² points by square-integrable relative ranks, while 1.2 requires them integrable, and the two conditions differ

   A reader who takes the definition from the Summary gets a strictly larger set than the one every later statement is about, and the name "L² point" invites exactly this reading. In the Summary, line 3, the L² points are "the F with F ≤ shift_s(F) for s ≥ 0 whose relative ranks to the shifted base are square-integrable in the shift parameter". Section 1.2 (line 65) and `IsSquareIntegrablePoint` ask that r ↦ rel(F, shift_r base) and r ↦ rel(base, shift_r F) be integrable on (0, ∞); by 1.3 and 1.4(a) this is the finiteness of the second moment of μ_(F,o), which is where "L²" comes from.

   The README's own Check separates the two. In 2.4, "Non-L² elements" (line 255), 𝔏 = [0, 1] and y_a = 1 − F(a) for the distribution function F with density abs(a)^(−3) on abs(a) ≥ 1. Then val(y_a) = 1/(2a²) for a ≥ 1, so rel(y, shift_r const_0) = ∫_(a>r) val(y_a) da = 1/(2r) for r ≥ 1, and by symmetry rel(const_0, shift_r y) = 1/(2r). Both functions are square-integrable on (0, ∞) (they are bounded on (0, 1) and ∫_1^∞ dr/(4r²) = 1/4) and neither is integrable (∫_1^∞ dr/(2r) = ∞). Every decreasing y satisfies y ≤ shift_s(y). So y is an L² point in the Summary's wording and is not one by 1.2, as the Check says. In the other direction a bounded decreasing integrable function is square-integrable, so the Summary's set strictly contains the right one.

   Smallest repair, in the Summary only: "whose relative ranks to the shifted base, rel(F, shift_r o) and rel(o, shift_r F), are integrable in r > 0 (a second-moment condition, 1.4(a))". On the element above this gives "not an L² point", in agreement with 2.4.

2. **F02** (P2) The fourth headline of the Summary is false for the zero module

   The Summary, line 10, states that "the real filtrations of a module of finite length form a closed system" with no further hypothesis. For E = 0 the module W of functions ℝ → E is 0, every Sub(ι) is {0}, and (L6) would give 0 = rel(shift_1(o), o) = 1: this is the README's own Check in 3.1 (line 294), and the relative size of 6.1 divides by len E = 0. Layer 6 has the hypothesis ("finite positive length", line 601) and so has the Lean statement (`[Nontrivial E]` in `isClosedSystem_finiteLength`); the Summary bullet, which is read alone, dropped it.

   Smallest repair: "of a module of finite positive length" in the Summary bullet. The Checks of 3.1 and 4.1 (lines 295 and 390) use the same short phrase but cite 6.1, whose standing hypothesis covers them.

Two findings, both in the Summary of `packages/LatticeSystemsWithRealScalingAndPlaces/README.md`; five small corrections and one format note, none blocking. The 47 sections and the 54 declarations of `Suggested.lean` were recomputed and are sound as stated.

## C01 — The conditions chain and tails of 3.1 are located in a file that does not contain them

Section 3.1 gives one locator, LSD/LatticeSystem.lean (line 297), for the definition of a lattice system and for the two named conditions. That file has the structure, the log index and the shift-lattice instance, but neither condition. The source defines the pair (every lattice is below its positive shifts; the two relative sizes to the shifted unit lattices tend to 0) as one predicate on a lattice system in TFR/ShiftPreorder.lean (AAC26, that file, lines 45–48), which 10.1 already lists "for the towers"; for closed systems, tails is a field of the structure in LSD/ClosedSubmoduleSystem.lean (lines 36–37). Add TFR/ShiftPreorder.lean to the locator of 3.1 for chain and tails.

## C02 — Three places point to "the consumers' numbering", a numbering that no roadmap a reader can open carries

The parentheticals closing 7.1 ("The consumers' §9(a) names these closed subspaces X and Y", line 686) and 12.4 ("The consumers' §7(d) calls the self-map γ", line 1080), and the table under "Numbering used by the planned consumers" (lines 1244–1289), refer to sections §§1–12 of RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII. The same paragraph says that these roadmaps are planned and that none of them is stated, and neither is on main, an open pull request, or in the merge order. So a reader who looks for "§9(a)" finds nothing, and the two parentheticals read as citations. It would help to drop the two parentheticals (the notation of a text that does not exist explains nothing in 7.1 or 12.4), and either to say in the sentence above the table what the left column is the numbering of, or to keep only the list of sections each planned consumer would use.

## C03 — The manifest's note that no line of the source is reused does not hold for the body of `coordSum`

`sources.toml` says in its version note "No identifier or line of it is reused". A whitespace-normalised comparison of `Suggested.lean` with the cached AAC26 files finds no shared declaration name and two shared lines: the signature tail and the body of `coordSum` (lines 251–252 of `Suggested.lean`) are those of the source's direct sum in SS/MeasuredSystems/MatrixActionAndDirectSum.lean (AAC26, that file, lines 23–24). The formula is the only natural way to write A ⊕ B from `LinearMap.funLeft`, so nothing need change in the Lean file; the note should say what is true, for instance "no identifier is reused, and no line apart from the two-line body of the direct sum, which the definition forces". The README's sentence in the Conventions (identifiers and declaration names only) is accurate as it stands.

## C04 — The end theorems of Layers 10 and 13 are not among the headlines, while the Lean file says every headline is stated

The module docstring of `Suggested.lean` says "Every headline of the README is statable at the pins and is stated here", and this is true of the four bullets of the Summary. Two results that the README itself marks as carrying the difficulty are in neither: the closed system around a lattice system with chain and tails (10.1) and the identity b_y(n) = ∫ h(r(y_β), n) dβ (13.5), which is what ties Layer 13 to Layer 12; local heights do not appear in the Summary at all. Both are statable with the definitions already in the file (10.1 from `IsLatticeSystem` and `IsClosedSystem`; 13.5 with h given by a limit, as b is). If they are meant as headlines, they would go into the Summary and the Lean file; if not, a clause in the Summary saying that Layers 8–10 and 13 are supporting theory would make the docstring's sentence unambiguous. This is offered, not required: the Summary's choice is consistent as it stands.

## C05 — In 13.3(b) the hypothesis that S ∩ ker t is pure follows from the purity of S

Section 13.3(b) (line 1161) assumes "S and S ∩ ker t pure". By 5.3(c) the subspace 0 is pure in κ coordinates, and by 5.3(d) S ∩ t⁻¹B is pure for pure S and pure B; with B = 0 this is S ∩ ker t. The source carries the hypothesis (AAC26, FH/BoundedDegree.lean, line 142), which is presumably why it is here. The statement would read "with S pure (so that S ∩ ker t is pure, 5.3(d))", and 13.3 already lists 5.3 in its needs.

## N01 — Four needs lines omit a section whose axioms the route cites by label

4.4 uses (L5) and (L7) of 3.1; 7.1 and 8.1 use (C1) of 4.1; 11.4 uses r(⊤) = o of 11.1. Each is reached through a listed section (4.1 rests on 3.1, 11.2 on 11.1), so no order changes; adding 3.1, 4.1 and 11.1 to those lines would let each be read alone. In 6.2 the aside "(a) also follows from 13.4(a)" is a forward reference that the route does not need.

## The pass

Sides computed for each statement; "source" means the statement was matched against the cited AAC26 file, which is machine-checked Lean (over ℤ where the README says so).

### README targets

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, L² points | 2.4 element with density abs(a)^(−3) | rel = 1/(2r): ∫ρ² = 1/4 finite, ∫ρ = ∞ | definition differs from 1.2 | R01 |
| Summary, finite length | E = 0 | W = 0, (L6): 0 = 1 | false | R02 |
| 1.1 shift lattice, rank ≥ 0 | ℝⁿ; one-direction flow on ℝ²; rank 0 with identity shifts; ℤ | val(shift_s a) − val(a) = ns, s, 0; no automorphism of ℤ raises val by 1/2 | sound | none |
| 1.2 ρ_FG, reflection, subadditivity | ℝⁿ; (a, b) in the one-direction flow; rank 0 | Σ max(F_i − G_i − r, 0); max(a − r, 0) + max(b, 0), integrable iff b = 0; ρ(−r) − r·rank → val F − val G | sound | none |
| 1.3 μ_FG | ℝⁿ; F = shift_s F′ | Σ δ_(F_i − G_i), mass n, first moment val F − val G; rank·δ_s | sound | none |
| 1.4 distance, (a)–(e) | ℝⁿ; F − G = c·1; F = shift_(−φ)o, G = shift_φ o, rank 1 | Euclidean; rd = n·abs(c) = √n·d; μ = δ_(−2φ), d² = 4φ² = δ·rd with δ = 2φ | sound | none |
| 1.5 meets, joins, morphisms | ℝⁿ; swap and (a + 1, b − 1) on ℝ² | equality coordinatewise; (1, 0) ↦ (0, 1) and (0, 0) ↦ (1, −1), not L² points | sound | none |
| 2.1 M_τ and the comparison inequality | ℝⁿ; τ = 0, 1; K² two lines, τ = 1/2 | (1 − τ)F + τG, equality; M_0 = F; join of meets = const_(1/2) | sound ((b) outlined, source) | none |
| 2.2 Hadamard, geodesic point | three lines of K² | d(H, M)² = 1/4 against 1/2 + 1/2 − 1/4 = 3/4; H = γ(τ) makes the right side 0 | sound | none |
| 2.3 val affine, level sets | ℝⁿ; rank 0 | hyperplanes; level set at c ≠ 0 empty, at c = s·rank contains shift_s o | sound | none |
| 2.4 filtrations as a shift lattice | const_e; 1_ℓ in K²; density abs(a)^(−3); total rank 0 | val(const_e) = ce, val(shift_s y) = val(y) + cs; rel(y, shift_r const_0) = ∫_(a>r) val(y_a); one-point lattice | sound | none |
| 3.1 lattice system | W = 0; 6.1 with E = K | (L6): 0 = 1; rel(A, shift_φ o) = max(a − φ, 0) | sound | C01 |
| 3.2 log index | A, B = K², ℓ / ℓ′ on (0, 1] | ind 1, 1; A ∩ B = o², A + B = shift_1 o²: 2 + 0 = 1 + 1 | sound | none |
| 3.3 rank–nullity, split sequences, powers | Y = ℓ₁, D = ℓ₂ (not nested), D = 0 | 1 against 0; 1 = 1 | sound | none |
| 3.4 the space X | shift_s o | ind s, d = abs(s); ind 1-Lipschitz since rank 1 | sound | none |
| 4.1 closed system | 6.1, S = ℓ on (−∞, 0] | trunc_φ S = K² to −φ, ℓ to 0; rel(trunc_φ S, trunc_φ S′) = φ ↑ ∞ | sound | none |
| 4.2 pure, lr, rate, scalar conditions | ℓ = 4; v(1), v(−1); q·o ⊆ o | 2·S = S and 4·S = scale_1 S contradict ind(scale_1 o) = −1; v(1) = 2v(1); −v(q) ≤ 0 | sound | none |
| 4.3 truncation | S of 4.1; A = shift_1 o | rel(o², trunc_φ S) = φ; trunc_φ A = A for φ ≥ −1 | sound | none |
| 4.4 scaling flow | 6.1, E = K | scale_1 o = K on (−∞, −1], ind −1 | sound | none |
| 4.5 restriction of scalars | ℤ → ℚ | same Sub(ι); ℤ·(1, 0) not distinguished | sound | none |
| 5.1 monotone families | scale_t o; o² ∩ scale_(−t) S | bound 0; ℓ on (−∞, min(t − 1, 0)] ↑ ℓ on (−∞, 0] | sound | none |
| 5.2 rate | S = K² to −1, ℓ to 0; two lines; g with kernel ℓ; shift_1 o | N_S = φ, then 2φ − 1; rate 2, rel(S, scale_(1/2) S) = 1; 2 + 0 = 1 + 1; 2 = 1 + 1; 1 | sound | none |
| 5.3 purity | same S; 0; o^ι | N_S(2) = 3 ≠ 2; lr 0; lr card ι | sound | none |
| 5.4 saturation | same S; ℓ on (−∞, −1]; image under g | o², lr 2; ℓ on (−∞, 0], lr 1; sat(g·sat S) = o = sat(gS) | sound | none |
| 6.1 finite-length system | E = K^N; E = ℤ/4; E = ℚ; v(q) > 0 | (L3), (L4), (C1)–(C7) checked on the families; 2 not bijective; qE = E and qE = 0 force E = 0 | sound | none |
| 6.2 its space X | E = K; E = K² | X a line, d = abs(c − e); d = 1, ind 1/2 | sound | none |
| 7.1 injective integer matrices | t = (1, 2)ᵀ; t = (1, −1); E = F₂, t = 2 | s = (1, 0), st = 1, and adj(tᵀt)tᵀ·t = det(tᵀt); diagonal copy of o; o ∩ ker 2 = o | sound | none |
| 7.2 determinants | ℓ; diag(2, 3); [[1, 1], [1, −1]]; v = 0; ι empty | 1; 1 + 0 = v₂(6); v₂(−2) = 1, v₃ = 0; 0; det = 1, rel(0, 0) = 0 | sound | none |
| 8.1, 8.2 actions | automorphism of E; shift_1 | fixes o^ι, commutes; does not fix o | sound | none |
| 9.1 reduction | E = K | chain [0, 1], rank a + 1; rank ⊤ = card ι | sound | none |
| 9.2 reduction map | ℓ on (−∞, 0] and on (−∞, −1/2] in K² | 1/2; 1/4, not pure | sound | none |
| 9.3 coefficient change | E = ℚ; E = ℤ/4 | trivial condition holds; module not killed by a prime, 2 not bijective | sound | none |
| 9.4 induced actions | automorphism of K² | rank 1/2 kept | sound | none |
| 10.1 closed system around a lattice system | lattice system of 6.1; necessity of chain and tails | e = identity; e transports both | statement matches the source; route outlined | none |
| 11.1 realisations | non-exact realisation through ℓ₀ | lr 1/2 on lines, monotone, r(ℓ₁ + ℓ₂) = o | sound | none |
| 11.2 n(s) | const_c; 1_ℓ; s ≡ ⊤; s = ⊤ on (−∞, 0), ⊥ from 0 | shift_c o, ind c; K², ℓ, 0 with ind 1/2; rel(U, o) ≥ β for all β; o with ind 0 | sound | none |
| 11.3 monotone, translation, joins | 1_(ℓ₁), 1_(ℓ₂) in the non-exact realisation | n(const_1) = shift_1 o ≠ n + n | sound | none |
| 11.4 comparison, Λ | exact and non-exact realisation; const_c | 1 = 1; 0 < 1; abs(c) | sound | none |
| 12.1 squared Busemann limits | ℝ, γ = ct; ℝ²; tripod; c = 0; λ = 0 | cn − n²/(2t) → cn, (c) an equality; x; ± distance to O; −d²/(2t) → 0; 0 | sound | none |
| 12.2 places, ev | const_c; 1_ℓ | o; K² to −1/2, ℓ to 1/2, distance 1/2 | sound | none |
| 12.3 pairing | z = y; two lines; const_c | ‖y°‖² = 1/4; M = −1/4 with equality; 0; Reshetnyak with x₁ = n′, x₂ = n, x₃ = γ t, x₄ = γ′ t | sound | none |
| 12.4 equivariance | σ = g = shift_c | ind ev(shift_c y) = 0 against c | sound | none |
| 12.5 place of real filtrations | E = K | Λ(const_c) = shift_c o | sound | none |
| 13.1 bracket, local height | S = r(ℓ), n = [z], φ = 1/2; n = o | 1/4 − 0 and 1/4 − 1/2; 0 | sound | none |
| 13.2 normalisations | S = o^ι; S = o, n = shift_c o; S = 0 ⊆ o, n = scale_(−φ) o | ind(n^ι) − rel(n^ι, shift_φ o^ι) → card ι·ind n; c; φ, sharp | sound | none |
| 13.3 sums, maps, sections | three lines; S = S′ = S″; projection; diagonal | 0 or −1/2 ≤ 0; equality; 2 ind ≤ 2 ind; c against 2c | sound ((a), (b) outlined, source) | C05 |
| 13.4 squeezed lattices | x = scale_φ o, x′ = scale_(−φ) o; x = shift_c o | 4φ² = 2φ·2φ; rel = c = d | sound | none |
| 13.5 heights compute the pairing | two lines; const_c; S = o², n = scale_c o | ±1/4 on both sides; 0; h = −2c against card ι·c | sound (outlined, source) | C04 |

### `Suggested.lean`

The file has no `variable`, `include` or `section` line: every declaration carries its hypotheses as explicit binders, so none can be lost, and each signature was compared with its README statement as written. No Lean was run in this pass.

| declaration | README | instances tried and values | result |
| --- | --- | --- | --- |
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` | restated supplier definitions | token-for-token equal to the nine declarations of the supplier's Lean file at its open head | same bodies, as claimed |
| `IsStrictCompleteSystem` | 3.1 | equals the supplier's `IsFiniteMassSystem` without `mass_lt_top` | sound |
| `IsShiftLattice` | 1.1 | ℝⁿ; surjectivity of shift s from shift s ∘ shift (−s) = shift 0 = id | sound |
| `IsSquareIntegrablePoint`, `shiftDist` | 1.2, 1.4 | base: both integrands 0; integrands monotone, so measurable | sound |
| `IsShiftLattice.exists_metricSpace` | 1.4(b) | rank 0: one point | sound |
| `IsShiftLattice.completeSpace_and_isCATZeroSpace` | 2.2(a) | metric binder tied by `hd`; ℝⁿ | sound |
| `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment` | 2.1(a), 2.2(b) | `IsGeodesicSegment` is parametrised on [0, 1] proportionally to arclength; τ = 0 gives F | sound |
| `coordPower`, `coordSum`, `latticeLogIndex`, `latticesSublattice` | Conventions, 3.1, 3.2 | ι empty: o^∅ = ⊤ = ⊥, ind 0 | sound (C03 on the manifest note) |
| `IsLatticeSystem` | 3.1 | (L1)–(L7) field by field; (L3): t·s = 1 gives tA and s⁻¹A in L(κ); (L6) with `Nat.card` | equals the README |
| `IsLatticeSystem.isShiftLattice` | 3.2(c), (a) | ι empty: rank 0; second conjunct on A = shift_1 o, B = o: 1 = 1 − 0 | sound |
| `IsClosedSystem` | 4.1 | (C1)–(C7) field by field against the README and the finite-length system | equals the README |
| `IsPureSubspace`, `closedLocalRank`, `scalingRate` | 4.2 | ℓ on (−∞, 0]: pure, lr 1, rate 1 | sound |
| `IsClosedSystem.rel_scale_eq_mul_scalingRate` | 5.2(b) | S of 5.2: rate 2 ≤ 2, rel(S, scale_(1/2) S) = 1 | sound |
| `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` | 5.2(c) | two lines: 2 + 0 = 1 + 1 | sound |
| `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` | 5.2(c) | g with kernel ℓ: 2 = 1 + 1 | sound |
| `IsClosedSystem.exists_saturation` | 5.4(a) | S of 5.2: P = o², lr 2 = rate | sound |
| `levelEval`, `levelBracket`, `finiteLengthDist`, `finiteLengthRel`, `finiteLengthUnit`, `finiteLengthLattices`, `finiteLengthClosed`, `finiteLengthShift` | 6.1 | image of [V] at level ω is V_ω (step function v·1_(ω′ ≤ ω)); rel(shift_s o^ι, o^ι) = s·card ι·len E/len E; shift s then shift t = shift (s + t) | real bodies, the intended objects |
| `isClosedSystem_finiteLength` | 6.1(a) | every field checked for ι finite: completeness by monotone convergence from sup rel(A_n, A₀) < ∞; (L4) from integer lengths; (C6) by gluing on (−n, ∞); E = 0 excluded by `Nontrivial` | sound |
| `IsScalarCondition` | 4.2 | ℤ → R with kernel: no system, no false instance | sound |
| `IsClosedSystem.rel_coordPower_map_eq` | 7.2 | ι empty; diag(2, 3) at v₂; second clause from (iii) along pY ⊆ p·o^ι ⊆ o^ι | sound |
| `IsRealisation`, `IsFiltrationLattice`, `IsSquareIntegrableLattice`, `latticeDist`, `constFiltration` | 11.1, 11.2, 3.4 | const_0: n = o | sound |
| `IsClosedSystem.exists_isFiltrationLattice` | 11.2(b) | ν of (y, y) is the diagonal image of μ_y, so ∫ p.1 dν = m(y); 1_ℓ: 1/2 | sound |
| `IsClosedSystem.latticeDist_le_filtrationDist` | 11.4(a) | non-exact realisation: 0 ≤ 1; y′ = const_0: equality | sound |
| `exists_tendsto_sqBusemann` | 12.1(a)–(c) | c = 0: b = 0, Lipschitz constant 0; ℝ with γ = ct: b = cn; `busemann` of t ↦ γ(t/c) on `Ici 0` | sound |
| `IsClosedSystem.integral_centred_mul_le_sqBusemann` | 12.2(d), 12.3(a), (b), (d) | ray t = n of a ↦ y(a/t + m(y)) = n(t·y°); two lines: −1/4 ≤ b = −1/4; s = 0: dist(o, ray t) = t‖y°‖ | sound |
| `lengthRatio`, `unitStep`, `unitBracket` | 6.2, 12.5 | lr(unitStep S) = len S/len E on (−1, 0] | sound |
| `isRealisation_unitStep_and_unitBracket` | 6.2(b), 12.5 | E = K: X a line; closed upper bound [V] of the [y_β on (−∞, β]] has V_ω ⊇ y_ω; ⨆ = ⊤ and ⨅ = ⊥ attained by finite length | sound |

No declaration follows by one tactic or one library lemma, restates a definition, or mirrors a Check; the definitions are those the fifteen theorems need. None of the fifteen theorem statements has a counterpart in the pinned Mathlib or Tau Ceti.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | real-valued lattice, no bounds assumed |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.1, 1.2 | yes | yes | triangle inequality and monotonicity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations 1.2, 5.3 | yes | yes | 5.3's route gives d(x, z)² ≤ d(x, y)²/s + d(y, z)²/t |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.1–1.3 | yes | yes | 1.3(b): bounded nonempty directed sets |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | 1.3(c): rd-completeness of any real-valued lattice |
| 2.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.3 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets; its Check on geodesic lines |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.1, 1.3, 3.1, 4.2, 4.3, 5.1 | yes | yes | conditions (1)–(6), m, I and d |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | complete and strict are defined without finite mass |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), triangle inequality |
| 3.3 | ContinuousRankLatticesAndFiltrations 9.2, 10.1 | yes | yes | products, powers, contractions |
| 4.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 4.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(A + C, B + C) ≤ rel(A, B) |
| 4.5 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | the route of 1.3(d) uses 1.2(c) and 1.3(b) only, as said |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.4(a), 9.1, 10.1 | yes | yes | 1.4(a) has val = length; len/len E is a rescaling |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.4, 3.1, 4.3, 5.1 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(tA, tB) ≤ rel(A, B) |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.1, 10.2, 12.3 | yes | yes | 12.3 allows infinite mass and needs rel(A, B) < ∞: here 1 |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 12.1 | yes | yes | actions by rank-preserving morphisms |
| 10.1 | ContinuousRankLatticesAndFiltrations 10.1, 11.6 | yes | yes | completion of any measured system |
| 11.2 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 4.3, 5.1, 10.3, 12.3 | yes | yes | one-coordinate lattice of a sub-quotient |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2, 4.3, 5.1, 6.4 | yes | yes | 6.4(a) density |
| 12.2 | CATZeroSpaces 3.1 | yes | yes | |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3, 4.4, 5.1, 7.2 | yes | yes | dilation, ν of dilations, centring at total rank 1 |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.3, 4.4, 5.1 | yes | yes | d² = M(x, x) + M(y, y) − 2M(x, y) |
| 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | |

Dependency check, run as prescribed:

```
depcheck: 40 roadmaps, 146 edges, 0 problem(s)
```

No UPWARD or CYCLE line. ContinuousRankLatticesAndFiltrations is the entry before this roadmap in the merge order and was read at its open head; CATZeroSpaces is on main. The package makes no supplier addition and leaves no gap. ClassicalArithmeticCompletion 3.3 and 3.40, named as a comparison in 7.2, exist on main under those numbers.

## Verified sound

- Declarations read: 54 (15 theorems, 39 definitions and structures), every line of `Suggested.lean`; no `set_option`, no `lemma`, no sorry'd data, 15 `sorry`, all in theorem bodies and one per theorem.
- Targets read: 47 sections, every line of the README; 117 Check items read, and every one with a computed value recomputed (the table above).
- Locators verified: all 43 files the README cites are in the source at the pinned commit; 14 were opened and their statements matched to the sections citing them (1.1, 2.2, 2.3, 3.1–3.4, 4.1, 4.2, 5.2, 7.1, 7.2, 8.1, 9.1, 10.1, 11.4(b), 12.1–12.4, 13.1–13.5). The remarks on the source hold: closed systems over ℤ, the level sets assumed nonempty, (c) and (e) of 12.3 at log index 0 only, 4φ in 13.4(d), the condition at ℓ stated for any natural number.
- Pinned declarations: the 10 Tau Ceti names and the 16 Mathlib lemma names of the needs lines exist at the pins, in the files of those names (the remaining Mathlib entries are standard definitions such as `OrderIso` and `Module.length`); the pinned Tau Ceti has no shift lattice and no squared Busemann limit; `TauCeti.IsGeodesicSegment` is on [0, 1], `TauCeti.busemann` is a supremum of t − d(γ t, x), Reshetnyak's inequality has the form 12.3(c) uses.
- Sibling citations checked: 30 rows above, all found and all stating what is used. The description of ContinuousRankLatticesAndFiltrationsPartII 3.1 in "Boundaries with neighbours" agrees with that package's text.
- Ownership: no roadmap on main or open pull request states shift lattices, lattice or closed systems, or places; the closest (ContinuousRankLatticesAndFiltrations, CATZeroSpaces) are the suppliers, and the first lists these objects as outside its scope.
- Policy: no pull-request number, process narrative or machine path in the README or the Lean file; every section has a locator or says it has no source.

## Not verifiable

- The outlined routes of 2.1(b), 10.1, 13.3(a), (b) and 13.5 were not re-proved; their statements were matched to machine-checked statements of the source and tested on the instances above.
- That the source's proofs over ℤ use no property of ℤ (Layers 4–5, 8, 9.1, 10.1, 11–13 over R): checked for the statements and for the complete routes, not line by line in the tower files behind 10.1.
- Elaboration of `Suggested.lean` was not rerun in this pass (a read-only pass runs no Lean).
- ContinuousRankLatticesAndFiltrationsPartII was read in the last committed text of its board package, which may since have moved.

## Source issues

- none

Source independence: 14 source files' statements compared with the sections citing them, and every line and declaration name of `Suggested.lean` compared with all cached files of 1 source, two lines shared (the forced body of the direct sum, C03) and no name; largest share AAC26, 42 of 42 locators (5 sections have no source); contents compared with AAC26's folders: independent (the Layers do not map one to one onto them: its StepRankIntegrals folder is cited from Layers 4, 5, 8, 9, 11, 12 and 13).

Research link: none found. The README's only source is AAC26 (Alpöge, Anonymous, Claude; readable edition Sutherland, 2026), a machine-written, unrefereed Lean development; the README names no published result its headlines are stated in or used by. Layers 1–2 and 12.1 lie within the standard theory of Hadamard spaces and Busemann functions (README, Scope and ownership).

## For the human reviewers

- **Scope.** The only source is AAC26, machine-written and unrefereed (`sources.toml`); no refereed source states the headline theorems, and sections 2.4, 4.5, 6.1, 6.2 and 12.5 have no source at all.
- **Scope.** The two named consumers (RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModelsPartII) are planned only: neither is on main, an open pull request, or in the merge order (README, "Downstream consumers").
- **Licence.** AAC26 is recorded as Apache-2.0 with a NOTICE. `IsLatticeSystem` and `IsClosedSystem` list their axioms in the order of the source's structures, and the body of `coordSum` equals the source's (SS/MeasuredSystems/MatrixActionAndDirectSum.lean).
- **Ownership.** 12.1 and the Hadamard space of L² filtrations (2.2 with 2.4) are also stated by the board package ContinuousRankLatticesAndFiltrationsPartII (its 3.1 and Summary), later in the merge order; the supplier's Scope assigns the CAT(0) cone of L² filtrations to that Part II.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "da602782da00feb3fbb0715400d28afe9a5b6ced", "job": "RT-LatticeSystemsWithRealScalingAndPlaces~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
