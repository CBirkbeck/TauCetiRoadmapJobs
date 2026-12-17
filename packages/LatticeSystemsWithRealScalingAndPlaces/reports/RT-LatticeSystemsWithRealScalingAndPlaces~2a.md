<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37233#issuecomment-7809264945 -->
Red team round 2 pass a (claude) of e3f2f19

Verdict: accepted

**Source independence:** 10 source files' statements compared with the sections citing them, and every line and declaration name of `Suggested.lean` compared with all 221 cached files of 1 source, two lines shared (the body of the direct sum, which the definition forces, recorded in the manifest) and no name; largest share AAC26, 42 of 42 sourced sections (5 sections have no source); contents compared with AAC26's folders: independent (its StepRankIntegrals folder is cited from Layers 4, 5, 8, 9, 11, 12 and 13, and no run of layers maps in order onto a run of its folders).

**Research link:** none found in the refereed literature. The README's one source is AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026), a machine-written, unrefereed Lean development; the README names no published result its headlines are stated in or used by. Layers 1–2 and 12.1 are Hadamard-space and Busemann-function theory (README, Scope and ownership).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (no S-numbered remark). Accepted; two small corrections and one format note, none blocking. Both findings of round 1 are repaired, every small correction and format note of the two round-1 passes is settled, and no repair introduced an error. The full pass was run again: every section and every declaration was recomputed, and every supplier section, pinned name and source file touched by the repairs was opened.

## Round 1: finding by finding

| round-1 remark | state at this head | witness |
| --- | --- | --- |
| pass a F01 (P2), Summary defines L² points by square-integrable relative ranks | repaired | Summary, line 3: "with rel(F, shift_r o) and rel(o, shift_r F) integrable in r > 0". On the element of 2.4 (density abs(a)^(−3)), rel = 1/(2r) for r ≥ 1, ∫_1^∞ dr/(2r) = ∞, so it is not an L² point under the new wording, as 2.4 says. No other place has the old wording. |
| pass a F02 (P2), fourth headline false for E = 0 | repaired | Summary, line 10: "of a module of finite positive length"; the same in the Conventions (line 34), 3.1 (line 295), 4.1 (line 390), the Examples of Layers 3 and 4 (lines 362, 484) and the module docstring of `Suggested.lean`. For E = 0, (L6) reads 0 = 1; for E = K, len 1, 6.1 holds. |
| pass a C01, pass b C03, locator of chain and tails | repaired | 3.1, line 297: "LSD/LatticeSystem.lean for the axioms; TFR/ShiftPreorder.lean for chain and tails". Opened: AAC26 TFR/ShiftPreorder.lean lines 45–48 has the two conditions as fields of one predicate on a lattice system; its tails is rel(A, shift_φ o^ι) + rel(shift_(−φ) o^ι, A) → 0, the form of 3.1. |
| pass a C02, pass b C02, "the consumers' numbering" | partly repaired | The two parentheticals in 7.1 and 12.4 are gone. The sentence above the table (line 1244) now says what the left column is, but it points to two texts no reader can open: see C01 below. |
| pass a C03, pass b N02, manifest note on reuse | repaired | `sources.toml`, `version_note`: "No declaration name of it is reused; … the only lines reused are the two of its direct sum". Recomputed: a whitespace-normalised comparison of `Suggested.lean` with all 221 cached files of AAC26 gives exactly those two lines (the binder tail and body of `coordSum`) and no shared declaration name among the 54. "The filed target" and "the plan's locators" are gone. |
| pass a C04, pass b C05, 10.1 and 13.5 and the headlines | repaired | Summary, line 14: "Layers 8–10 … and the local heights of Layer 13 serve later roadmaps and carry no headline"; Conventions, line 36, and the module docstring say the same of 10.1 and 13.5. True of the text: no section of this roadmap uses 10.1 or 13.5. |
| pass a C05, redundant purity hypothesis in 13.3(b) | repaired | 13.3(b), line 1161: "Then S ∩ ker t is pure (5.3(c), (d), with the pure subspace 0 in κ coordinates)". Checked: 5.3(d) with g = t and B = 0 gives S ∩ t⁻¹(0); for S = o², t the first projection, S ∩ ker t = 0 ⊕ o, pure. |
| pass a N01, pass b N03, needs lines | repaired | 4.4 (line 458) lists 3.1; 7.1 (line 678) and 8.1 (line 725) list 4.1; 11.3 and 11.4 (lines 942, 967) list 11.1; 13.5 (line 1218) lists 5.3 and 11.3. The Dependencies paragraphs of Layers 4, 7, 8, 11 and 13 agree. The forward aside in 6.2 is gone. |
| pass b C01, N01, ownership against ContinuousRankLatticesAndFiltrationsPartII | repaired in this package | Line 1306: "Two statements it also makes are owned here, and this roadmap is the one to cite for them …". Opened that roadmap at its open head: its Summary has the Hadamard space of L² filtrations, and its 3.1 has (a), (b) for a pseudometric space and (c) for a CAT(0) metric space, as the parenthesis says. "Merge order" no longer occurs in the README. What remains is in the other roadmaps (For the human reviewers). |
| pass b C04, source of 7.1 and 7.2 | repaired | Lines 686 and 705. Opened: every statement of AAC26 GBE/RelEqPadicValInt.lean is about `(A.pl ℓ).T` for an arithmetic Gaussian geometry A and a prime ℓ (lines 17–45, 69); GBE/HdiagDiagonal.lean line 23 is an induction principle over the identity, diagonal updates, transvections and products. |
| pass b N04, declarations under another layer's comment | repaired | `IsShiftLattice.exists_metricSpace` is under Layer 1, `IsSquareIntegrableLattice` and `latticeDist` under Layer 3, `IsScalarCondition` under Layer 4. The statement for 6.2 and 12.5 stays in Layer 12 because it needs `IsRealisation`; that is a reason. |

## C01 — The table of "the consumers' numbering" still translates a numbering whose text no reader can open

A reader of the roadmap repository who meets the table at lines 1246–1289 is told (line 1244) that the left column is "the numbering §§1–12 of the original statement of this roadmap's results" and that "the descriptions of the planned roadmaps RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII refer to this roadmap in that numbering". Neither text exists for that reader: the roadmap folder carries the README and the Lean file only, and the two planned roadmaps are on main, in an open pull request and on the board under neither name (the board has only the base roadmaps EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals). So the sentence explains the left column by documents of the roadmap's own preparation, which is narrative about how the text came to be, and the same holds for the last sentence of the RealisationOfMatrixRankFunctionalsPartII bullet (line 1240). Round 1 raised this in both passes; the repair removed the two in-text remarks and kept the table.

The author would either drop the table and the two sentences (a roadmap citing this one uses the section numbers, as line 1244 itself says), or keep the list of sections each planned consumer would use, which the three bullets above the table already give. Nothing mathematical depends on it.

## C02 — The source proves the squared Busemann limits of 12.1 for complete spaces, and the source line of 12.1 does not say that the general statement is this roadmap's

Section 12.1 is stated for a CAT(0) metric space in the sense of the Conventions, which does not include completeness, and cites AAC26, CG/HstTendstoCoeAtTop.lean (line 1012). In that file the convergence, the Lipschitz bound and the scaling are proved under the class of CG/IsCompleteCAT0.lean (AAC26, HstTendstoCoeAtTop.lean line 40; the class extends completeness and has the midpoint inequality, IsCompleteCAT0.lean lines 17–19), by a monotonicity argument of its own. The README's statement is nevertheless correct as it stands: its route uses only the Tau Ceti Busemann approximants (any pseudometric space), `TauCeti.convexAlongGeodesics_dist_sq` and `TauCeti.IsGeodesicSegment.dist_sq_le`, none of which asks for completeness, and I recomputed (a)–(d) on ℝ, ℝ², the tripod and c = 0. The other sections say where they go beyond the source (2.3, 7.1, 7.2, 11.3, 11.4, 12.3, 13.3); 12.1 would say it too, for instance: "The source assumes the space complete; the route above does not, and the comparison with `TauCeti.busemann` and inequality (c) are this roadmap's."

## N01 — The docstrings of `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` and `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` cite "README 5.2(c), (d)"; both identities are 5.2(c), and 5.2(d) is the invariance of the rate under scale_t, which neither states. Write "README 5.2(c)".

## The pass

Values on each side were computed from the definitions; "E = K" means the system of 6.1 with E = K a field (len 1), "two lines" the L² filtrations 1_ℓ, 1_ℓ′ of K² with normalised dimension.

### README targets

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, L² points | density abs(a)^(−3); ℝⁿ | 1/(2r) not integrable; Σ max(F_i − r, 0) integrable | agrees with 1.2 | none |
| Summary, four headlines | E = 0; E = K; ι empty in the determinant bullet | excluded by "positive"; len 1; det = 1, v(1) = 0 = rel(0, 0) | sound | none |
| 1.1 | ℝⁿ; ℤ; rank 0 | val(shift_s F) − val F = ns; no shift by 1/2; val(base) ≤ val(shift_1 base) = rank gives rank ≥ 0 | sound | none |
| 1.2 | ℝⁿ; one-direction flow; rank 0 | ρ_FG(r) = Σ max(F_i − G_i − r, 0); max(a − r, 0) + max(b, 0), integrable iff b = 0; shift_r o = o, so F = o | sound | none |
| 1.3 | ℝⁿ; F and shift_s F | Σ δ_(F_i − G_i), mass n; rank·δ_s, first moment s·rank | sound | none |
| 1.4 | ℝⁿ; F − G = c·1; shift_(∓φ) o in rank 1 | Euclidean; n·abs(c) = √n·√n·abs(c); 4φ² = 2φ·2φ | sound | none |
| 1.5 | ℝⁿ; swap; (a + 1, b − 1) | equality coordinatewise; (1, 0) ↦ (0, 1); (0, 0) ↦ (1, −1), neither an L² point | sound | none |
| 2.1 | ℝⁿ; τ = 0; two lines at τ = 1/2 | (1 − τ)F + τG; F ⊓ shift_(−s) G ↑ F as s → −∞; const_(1/2) | sound | none |
| 2.2 | H = γ(τ); three lines | (1 − τ)τ²D² + τ(1 − τ)²D² − τ(1 − τ)D² = 0; 1/4 ≤ 3/4 | sound | none |
| 2.3 | 2.1(b) at H = shift_s F | d(F, M)² + 2s(val F − val M) ≤ τ²D² + 2sτ(val F − val G) for all s, so the slopes agree | sound | none |
| 2.4 | const_e; two lines; density abs(a)^(−3); c = 0 | val = c·e; d² = 2∫_0^1 (1 − r) dr = 1; first moment finite, second infinite; one point | sound | none |
| 3.1 | W = 0; E = K, A = K on (−∞, a] | 0 = 1; max(a − φ, 0), max(−φ − a, 0) | sound | none |
| 3.2 | A, B = K² then ℓ, ℓ′ on (0, 1] | ind 1, 1; 2 + 0 = 1 + 1; rel(A, B) = 1 = 1 − 0 | sound | none |
| 3.3 | Y = ℓ₁, D = ℓ₂; D = 0; coordinate splitting | 1 against 0 (D ⊄ Y); 1 = 1; ind(A ⊕ B) = ind A + ind B | sound | none |
| 3.4 | shift_s o | ind s, d = abs(s) (rank 1 in 1.4(c)) | sound | none |
| 4.1 | S = ℓ on (−∞, 0] | trunc_φ S = K² to −φ, ℓ to 0; rel(trunc_φ S, trunc_φ S′) = φ | sound | none |
| 4.2 | v(1), v(−1); ℓ = 4; ring of characteristic p | v(1) = 2v(1), 2v(−1) = v(1); 4·o = 2·2·o = o against ind(scale_1 o) = −1; q = p gives scale(o) = 0, no such system | sound | none |
| 4.3 | S of 4.1; shift_1 o | rel(o², trunc_φ S) = φ, rel(o², S) = ∞; trunc_φ = identity for φ ≥ −1 | sound | none |
| 4.4 | (C3) twice; E = K | trunc_φ(scale_s scale_t S) = shift_(−s−t) trunc_(φ−s−t) S = trunc_φ(scale_(s+t) S); ind(scale_1 o) = −1 | sound | none |
| 4.5 | ℤ → ℚ | same Sub(ι); ℤ·(1, 0) not distinguished | sound | none |
| 5.1 | scale_t o; o² ∩ scale_(−t) S | bound 0, rel(scale_t o, scale_φ o) = 0 for t ≥ φ; ℓ on (−∞, 0] | sound | none |
| 5.2 | S = K² to −1, ℓ to 0; two lines; kernel ℓ; shift_1 o | N_S = φ then 2φ − 1 ≤ 2φ; rate 2, rel(S, scale_(1/2) S) = 1; 2 + 0 = 1 + 1; 2 = 1 + 1; rate 1 | sound | none |
| 5.3 | the same S; splitting with B = S | N_S(2) = 3 ≠ 2; φ·lr S′ = rel(S′, trunc_φ S) + φ·lr S | sound | none |
| 5.4 | the same S; ℓ on (−∞, −1]; rate(o + X) | sat = o², lr 2; ℓ on (−∞, 0], lr 1; card ι ≤ rate(o + X) ≤ rate(scale_(−t) o) = card ι | sound | none |
| 6.1 | E = K^N; ℤ/4; ℚ; v(q) > 0; (C6) | every axiom on the families (below, Lean table); 2 neither injective nor surjective; q·o = o; qE = E and qE = 0; V_ω = V^n_ω for n > −ω | sound | none |
| 6.2 | E = K; two lines | X a line, abs(c − e); d = 1, ind 1/2 | sound | none |
| 7.1 | t = (1, 2)ᵀ; (1, −1); E = F₂ | st = 1; diagonal of o; o ∩ ker 2 = o | sound | none |
| 7.2 | ℓ; diag(2, 3); [[1, 1], [1, −1]]; v = 0 with E = ℚ; ι empty | 1; 1 + 0; v₂(−2) = 1, v₃ = 0; p·o^ι = o^ι; 0 = 0 | sound | none |
| 8.1, 8.2 | automorphism of E; shift_1 | fixes o^ι, commutes with scale; does not fix o | sound | none |
| 9.1, 9.2 | E = K; E = K², ℓ on (−∞, 0] and on (−∞, −1/2] | chain [0, 1], rank a + 1; 1/2; 1/4, not pure; trunc_1 S ∩ t⁻¹trunc_1 B contains scale_1 o^ι | sound | none |
| 9.3, 9.4 | E = ℚ; ℤ/4; P·o = scale_1 o | trivial condition, q bijective by 7.1 at t = q; neither; quotient killed by P | sound | none |
| 10.1 | system of 6.1; failure of tails | e = identity; e(A) violates (C7) | statement matches the source's comparison structure (TFR/ShiftPreorder.lean lines 50–60); route outlined | none |
| 11.1 | non-exact realisation through ℓ₀ | lr 1/2 = val(line), monotone, r(ℓ₁ + ℓ₂) = o | sound | none |
| 11.2 | finite steps; const_c; s = ⊤ on (−∞, c), ⊥ from c; s ≡ ⊤ | G_(i−1) ∩ scale_(−β_i) r(S_i) = scale_(−β_(i−1)) r(S_i), sum β₁ + Σ (β_i − β_(i−1))·val S_i; shift_c o; shift_c o (left-continuity of closed [V]); rel(U, o) ≥ β for all β | sound | none |
| 11.3 | 1_(ℓ₁), 1_(ℓ₂) non-exact | n(const_1) = shift_1 o ≠ n + n | sound | none |
| 11.4 | exact; non-exact; y′ = const_0 | 1 = 1; 0 < 1; r(⊤) = o = r(y_a) + o, so equality | sound | none |
| 12.1 | ℝ; ℝ²; tripod; c = 0; no completeness | cn − n²/(2t) → cn, (c) an equality; x; ±distance; −d²/(2t) → 0; route uses no completeness | sound | C02 |
| 12.2 | const_c; 1_ℓ | o; K² to −1/2, ℓ to 1/2, ‖1_ℓ°‖² = 1/8 + 1/8 | sound | none |
| 12.3 | z = y; two lines; z = a·1_ℓ′ | 1/4; d² = 1 = 1/4 + 1/4 − 2M gives M = −1/4; ±a/4 on both sides | sound | none |
| 12.4 | σ = g = shift_c | ind 0 against c | sound | none |
| 12.5 | E = K; closed upper bound [V] of the [y_β on (−∞, β]] | shift_c o; V_ω ⊇ y_ω, so [y] is least | sound | none |
| 13.1 | S = r(ℓ), n = ev(1_ℓ′), φ = 1/2; derivation of (a) | 1/4 − 0 or 1/4 − 1/2; rel(P, S) − rel(P, A ∩ P) from two uses of (iii), all terms finite | sound | none |
| 13.2 | S = o, n = shift_c o; S = 0 ⊆ o, n = scale_(−φ) o | c ≤ rel(shift_c o, o) = c; φ = φ·1; rel(P′, P + A) ≤ 2φ·(lr S′ − lr S) | sound | none |
| 13.3 | three lines; S = S′ = S″; projection; diagonal | 0 or −1/2 ≤ 0; equality; 2 ind ≤ 2 ind; c against 2c; lr(tS) = rel(S, scale_1 S) | sound ((a), (b) outlined) | none |
| 13.4 | scale_(±φ) o; shift_c o | 4φ² = 2φ·2φ; c = c | sound | none |
| 13.5 | two lines; const_c; n = ev(a·1_ℓ′); ind n = c ≠ 0 | ±1/4 both sides; 0; ±a/4 both sides; integrand c·val(y_β) not integrable, so ind n = 0 is needed | sound (outlined) | none |
| Downstream consumers, table | the two planned roadmaps | on main, open or on the board under neither name | pointer to texts that do not exist | C01 |

### `Suggested.lean`

The file has no `variable`, `include` or `section` line with hypotheses: every declaration carries its binders, so none can be lost, and each signature was compared with its README statement as written. No Lean was run in this pass.

| declaration | README | instances tried and values | result |
| --- | --- | --- | --- |
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` | restated supplier definitions | compared token for token with the supplier's Lean file at its open head: identical | as claimed |
| `IsStrictCompleteSystem` | 3.1 | the supplier's `IsFiniteMassSystem` without `mass_lt_top` | sound |
| `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist` | 1.1, 1.2, 1.4 | ℝⁿ; base: both integrands 0 | sound |
| `IsShiftLattice.exists_metricSpace`, `.completeSpace_and_isCATZeroSpace`, `.isLUB_range_inf_shift_of_isGeodesicSegment` | 1.4(b), 2.2, 2.1(a) | rank 0: one point; `IsGeodesicSegment` is on [0, 1] with dist = abs(s − t)·dist x y; τ = 0: least upper bound F | sound |
| `coordPower`, `coordSum`, `latticeLogIndex`, `latticesSublattice` | Conventions, 3.1, 3.2 | ι empty: ⊤ = ⊥, ind 0 | sound |
| `IsLatticeSystem` | 3.1 | (L1)–(L7) field by field; (L3) with t·s = 1: tA ∈ L(κ), s⁻¹A ∈ L(κ) | equals the README |
| `IsLatticeSystem.isShiftLattice` | 3.2(c), (a) | A = shift_1 o, B = o: 1 = 1 − 0; rank `Nat.card ι` | sound |
| `IsSquareIntegrableLattice`, `latticeDist` | 3.4 | o: integrands 0 | sound |
| `IsClosedSystem` | 4.1 | (C1)–(C7) field by field | equals the README |
| `IsPureSubspace`, `closedLocalRank`, `scalingRate`, `IsScalarCondition` | 4.2 | ℓ on (−∞, 0]: pure, lr 1, rate 1; v additive on nonzero integers only | sound |
| `IsClosedSystem.rel_scale_eq_mul_scalingRate`, `.scalingRate_sup_add_scalingRate_inf`, `.scalingRate_eq_add_scalingRate_inf_ker`, `.exists_saturation` | 5.2(b), (c), 5.4(a) | S of 5.2: 2 ≤ 2, rel(S, scale_(1/2) S) = 1; 2 + 0 = 1 + 1; 2 = 1 + 1; P = o² | sound (N01 on two docstrings) |
| `levelEval`, `levelBracket`, `finiteLengthDist`, `finiteLengthRel`, `finiteLengthUnit`, `finiteLengthLattices`, `finiteLengthClosed`, `finiteLengthShift` | 6.1 | level of [V] at ω is V_ω (step function v·1_(ω′ ≤ ω), V decreasing); f ∈ shift_s[V] iff f(ω) ∈ V_(ω−s); rel(shift_s o^ι, o^ι) = s·card ι·len E/len E | the intended objects |
| `isClosedSystem_finiteLength` | 6.1(a) | (iv) levelwise; completeness: unions stabilise, at most len + 1 values, regularised at finitely many points; (L4): an integrable monotone integer function vanishes eventually; (C3): scale is the preimage under a bijection; (C5) monotone convergence; (C6) V_ω = V^n_ω for n > −ω; ι empty; E = 0 excluded by `Nontrivial` | sound |
| `IsClosedSystem.rel_coordPower_map_eq` | 7.2 | ι empty; diag(2, 3); second clause by (iii) along pY ⊆ p·o^ι ⊆ o^ι; `ENNReal.ofReal (v det)` with v ≥ 0 | sound |
| `IsRealisation`, `IsFiltrationLattice`, `constFiltration` | 11.1, 11.2 | const_0: n = o | sound |
| `IsClosedSystem.exists_isFiltrationLattice` | 11.2(b) | ν of (y, y) is the diagonal image of μ_y, so ∫ p.1 dν = m(y); 1_ℓ: 1/2 | sound |
| `IsClosedSystem.latticeDist_le_filtrationDist` | 11.4(a) | non-exact: 0 ≤ 1; y′ = const_0: equality | sound |
| `exists_tendsto_sqBusemann` | 12.1(a)–(c) | c = 0: b = 0, constant 0; ℝ: b = cn; `busemann` takes a ray on `Ici 0`, here t ↦ γ(t/c) | sound |
| `IsClosedSystem.integral_centred_mul_le_sqBusemann` | 12.2(d), 12.3(a), (b), (d) | ray t = n(a ↦ y(a/t + m(y))) = n(t·y°); marginals of ν give m(y), m(z); two lines: −1/4 ≤ −1/4; s = 0: dist = t‖y°‖ | sound |
| `lengthRatio`, `unitStep`, `unitBracket`, `isRealisation_unitStep_and_unitBracket` | 6.2(b), 12.5 | lr(unitStep S) = len S/len E over (−1, 0]; ⨆ = ⊤ and ⨅ = ⊥ attained by finite length, so [y] is a lattice; rel([y], shift_r[y′]) = ∫ rel(y_a, y′_(a−r)) da | sound |

Headlines of the README: the four bullets of the Summary. All four are statable at the pins and stated (15 theorems); the docstring names 10.1 and 13.5 as targets that are not headlines. No declaration follows by one tactic or one library lemma, restates a definition or mirrors a Check; the 39 definitions are those the 15 theorems need. None of the theorem statements has a counterpart in the pinned Mathlib or Tau Ceti (no shift lattice, lattice or closed system, and no squared Busemann limit there; `TauCeti.busemann` is for isometric rays).

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | (i)–(iv), no bounds |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.1, 1.2 | yes | yes | 1.2(a): triangle inequality, monotonicity of rel |
| 1.4 | ContinuousRankLatticesAndFiltrations 1.2, 5.3 | yes | yes | the route of 5.3: d(x, z)² ≤ d(x, y)²/s + d(y, z)²/t |
| 2.1 | ContinuousRankLatticesAndFiltrations 1.1–1.3 | yes | yes | 1.3(b) for any real-valued lattice |
| 2.2 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | 1.3(c): (L, rd) complete |
| 2.2 | CATZeroSpaces 1.1 | yes (main) | yes | midpoints with the CN inequality on a complete space |
| 2.3 | CATZeroSpaces 3.1 | yes (main) | yes | geodesically convex sets |
| 2.4 | ContinuousRankLatticesAndFiltrations 1.1, 1.3, 3.1, 4.2, 4.3, 5.1 | yes | yes | conditions (1)–(6); m; I and d |
| 3.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1 | yes | yes | complete and strict defined without finite mass |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | (i)–(iv) and the triangle inequality |
| 3.3 | ContinuousRankLatticesAndFiltrations 9.2, 10.1 | yes | yes | products, powers; rel(tA, tB) ≤ rel(A, B) |
| 4.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 4.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(A + C, B + C) ≤ rel(A, B) |
| 4.5 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 5.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes | yes | route of 1.3(d) |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.4(a), 9.1, 10.1 | yes | yes | 1.4(a): val = length; len/len E is a rescaling |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.4, 3.1, 4.3, 5.1 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel(tA, tB) ≤ rel(A, B) |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.1, 10.2, 12.3 | yes | yes | 12.3 for a strict complete system, finite mass not assumed, rel(A, B) < ∞: here 1 |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3, 12.1 | yes | yes | actions by rank-preserving morphisms |
| 10.1 | ContinuousRankLatticesAndFiltrations 10.1, 11.6 | yes | yes | completion of every measured system |
| 11.2 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 4.3, 5.1, 10.3, 12.3 | yes | yes | one-coordinate lattice of a sub-quotient is the interval [B, A] |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2, 4.3, 5.1, 6.4 | yes | yes | 6.4(a) |
| 12.2 | CATZeroSpaces 3.1 | yes (main) | yes | |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3, 4.4, 5.1, 7.2 | yes | yes | t·x with 0·x = const_0; 7.2(d) centring at total rank 1 |
| 12.3 | ContinuousRankLatticesAndFiltrations 4.3, 4.4, 5.1 | yes | yes | 5.1(c): d² = M(x, x) + M(y, y) − 2M(x, y) |
| 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | |

ContinuousRankLatticesAndFiltrations was read at its open head (the entry before this roadmap in the merge order); CATZeroSpaces and ClassicalArithmeticCompletion (3.3 and 3.40, a comparison in 7.2, no edge) on main. The package makes no supplier addition and leaves no gap. Dependency check, run as prescribed:

```
depcheck: 42 roadmaps, 150 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Verified sound

- Declarations read: 54 (15 theorems, 39 definitions and structures), every line of `Suggested.lean`; 15 `sorry`, one per theorem; no `set_option`, no `lemma`, no sorry'd data, seven imports of single modules.
- Targets read: 47 sections, every line of the README; every Check with a computed value recomputed (table above).
- Locators: the README names 43 source files (42 distinct file names); all are in the source at the pinned commit. Opened this round: LSD/LatticeSystem.lean, TFR/ShiftPreorder.lean, GBE/RelEqPadicValInt.lean, GBE/HdiagDiagonal.lean, FMS/Lift.lean, SRI/ClosedSubmoduleSystemAction.lean, FH/BoundedDegree.lean, CG/HstTendstoCoeAtTop.lean, SRI/GeometryPlace.lean, and CG/IsCompleteCAT0.lean (not cited; opened for C02). The remarks on the source that I tested hold: actions and 13.3(b), (c) with integer matrices, the purity hypothesis on S ∩ ker t in the source's 13.3(b), the reduction over ℤ, mass 1.
- Pinned declarations: the 10 Tau Ceti names and the 16 Mathlib lemma names of the needs lines exist at the pins under those names (`ConvexOn.monotoneOn_rightDeriv` in Analysis/Convex/Deriv.lean, `Submodule.exists_smith_normal_form_of_rank_eq` in LinearAlgebra/FreeModule/PID.lean, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul` in MeasureTheory/Integral/Layercake.lean, `padicValInt.mul` with both arguments nonzero).
- Sibling citations: 30 rows, all found, all stating what is used.
- Ownership: a search of the open roadmaps and main for shift lattices, lattice systems and closed systems over a ring, and squared Busemann limits finds only ContinuousRankLatticesAndFiltrations (which names this roadmap as planned) and its Part II (For the human reviewers).
- Policy: no pull-request number, process word, machine path, gap or "must provide" in the README or the Lean file; every section has a locator or says it has no source.

## Not verifiable

- The outlined routes of 2.1(b), 10.1, 13.3(a), (b) and 13.5 were not re-proved; their statements were matched to the source's machine-checked statements and tested on the instances above.
- That the source's tower lemmas behind 10.1 use no property of ℤ was not checked line by line.
- Elaboration of `Suggested.lean` was not rerun (a read-only pass runs no Lean); the three moved declarations were compared by text.
- LeanSearch near-matches were available for 21 of the 54 declarations only; the others were checked by searching the pinned sources for the objects.

## Source issues

- none

Source independence: 10 source files' statements compared with the sections citing them, and every line and declaration name of `Suggested.lean` compared with all 221 cached files of 1 source, two lines shared (the body of the direct sum, which the definition forces, recorded in the manifest) and no name; largest share AAC26, 42 of 42 sourced sections (5 sections have no source); contents compared with AAC26's folders: independent (its StepRankIntegrals folder is cited from Layers 4, 5, 8, 9, 11, 12 and 13, and no run of layers maps in order onto a run of its folders).

Research link: none found in the refereed literature. The README's one source is AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026), a machine-written, unrefereed Lean development; the README names no published result its headlines are stated in or used by. Layers 1–2 and 12.1 are Hadamard-space and Busemann-function theory (README, Scope and ownership).

## For the human reviewers

- **Scope.** The only source is AAC26, machine-written and unrefereed (`sources.toml`); no refereed source states the headline theorems, and 2.4, 4.5, 6.1, 6.2 and 12.5 have no source.
- **Scope.** The named consumers RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII are planned only: on main, in an open pull request and on the board under neither name (README, Downstream consumers).
- **Licence.** AAC26 is recorded as Apache-2.0 with a NOTICE. `IsLatticeSystem` and `IsClosedSystem` list their axioms in the order of the source's structures; the body of `coordSum` equals the source's (SS/MeasuredSystems/MatrixActionAndDirectSum.lean).
- **Ownership.** README line 1306 claims 12.1 and the Hadamard space of L² filtrations; ContinuousRankLatticesAndFiltrationsPartII (open, later in the order) states both (Summary, 3.1) and names this roadmap a user of its 3.1; ContinuousRankLatticesAndFiltrations' Scope assigns them to Part II.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e3f2f19ffb767d3a9e2e73f0c710e937c2065b53", "job": "RT-LatticeSystemsWithRealScalingAndPlaces~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
