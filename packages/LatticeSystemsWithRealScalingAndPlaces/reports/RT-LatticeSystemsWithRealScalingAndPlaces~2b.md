<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37233#issuecomment-7809794863 -->
Red team round 2 pass b (claude) of e3f2f19

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is mathematics (lattices with a rank function, CAT(0) spaces); the published-mathematics test fails: every headline and every central notion (shift lattices, lattice and closed systems, places, these local heights) is carried only by AAC26, a GitHub repository of machine-written Lean, 2026, not refereed; verified from the manifest and the files themselves. No refereed source found: the README cites none, and five sections (2.4, 4.5, 6.1, 6.2, 12.5) have no source at all.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 8 passages compared with 1 source (7 of its files; it is Lean code without prose, and the README's statements and routes are prose in its own words), none shared; every line and declaration name of `Suggested.lean` compared with the 227 cached files, two lines shared (the forced body of the direct sum) and no name; largest share AAC26, 79 of 79 file locators (43 files) (5 sections have no source); contents compared with AAC26's folder tree: independent (its StepRankIntegrals folder is cited from Layers 4, 5, 8, 9, 11, 12 and 13, and no run of layers maps in order onto a run of its folders).

**Research link:** none found. The README names no published result that its headlines are stated in, are prerequisites of, or are used by; its one source is AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026), an unrefereed Lean development. This rests on the README's References and the source's files.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source of every headline is AAC26, a machine-written, unrefereed Lean repository; no refereed text states these notions. No finding (no S-numbered remark); one small correction and two format notes, none blocking. Every finding, small correction and format note of round 1 is repaired at this head, and no repair introduced an error. The 47 sections and the 54 declarations of `Suggested.lean` were read in full and recomputed on the instances listed below; all hold as stated.

## Round 1: repairs verified

Pass a raised F01 and F02 (P2), C01–C05 and N01; pass b raised C01–C05 and N01–N04.

| earlier remark | repaired passage at this head | state |
| --- | --- | --- |
| a/F01: the Summary defined L² points by square-integrable relative ranks | Summary, line 3: "with rel(F, shift_r o) and rel(o, shift_r F) integrable in r > 0". Retested on the README's element of 2.4 (density abs(a)^(−3)): rel = 1/(2r) for r ≥ 1, not integrable, so not an L² point, in agreement with 1.2 and the Check of 2.4 | repaired |
| a/F02: the fourth headline false for E = 0 | Summary, line 10: "of a module of finite positive length"; the same words now stand in the Checks of 3.1 (line 295) and 4.1 (line 390), the Examples of Layers 3 and 4, the Conventions (line 34) and the module docstring. E = 0: (L6) would give 0 = 1; E = K: len 1, the system of 6.1 | repaired |
| a/C01, b/C03: chain and tails located in a file without them | 3.1, line 297: "LSD/LatticeSystem.lean for the axioms; TFR/ShiftPreorder.lean for chain and tails, as conditions on a lattice system". Opened: the predicate with the two fields `chain` and `tails` is at AAC26, TFR/ShiftPreorder.lean, lines 45–48; its tails is the sum rel(A, shift_φ o^ι) + rel(shift_(−φ) o^ι, A) → 0 of 3.1 | repaired |
| a/C02, b/C02: pointers to "the consumers' numbering" | The two parentheticals of 7.1 and 12.4 are gone; line 1244 now says what the left column is ("it numbers no section of any roadmap") | repaired (N02 below on what is left) |
| a/C03, b/N02: the manifest's "no line reused" | `sources.toml` version note: "the only lines reused are the two of its direct sum (MeasuredSystems/MatrixActionAndDirectSum.lean), forced by defining A ⊕ B through LinearMap.funLeft". Recomputed: a whitespace-normalised comparison of every line of `Suggested.lean` with the 227 cached files of the source gives exactly these two lines and no shared declaration name | repaired |
| a/C04, b/C05: 10.1 and 13.5 neither stated nor excused | Summary, line 14: "Layers 8–10 … and the local heights of Layer 13 serve later roadmaps and carry no headline"; Conventions, line 36, and the module docstring say the same of 10.1 and 13.5 | repaired |
| a/C05: redundant purity hypothesis in 13.3(b) | Line 1161: "Then S ∩ ker t is pure (5.3(c), (d), with the pure subspace 0 in κ coordinates)". Checked: S ∩ t⁻¹(0) with B = 0 pure; on S = o², t the first projection, S ∩ ker t = 0 ⊕ o, pure | repaired |
| a/N01, b/N03: needs lines | 4.4 "3.1, 3.2, 4.1, 4.3"; 7.1 "4.1, 4.2, 4.4"; 8.1 "4.1–4.4, 5.4"; 11.3 "4.4, 11.1, 11.2"; 11.4 "…, 11.1–11.3"; 13.5 "1.2, 5.3, 11.2, 11.3, …"; the Dependencies paragraphs of Layers 4, 7, 8, 11, 13 agree; the forward aside in the route of 6.2 is gone | repaired |
| b/C01, b/N01: ownership against the Part II of the supplier, and the merge-order sentence | Line 1306: "Two statements it also makes are owned here, and this roadmap is the one to cite for them … (its 3.1 has the convergence, the Lipschitz bound and the scaling for rays in any pseudometric space as well). Nothing here depends on that roadmap". Opened that roadmap's 3.1 at its open head: (a), (b) are stated in a pseudometric space, (c) in a CAT(0) metric space, as the sentence says. The merge order is no longer mentioned | repaired (C01 below follows from the new parenthesis) |
| b/C04: the source's setting for 7.1 and 7.2 | Lines 686 and 705: "which has the statement for the closed system at a prime ℓ of an arithmetic Gaussian geometry … The statement for every closed system with the v-scalar condition, and its route, are this roadmap's". Opened: every statement of GBE/RelEqPadicValInt.lean is about `(A.pl ℓ).T` (AAC26, that file, lines 17–46 and 69–70), and the induction principle is at GBE/HdiagDiagonal.lean, lines 23–28 | repaired |
| b/N04: declarations under another layer's comment | `IsShiftLattice.exists_metricSpace` is under Layer 1, `IsSquareIntegrableLattice` and `latticeDist` under Layer 3, `IsScalarCondition` under Layer 4. The elaborated types of all 54 declarations were compared with the README statements again: no binder lost | repaired |

No repair changed a statement, and the sentences the repair added (lines 14, 36, 297, 686, 705, 1161, 1244, 1306, and the manifest note) are each true as checked above.

## C01 — 12.1 states the convergence, the Lipschitz bound and the scaling of squared Busemann limits for CAT(0) spaces only, although its own route proves them in every pseudometric space, and its source line does not say that the source assumes more

The Boundaries paragraph (line 1306) makes 12.1 the statement to cite for squared Busemann limits, and in the same sentence notes that the later roadmap has convergence, the Lipschitz bound and the scaling "for rays in any pseudometric space as well". So the statement of record is the narrower one, and a roadmap that needs the limit on a space that is not CAT(0) cannot cite it. The route of 12.1 shows that nothing is lost by widening: (a) uses only `TauCeti.tendsto_busemannApprox`, the first half of (b) only `TauCeti.lipschitzWith_busemann`, and (d) a substitution; all three library declarations are stated for a pseudometric space with no curvature hypothesis (`TauCeti/Topology/MetricSpace/Busemann.lean`, under `variable {X Y : Type*} [PseudoMetricSpace X]`). Only the concavity of (b) and inequality (c) use CAT(0). The Checks of 12.1 are unchanged by it (on ℝ with γ(t) = ct, cn − n²/(2t) → cn). The change would be: "Let X be a pseudometric space" for (a), the Lipschitz bound and the value at γ(0) in (b), and (d); "if X is CAT(0)" for the concavity and (c). `exists_tendsto_sqBusemann` may keep its bundled CAT(0) form, since the headline is the pairing on X.

The source line (line 1012) gives CG/HstTendstoCoeAtTop.lean without saying that the source proves the convergence under its class of complete CAT(0) spaces (AAC26, that file, line 40: `variable [IsCompleteCAT0 X]`, in force for the limit theorems at lines 80–135), by a monotonicity argument, while 12.1 assumes no completeness and argues through the Tau Ceti approximants. Other source lines of the README say when the route or the generality is its own (2.3, 7.1, 11.4, 12.3); this one would read "the source assumes a complete CAT(0) space; the statement without completeness, and the route through the Tau Ceti Busemann approximants, are this roadmap's".

## N01 — The docstrings of `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` and `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` cite "README 5.2(c), (d)"; both state identities of 5.2(c) only (the README's Lean line says so), and (d), the invariance under scale_t, is in neither.

## N02 — The sentence above the numbering table (line 1244) explains the left column by "the original statement of this roadmap's results" and "the descriptions of the planned roadmaps", two texts a reader of the repository cannot open, and the label and the column header still call it the consumers' numbering although "it numbers no section of any roadmap". The list of sections each planned consumer would use (lines 1240–1242) already carries what a reader can act on; the table could go, or its header could read "Numbering of the first statement".

## The adversarial pass

"Source" means the statement was matched to the cited AAC26 file, which is Lean checked by its kernel. Values left of "=" or "≤" are computed from the definitions, right of it from the stated formula. "L6" is the system of 6.1 with E = K (len 1) unless E = K² is said.

### README targets

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, L² points and four headlines | element of 2.4; E = 0; E = K | 1/(2r) not integrable; (L6) 0 = 1 excluded by "positive"; len 1 | hold | none |
| 1.1 shift lattice | ℝⁿ; ℝ² with shift_s(a, b) = (a + s, b); ℤ; rank 0 | val rises by ns, s; no order automorphism of ℤ raises val by 1/2; rank = val(shift_1 base) ≥ 0 | holds | none |
| 1.2 ρ_FG | ℝⁿ; one-direction ℝ²; rank 0 | Σ max(F_i − G_i − r, 0); max(a − r, 0) + max(b, 0), integrable iff b = 0; reflection at r ↦ −r gives the limit val F − val G | holds | none |
| 1.3 μ_FG | F and shift_s F | ρ_FF(r) = rank·max(−r, 0), μ = rank·δ_0, moved to rank·δ_s; first moment s·rank | holds | none |
| 1.4 distance | ℝⁿ; F = shift_(−φ) o, G = shift_φ o, rank 1; triangle route | Euclidean; μ = δ_(−2φ), d² = 4φ² = 2φ·2φ; ∫_0^∞ ρ_FG(sr) dr = (1/s)∫ρ_FG gives d(F,H)² ≤ d(F,G)²/s + d(G,H)²/t | holds | none |
| 1.5 meets, joins, morphisms | ℝⁿ; swap; (a + 1, b − 1); a ↦ (a, 0) | equality per coordinate; (1, 0) ↦ (0, 1) not L²; base ↦ (1, −1) not L²; isometry onto b = 0 | holds | none |
| 2.1 M_τ, comparison | ℝⁿ; τ = 0; K² two lines, τ = 1/2 | (1 − τ)F + τG with equality in (b); F ⊓ shift_(−s) G ↑ F; join of the shifted meets = const_(1/2) | holds ((b) outlined, source) | none |
| 2.2 Hadamard, geodesic point | H = γ(τ); three lines of K² | right side (1 − τ)τ²D² + τ(1 − τ)²D² − τ(1 − τ)D² = 0; 1/4 < 1/2 + 1/2 − 1/4 | holds | none |
| 2.3 val affine, level sets | H = shift_s F; rank 0 | linear in s on both sides, equal slopes; level at c ≠ 0 empty | holds | none |
| 2.4 filtrations as a shift lattice | const_0; shift; two lines; heavy tail; converse inclusion | val(const_0) = 0; val(shift_s y) = val y + cs; midpoint const_(1/2) at squared distance 1/4 from each end; second moment infinite; (5) gives integrability of val(y_a) − c·1_(a<0) | holds | none |
| 3.1 lattice system | W = 0; L6, A = K on (−∞, a] | 0 = 1; max(a − φ, 0) and max(−φ − a, 0) | holds | none |
| 3.2 log index | L6, ι = 2, lines on (0, 1] | ind 1, 1, 0, 2: 2 + 0 = 1 + 1; rel(A, B) = 1 = 1 − 0 | holds | none |
| 3.3 rank–nullity, splitting | Y = ℓ₁, D = ℓ₂ and D = 0; identity Y ∩ p⁻¹(pD) = D + (Y ∩ ker p) | 1 against 0 without D ⊆ Y; 1 = 1 + 0 | holds | none |
| 3.4 X | shift_s o | ind s, d = abs(s) | holds | none |
| 4.1 closed system | (C1)–(C7) on L6; two lines on (−∞, 0] | (C3) E·1_(ω+t ≤ t−φ) = E·1_(ω ≤ −φ); rel of truncations = φ ↑ ∞ | holds | none |
| 4.2 scalar conditions | ℓ = 4; v(1), v(−1); q·o ⊆ o | scale_1 o = 4·o = 2·(2·o) = o against ind −1; v(1) = 2v(1); −v(q) ≤ 0 | holds | none |
| 4.3 truncation | S = ℓ on (−∞, 0]; scale_0 | rel(o², S) = ∞, rel(o², trunc_φ S) = φ; rel(S, o^ι) = rel(trunc_0 S, o^ι) finite | holds | none |
| 4.4 scaling flow | scale_0 through truncations; L6 | trunc_φ(scale_0 S) = trunc_φ S; ind(scale_1 o) = −1 | holds | none |
| 4.5 restriction of scalars | ℤ → ℚ | same Sub(ι); ℤ·(1, 0) not distinguished | holds | none |
| 5.1 monotone families | scale_t(o); o² ∩ scale_(−t) S | bound 0, rel(scale_t o, scale_φ o) = 0 for t ≥ φ; ℓ on (−∞, 0] | holds | none |
| 5.2 rate | S = K² to −1, ℓ to 0; t = 1/2; g with kernel ℓ; shift_1 o | N_S = φ, then 2φ − 1; rate 2; 1 = (1/2)·2; 2 = 1 + 1; rate 1 | holds | none |
| 5.3 purity | same S; (e) by the splitting | N_S(2) = 3 ≠ 2; rel(S′, trunc_φ S) = φ(lr S′ − lr S) ≤ 0 | holds | none |
| 5.4 saturation | same S; ℓ on (−∞, −1]; rate(o^ι + X) | sat = o², lr 2; sat = ℓ on (−∞, 0], lr 1; card ι by o^ι ⊆ o^ι + X ⊆ scale_(−t) o^ι | holds | none |
| 6.1 finite-length system | sums and images of [V] by pointwise choice; completeness; (L4); E = ℤ/4; v(q) > 0 | f = v·1_(ω′ ≤ ω) shows the level of [V] is V_ω; dominated by lim len(V^n_ω/V^0_ω), integral sup rel(A_n, A_0); integer-valued integrable monotone functions vanish; 2 not bijective; qE = E and qE = 0 force E = 0 | holds | none |
| 6.2 its X | K², K | ind[1_ℓ] = 1/2; d([const_c], [const_e]) = abs(c − e) | holds | none |
| 7.1 injective integer matrices | t = (1, 2)ᵀ; v = 0; t = (1, −1); E = F₂ | st = 1; K = qK = s(tK) = 0; diagonal in kernel; o ∩ ker 2 = o | holds | none |
| 7.2 determinants | ι = ∅; diag(2, 3); det −2; second identity | 0 = v(1); 1 + 0 = v₂(6); v(−2) = v(2); rel(o, pY) = rel(o, p·o) + rel(p·o, pY) | holds | none |
| 8.1, 8.2 actions | automorphisms of E; shift_1 | lengths kept, o^ι fixed; o moved | holds | none |
| 9.1, 9.2 reduction | L6: K on (−∞, a]; K² | rank a + 1; lr 1/2 and 1/4; trunc_1(0) ≠ 0 | holds | none |
| 9.3, 9.4 coefficients | ℚ over ℤ; ℤ/4; rational matrices | q bijective, rel(qX, qY) = rel(X, Y) from (iv) at E = qY; not killed by a prime, 2 not bijective | holds | none |
| 10.1 closed system around a lattice system | lattice system of L6; necessity | e = identity; e carries chain and tails since it commutes with the shifts and keeps rel and o^ι | holds on the instance; statement and comparison operations match the source's structures (TFR/ShiftPreorder.lean, lines 45–60); route outlined | none |
| 11.1 realisations | all lines to ℓ₀ | lr 1/2, monotone, r(⊤) = o by 5.3(e) | holds | none |
| 11.2 n(s) | const_c; s = ⊤ on (−∞, c) and ⊥ from c; 1_ℓ; s ≡ ⊤; finite steps | shift_c o both times; ind 1/2; no closed upper bound since rel(U, o) < ∞; G_(i−1) ∩ scale_(−β_i) r(S_i) = scale_(−β_(i−1)) r(S_i) by purity, ind = β₁ + Σ (β_i − β_(i−1)) val S_i | holds | none |
| 11.3 | non-exact realisation; constants | n(const_1) = shift_1 o ≠ n + n; shift_(max(c, e)) o | holds | none |
| 11.4 Λ | y′ = const_0; two lines, exact and not; meets | hypothesis of (b) holds since r(⊤) = o, r(⊥) = 0; 1 = 1 and 0 < 1; 1 − val(y_β ⊓ y′_(β−u)) ≤ (1 − val y_β) + (1 − val y′_(β−u)) keeps the meet family integrable | holds | none |
| 12.1 squared Busemann limits | ℝ; ℝ²; tripod; c = 0; λ = 0; (c) from the comparison at s = 1/t | cn − n²/(2t) → cn; x; −a on another leg; 0; 0; (1 − 1/t)d(n, γ0)² + c² − 2f_t(n) | holds | C01 |
| 12.2 places, ev | const_c; 1_ℓ; (d) | o; K² to −1/2, ℓ to 1/2, distance 1/2; upper bound by Λ 1-Lipschitz, lower by the reverse triangle inequality at o | holds | none |
| 12.3 pairing | Euclidean model; two lines; Reshetnyak with x₁ = n′, x₂ = n, x₃ = γ t, x₄ = γ′ t | abs⟨y − y′, n − n′⟩ ≤ ‖y − y′‖‖n − n′‖; joint measure (δ_(1/2, −1/2) + δ_(−1/2, 1/2))/2, M = −1/4; the pinned inequality gives exactly the four squared distances of (c) | holds | none |
| 12.4 equivariance | σ = g = shift_c | ind 0 against c | holds | none |
| 12.5 | E = K | Λ(const_c) = shift_c o | holds | none |
| 13.1 bracket | S = r(ℓ), n = ev(1_(ℓ′)), φ = 1/2, from the definition and from (a) | 1/4 − 0 and 0 − 1/4; 1/4 − 0 and 1/4 − 1/2; rel(A ∩ P, S) = rel(A ∩ P, o^ι) since A ∩ P ∩ o^ι ⊆ S | holds | none |
| 13.2 normalisations | o^ι; S = 0 ⊆ o, n = scale_(−φ) o; (e) | ind(n^ι) − rel(n^ι, shift_φ o^ι) → card ι·ind n; φ, sharp; rel(P′, n^ι) − rel(P, n^ι) = rel(P′, P + n^ι) ∈ [0, 2φ·Δlr] | holds | none |
| 13.3 | three lines; projection; diagonal | 0 ≤ 0 and −1/2 ≤ 0; 2 ind n ≤ ind n + ind n; c against 2c | holds ((a), (b) outlined, source) | none |
| 13.4 | scale_φ o, scale_(−φ) o; shift_c o | 4φ² = 2φ·2φ; rel = c = d | holds | none |
| 13.5 heights compute the pairing | two lines; a two-step y of width a with n = ev(1_(ℓ′)); the layer formula; the local identity with G = K² to −φ′, ℓ to c | ±1/4; M(y°, z) = ±a/4 = ∫_0^a h; reflection gives (d(o,F)² − d(H,F)²)/(2ξ); ind(n ∩ G) − ind(o ∩ G) = ±1/4 = h for every φ′ ≥ 1/2 | holds (outlined, source) | none |

### `Suggested.lean`

The file has no `variable`, `include` or `section` line that carries a hypothesis: every binder is in the declaration's own signature. No Lean was run in this pass; each of the 54 elaborated types already produced for the file was compared with its README statement, and none lost a binder.

| declaration | README | instances and values | result |
| --- | --- | --- | --- |
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsStrictCompleteSystem` | Conventions | conditions (i)–(iv) of the supplier's 1.1, (1)–(6) of its 3.1, the axioms of its 9.1 and 10.1, field by field; other namespace than the supplier's file | agree |
| `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist` | 1.1, 1.2, 1.4 | shift s ∘ shift (−s) = shift 0 = id gives surjectivity; one-direction ℝ²: (a, b) passes iff b = 0 | agree |
| `IsShiftLattice.exists_metricSpace`, `IsShiftLattice.completeSpace_and_isCATZeroSpace`, `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment` | 1.4(b), 2.2(a), 2.1(a) with 2.2(b) | rank 0: one point; ℝ: sup_s min(F + τs, G − (1 − τ)s) = (1 − τ)F + τG; the pinned segment is parametrised on [0, 1] | true as typed |
| `coordPower`, `coordSum`, `IsLatticeSystem`, `latticeLogIndex`, `latticesSublattice`, `IsSquareIntegrableLattice`, `latticeDist` | 3.1, 3.2, 3.4 | (L1)–(L7) field by field; `comap_mem_of_mul_eq_one` is s⁻¹A ⊆ W^κ for t·s = 1; ι empty: one lattice, rank 0 | agree |
| `IsLatticeSystem.isShiftLattice` | 3.2(c), (a) | L6 modularity instance: 1 = 1 − 0 | true as typed |
| `IsClosedSystem`, `IsPureSubspace`, `closedLocalRank`, `scalingRate`, `IsScalarCondition` | 4.1, 4.2 | (C1)–(C7) field by field on L6; for E = K and ι = 2, ℓ on (−∞, 0]: pure, lr 1 | agree |
| `IsClosedSystem.rel_scale_eq_mul_scalingRate`, `…scalingRate_sup_add_scalingRate_inf`, `…scalingRate_eq_add_scalingRate_inf_ker`, `…exists_saturation` | 5.2(b), (c), 5.4(a) | S of 5.2: 1 = (1/2)·2, 2 ≤ 2; 2 + 0 = 1 + 1; 2 = 1 + 1; P = o², lr 2 | true as typed (N01 on two docstrings) |
| `levelEval`, `levelBracket`, `finiteLengthDist`, `finiteLengthRel`, `finiteLengthUnit`, `finiteLengthLattices`, `finiteLengthClosed`, `finiteLengthShift` | 6.1 | level of [V] at ω is V_ω; preimage under f ↦ f(· + s) is [V_(·−s)]; rel(shift_s o^ι, o^ι) = s·card ι·len E/len E; len E finite and nonzero under the two hypotheses | the intended objects |
| `isClosedSystem_finiteLength` | 6.1(a) | every field of the three nested structures for finite ι, as in the row of 6.1; ι empty: 0 = s·0 | true as typed |
| `IsClosedSystem.rel_coordPower_map_eq` | 7.2 | ι empty; diag(2, 3) at v₂; v(det p) ≥ 0 so `ENNReal.ofReal` hides nothing | true as typed |
| `IsRealisation`, `IsFiltrationLattice`, `constFiltration` | 11.1, 11.2 | const_0: least closed upper bound o | agree |
| `IsClosedSystem.exists_isFiltrationLattice` | 11.2(b) | ν of (y, y) sits on the diagonal with first marginal μ_y (ν([a, ∞) × ℝ) = val y_a), so ∫ p.1 dν = m(y); 1_ℓ: 1/2 | true as typed |
| `IsClosedSystem.latticeDist_le_filtrationDist` | 11.4(a) | I(y, const_0, r) = ∫_(a>r) val y_a; non-exact realisation 0 ≤ 1; const_0: equality | true as typed |
| `exists_tendsto_sqBusemann` | 12.1(a)–(c) | c = 0: b = 0, Lipschitz constant 0, last clause an equality; ℝ: b = cn | true as typed |
| `IsClosedSystem.integral_centred_mul_le_sqBusemann` | 12.2(d), 12.3(a), (b), (d) | a ↦ y(a/t + m(y)) is t·y°; ∫ p.2 dν = m(z); two lines: −1/4 ≤ −1/4; s = 0: d(o, ray t) = t‖y°‖ | true as typed |
| `lengthRatio`, `unitStep`, `unitBracket`, `isRealisation_unitStep_and_unitBracket` | 6.2(b), 12.5 | lr(unitStep S) = len S/len E on (−1, 0]; a closed upper bound [V] has V_ω ⊇ y_ω; every submodule of `Unit → E` is a power; both distances are the same integral | true as typed |

Headline theorems of the Summary and their Lean statements: the Hadamard space and its geodesic points (3 theorems); the shift lattice of lattices, the rate with its bound, modularity and rank–nullity, the saturation, the determinant formula (6); the lattice of a filtration, its Lipschitz bound, the squared Busemann limit and the pairing (4); the finite-length closed system and its X (2). All 15 are stated, none through a stand-in, and the docstring's sentence "every headline … is stated here" is true. One-tactic probe, by reading: no theorem restates a definition, follows from one library lemma, mirrors a Check or treats a boundary case; each of the 39 definitions and structures is used by a stated theorem. No padding.

### Supplier citations

ContinuousRankLatticesAndFiltrations was read at the head of its open pull request, which adds it and which precedes this roadmap in the merge order (unchanged since round 1); CATZeroSpaces on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, 1.1, 3.1–3.3, 4.2–4.3, 5.1, 7.2(d), 9.1, 9.2, 10.1 | yes | yes | 7.2(d): at total rank 1 the shift by −m(y) is the centred filtration |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | (i)–(iv), no bounds assumed |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.1, 1.2 | yes | yes | 1.2(a): triangle inequality, monotonicity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations 1.2, 5.3 | yes | yes | 5.3 for its route |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.1–1.3 | yes | yes | 1.3(b): nonempty directed sets with val bounded above, in any real-valued lattice |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | 1.3(c): (L, rd) complete |
| 2.2 | CATZeroSpaces 1.1 | yes | yes | midpoints with the CN inequality on a complete space |
| 2.3 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.1, 1.3, 3.1, 4.2, 4.3, 5.1 | yes | yes | conditions (1)–(6); I and d |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | complete and strict are defined apart from finite mass |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv) |
| 3.3 | ContinuousRankLatticesAndFiltrations 9.2, 10.1 | yes | yes | products, powers, contractions |
| 4.1, 4.3, 5.1, 5.2, 7.1, 9.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(A + C, B + C) ≤ rel(A, B), rel(tA, tB) ≤ rel(A, B) |
| 4.5 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | route of 1.3(d) |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.4(a), 9.1, 10.1 | yes | yes | modules of finite length |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.4, 3.1, 4.3, 5.1 | yes | yes | |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.1, 10.2, 12.3 | yes | yes | sub-quotients |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 12.1 | yes | yes | |
| 10.1 | ContinuousRankLatticesAndFiltrations 10.1, 11.6 | yes | yes | completion |
| 11.2 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 4.3, 5.1, 10.3, 12.3 | yes | yes | |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2, 4.3, 5.1, 6.4 | yes | yes | 6.4(a): density of finite-step filtrations |
| 12.2 | CATZeroSpaces 3.1 | yes | yes | |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3, 4.4, 5.1, 7.2 | yes | yes | |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.3, 4.4, 5.1 | yes | yes | 5.1(c): d² = M + M − 2M |
| 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | |
| Boundaries | ContinuousRankLatticesAndFiltrationsPartII 3.1 and Summary | yes (open head) | yes | named as a neighbour, not a supplier |

Library names: the 10 Tau Ceti declarations of the supplier contracts were opened at the pin and say what the routes use (the Busemann function is the supremum of t − d(γ t, x); Reshetnyak's inequality is d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2d(x₁, x₂)d(x₃, x₄), the form 12.3(c) needs). Every backticked name of the README resolves in `Suggested.lean` or at the pins, among them `Submodule.exists_smith_normal_form_of_rank_eq`, `padicValInt.mul`, `MeasureTheory.Measure.ext_of_Ioc` and `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`.

Dependency check, run on the package README against the merge order:

    depcheck: 42 roadmaps, 150 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The package makes no supplier addition (the additions record is empty) and none is needed: there is no gap token and no "must provide" line. Moves recorded: the Hadamard property of the L² filtrations and the squared Busemann limits, which the supplier's Scope assigns to its Part II, are stated here (2.2 with 2.4, and 12.1) because that roadmap is later in the merge order.

## Verified sound

- Declarations read: 54 of 54 (15 theorems, 39 definitions and structures), every line; 15 `sorry`, one per theorem body; no `set_option`, no `lemma`, no sorry'd data, no placeholder.
- Targets read: 47 of 47 sections, every line, with routes; all recomputed (table above).
- Checks: 117 read; every one with a computable value recomputed, none false, none vacuous, none a restatement of a definition.
- Locators: all 43 files the README names are in the source at the pinned commit. Opened in this pass: TFR/ShiftPreorder.lean, GBE/RelEqPadicValInt.lean, GBE/HdiagDiagonal.lean, CG/HstTendstoCoeAtTop.lean, CG/AddBound.lean, CG/Isometry.lean, CG/SubmoduleEqTop.lean (7, of which 5 had not been opened in round 1); they support 1.2, 1.4, 1.5, 3.1, 7.1, 7.2 and 12.1 as cited, with the reservation of C01.
- Sibling citations: 27 rows above, all found and all stating what is used.
- Ownership: searched the roadmaps on main and the 44 open roadmap heads given to this pass for shift lattices, lattice systems with a real shift, closed systems, places and these local heights; the only shared statements are the two the Boundaries paragraph names.
- Policy: no pull-request number, process narrative (apart from N02) or machine path in the README or the Lean file; the pull request changes only the package folder; every section has a locator or says it has no source.

## Not verifiable

- The outlined routes of 2.1(b), 10.1, 13.3(a), (b) and 13.5 were not re-proved in general; their statements match the source's and were tested on the instances in the table.
- 10.1 over an arbitrary commutative ring: the source's existence theorem is over ℤ, and the tower files behind it were not read line by line.
- 36 of the 43 source files were not opened in this pass (12 of them were opened in round 1).
- Elaboration was not rerun (a read-only pass runs no Lean); the elaborated types on record were used.

## Source issues

- none

Source independence: 8 passages compared with 1 source (7 of its files; it is Lean code without prose, and the README's statements and routes are prose in its own words), none shared; every line and declaration name of `Suggested.lean` compared with the 227 cached files, two lines shared (the forced body of the direct sum) and no name; largest share AAC26, 79 of 79 file locators (43 files) (5 sections have no source); contents compared with AAC26's folder tree: independent (its StepRankIntegrals folder is cited from Layers 4, 5, 8, 9, 11, 12 and 13, and no run of layers maps in order onto a run of its folders).

Research link: none found. The README names no published result that its headlines are stated in, are prerequisites of, or are used by; its one source is AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026), an unrefereed Lean development. This rests on the README's References and the source's files.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics (lattices with a rank function, CAT(0) spaces); the published-mathematics test fails: every headline and every central notion (shift lattices, lattice and closed systems, places, these local heights) is carried only by AAC26, a GitHub repository of machine-written Lean, 2026, not refereed; verified from the manifest and the files themselves. No refereed source found: the README cites none, and five sections (2.4, 4.5, 6.1, 6.2, 12.5) have no source at all.

## For the human reviewers

- **Scope.** The only source is AAC26, machine-written and unrefereed (`sources.toml`); the notions shift lattice, closed system and place are defined in no refereed text the README names.
- **Scope.** Sections 2.4, 4.5, 6.1, 6.2 and 12.5 have no source (README lines 257, 480, 637, 658, 1097); 6.1 with 6.2 is one of the four headlines. Their routes are written out and were checked here.
- **Scope.** Both named consumers (RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModelsPartII) are planned only: neither is on main, an open pull request or in the merge order (README line 1238).
- **Licence.** AAC26 is recorded as Apache-2.0 with a NOTICE. `IsLatticeSystem` and `IsClosedSystem` list their axioms in the order of the source's structures, and the two-line body of `coordSum` equals the source's (SS/MeasuredSystems/MatrixActionAndDirectSum.lean).
- **Ownership.** 2.2 with 2.4, and 12.1, are also stated by the open roadmap ContinuousRankLatticesAndFiltrationsPartII (its Summary and 3.1), which says its own statements apply (its README line 1182); this README says it is the one to cite (line 1306).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e3f2f19ffb767d3a9e2e73f0c710e937c2065b53", "job": "RT-LatticeSystemsWithRealScalingAndPlaces~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
