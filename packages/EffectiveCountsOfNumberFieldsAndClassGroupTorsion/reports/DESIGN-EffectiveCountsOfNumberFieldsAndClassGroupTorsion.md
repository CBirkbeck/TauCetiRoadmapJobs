# DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsion

Design of EffectiveCountsOfNumberFieldsAndClassGroupTorsion, a new roadmap and the base of its own Parts II and III: 6 layers, 19 targets, 48 tests and 1 gap, planned here as a section of its own. Deliverables: `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/design/README.md`, `design/plan.json`, `sources.toml` (one key, LSABC26, locator and cited_for updated), and this report.

## What the design covers

All six filed sections (§§1–6) are planned, with the filed numbering kept as layer numbers and the filed letters in the section headings (the convention of the PolynomialsInWittCoordinates design), so Part II's citations translate mechanically.

| Filed | Design |
|---|---|
| §1(a) index, Ind(a) | 1.1 (a), over any algebraically closed A of characteristic 0 (G2) |
| §1(b) Cl(K)[l] | Conventions: ArithmeticStatisticsPartIV §3.1 h_l(K), imported (C2); no section |
| §1(c) U(d, m), A, B | 1.2 (c) |
| §2(a) places | 2.1 (a) |
| §2(b) sizes, relations over S | 2.2 (b) |
| §2(c) tangent spaces | 2.3 (c), with (iv) differences and (v) coordinates at rest added for 5.2 |
| §2(d) bounded-height relations | 2.4 (d) |
| §2(e) log tangent norm, Λ_x | 2.5 (e) |
| §2(f) short vectors, families | 2.6 (f) |
| §2(g) slow vectors, rigid points | 2.7 (g), with closeness defined there |
| §2(h) σ_X, items (i)–(v) | 2.8 (h), items (i)–(v) |
| G1: growth scales | 2.9 (new, no letter) |
| §3 the input | 3.1, the proposition 𝒮 |
| §4(a), (b) | 4.1 (a), 4.2 (b) |
| §5(a), (b) | 5.1 (a), 5.2 (b), for every growth scale |
| §6(a)–(c) | 6.1 (a), 6.2 (b), 6.3 (c), for every growth scale; σ_X forms are Checks |

So Part II's "Part I §2(h)(iii)" is 2.8(iii), "Part I §6(c)" is 6.3, "Part I §3" is 3.1, and "Part I §1" is Layer 1.

### Decisions

- **G1 (growth scales).** 2.9 defines growth scales exactly as the source's GrowthScale (dim ≤ σ, 2 ≤ dim, doubling, σ^dim ≤ next). Layers 5–6 are stated for every scale. I recomputed every numerical step of the routes for a general scale; they use only σ(s) ≥ 2, σ(s+k) ≥ σ(s)^(2^k), strict monotonicity and the tower step 2.9(iii) (rows below). σ_X with dim(s) = 2^(s+1) is a scale (2.9(iv)), and its forms are Checks of 5.1, 5.2, 6.1 and 6.3.
- **G2 (the ambient field).** 1.1 is stated for every algebraically closed A of characteristic 0. The only step that needs more than A = AlgebraicClosure ℚ is the existence of γ moving an embedding in 1.1(iii); it uses Mathlib `algebraicClosure` (an algebraic closure of ℚ inside A, `algebraicClosure.isAlgClosure`, hence normal) with `AlgHom.liftNormal`, and Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean) to extend to Aut(A/ℚ), including transcendental A such as ℂ.
- **The index (new owner found).** ArithmeticStatisticsPartV §3.9 (on main) defines the index of a permutation, ind(g) = n − #orbits = Σ (length − 1), with conjugation invariance. 1.1 defines ind(K, γ) as that index of τ ↦ γ∘τ and proves its own facts (bounds, vanishing, isomorphism invariance, Ind(a)) from §3.9's identity #moved − #nontrivial cycles. The triage did not name this owner.
- **C1–C5, C9.** Embedded fields: ArithmeticStatisticsPartI §0.7. Torsion: ArithmeticStatisticsPartIV §3.1. Unramified outside m: Mathlib `Algebra.IsUnramifiedIn` at (p) for p ∤ m, the convention of ArithmeticGaloisDuality §R02.3.1; finiteness of U(d, m) for m ≥ 1 is §R02.3.1's Hermite theorem; the discriminant criterion is Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn` (the exact Mathlib name, rather than `not_dvd_discr_iff_forall_mem`). Heights on ℚ: Tau Ceti `NumberField.absLogHeight₁_ratCast` and Mathlib `Rat.logHeight₁_eq_log_max`, `Height.logHeight₁_sub_le` with `NumberField.totalWeight_eq_finrank`. Towers: Tau Ceti `Nat.tower`. C9: 3.1 omits the source's class WittVanishing.HasSmallInterpolants, which has an instance for every number field (Range.lean extraction lines 79–88).
- **C5, towers and ExplicitConsequencesOfAbc.** That roadmap is still a pull request (#7171, draft) and only states monotonicity of towers, which Tau Ceti `Nat.monotone_tower` already has. It is not cited. The new tower inequality 2.8(v) is stated here and the README says it belongs beside `Nat.tower`.
- **C6 (sizes).** EffectiveVojtaInequalities is a blocked target with no design or package on the board, so this roadmap owns sizes (2.2). TruncatedCountingAndTheAbcConjecture (#5542, open) uses the length L(P) of an integer polynomial, the coefficient sum, but not the size; it is a pull request, so it cannot be cited, and size is a different notion (degree and length together).
- **C7 (letters).** Orders are o_l, box exponents η, the injection j, house bound λ, tangent spaces 𝒯_g (towers keep T_k), automorphisms γ, the extra index set ι′ (κ stays a degree), the natural of §3's hypothesis 3 is r. The letter e is Euler's number and e(𝔭 | p) a ramification index only.
- **C8 (locators).** Files by path below src/ and declarations by name, no line numbers, in plain text (not backticks), so that they are not read as Lean names of the library.
- **C10 (places).** 2.1 indexes places by Tau Ceti `TauCeti.GlobalNumberFields.Place` (no second place type) and defines the step-normalised absolute value from Mathlib `IsDedekindDomain.HeightOneSpectrum.adicAbv` with base p^(1/e(𝔭 | p)); it states the comparison with Mathlib `NumberField.HeightOneSpectrum.adicAbv` and Tau Ceti `normalizedAbsValue`.
- **§3 as a proposition.** 3.1 defines 𝒮 and proves four elementary properties (B ≥ 1 and ℓ > 0; empty τ; the bracket 1 at ℚ; monotonicity). Layers 5–6 state "Assume 𝒮" in their statements. The Conventions bullet "Routes" says 𝒮 is the one statement without a route and that the roadmap plans no proof of it. This is the pattern of a stated conjecture with conditional consequences (as ExplicitConsequencesOfAbc does with abc).
- **5.1 route.** The application of 𝒮 is the source's; the rest is this roadmap's pigeonhole argument (the source uses an adelic Siegel lemma, exists_ne_zero_isShort_map_eq_zero). Every step was recomputed (row 5.1).
- **4.1 over ℚ.** The source states it over ℚ only and every use is over ℚ; it is not narrowed.

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(i) bounds and vanishing of ind(K, γ) | K = ℚ(∛2) under S₃; identity | transposition: 3 − 2 orbits = 1; 3-cycle: 3 − 1 = 2 = n − 1; identity 0 | holds | none |
| 1.1(ii) isomorphism invariance | ℚ(∛2) and ℚ(ω∛2) in A | same S₃ action by conjugation, index sets {0, 1, 2} for both | holds | none |
| 1.1(iii) Ind(a) | ℚ (n = 1); ℚ(√2); cyclic cubic; A = ℂ | ℚ: all indices 0; ℚ(√2): {0, 1}, Ind(2) fails; cyclic cubic {0, 2}: Ind(2) holds, Ind(3) fails; moved-points model gives 3 (refuted), cycle-count model gives 1 | holds | route for transcendental A added (Tau Ceti extension) |
| 1.2(i) unramified outside m | m = 0; ℚ(√2), m = 1, 2; ℚ(√−3), m = 6 | m = 0 vacuous; disc 8: 2 ∤ 1 so not outside 1, outside 2; disc −3: 3 divides 6 | holds | m = 0 case stated |
| 1.2(ii) U(d, m) | U(2, 2), U(2, 1), U(0, m), U(2, 0) | 4 fields (discs 1, −4, 8, −8); {ℚ}; empty; infinite | holds; finiteness needs m ≥ 1 | hypothesis m ≥ 1 kept, U(2, 0) as Check |
| 1.2(iii) constants | B(d, l, n) vs A(dl+1, n); n = 0 | (dl+1)+40 = dl+41; T₄(1): T₁ = 2, T₂ = 4, T₃ = 16, T₄ = 65536 | holds | none |
| 2.1 step normalisation | ℚ(i) at (1+i); ℚ at 2, 3, ∞ | ord(2) = 2, step = (log 2)/2, abs value 1/2 = abs_2(2); (1/2)^(e·f) = (1/2)^2 = 1/4 = N^(−2); 12: 1/4, 1/3, 12, product 1 | holds | none |
| 2.2 sizes | 2X²+2X+2; X − 12; X² − 2; product and sum rules on X ± 1 | sums 6 (size 3), 13 (size 4), 3 (size 2); (X+1)(X−1): sum 2 ≤ 4; X + X: sum 2 ≤ 4 | holds | none |
| 2.3 tangent spaces | y = 12; y = (12, 144); y = 0 with g = 0; (iv) with g = 1 | T_g(12) = ℚ (g ≤ 3), 0 (g ≥ 4); (12,144): ℚ², line (1, 24) for g = 2, 3, 0 for g ≥ 4; g = 0: relations are ±1, so u = 1 is tangent at 0; X_d − X_a + X_b has sum 3 > 2 | holds with g ≥ 1 in (ii) and g ≥ 2 in (iv) | hypotheses g ≥ 1, g ≥ 2 stated |
| 2.4 bounded-height relations | empty tuple; H < 0; (t, t²); φ non-injective | nonzero constants never vanish; heights ≥ 0; X₂ − X₁²; X₁ − X₂ with φ constant becomes 0 | subfamily claim false without injectivity | "injective" added |
| 2.5(i) simple poles | x = (3, 9) at 3; ρ < 0 | ξ = (1/3, 2/3): c = 1/3, abs_3(c) = 3 ≤ 3, residual 0, norm 1; ξ = (1/3, 0): minor 2/3 has abs 3, and no c ∈ ℤ₃ with 1/3 − c ∈ ℤ₃; ρ < 0: both sides false | holds for ρ ≥ 0 | stated for ρ ≥ 0 |
| 2.5(iii), (v) lattice | 12, 18, 8, 4 over ℚ | r(12) = 3, r(18) = 6 (ord₂ = 1, ord₃ = 2 units), r(8) = 2 (ord 3 odd), r(4) = 1 (ord 2 even) | holds | none |
| 2.5(iv) forgetting coordinates | x = (3, 9) restricted to the first coordinate | (1/3, 0) has norm 3, its first coordinate alone norm 1 ≤ 3 | holds | none |
| 2.6 short families | axes; x = 12; empty family | quotients e_l, norm ≤ 1, total 0; u = 4: 4/12 = 1/3 = e^(−log 3); empty family total 0 ≤ ℓ iff ℓ ≥ 0 | holds | none |
| 2.6 independence of members | u/x independent implies u independent | u ↦ u/x is linear, so a relation among the u_t maps to one among the u_t/x | holds | none |
| 2.7 rigid points | 12 at e^η = 3 and 3.1; (12, 144) at η = 0 and (0, log 2); y = 0; ι empty | 12·e^(−η) = 4 allows v = 4 (not rigid), 12/3.1 ≈ 3.87 < 4 (rigid); (12,144): min(12, 6) = 6 ≥ 4, v = (4, 96) slow, not rigid; min(12, 3) = 3 < 4, rigid; 0 rigid for all η; R = {()} | holds | Checks added |
| 2.7(ii) short to slow | y_l = 0 coordinate, g = 0 | g = 0 allows u_l ≠ 0 at y_l = 0, which the box forbids | needs g ≥ 1 | hypothesis kept |
| 2.8 σ_X | X = 0, s = 0, 1, 2; (iii) at X = 1, 2; (iv) at X = 0, s = 0, k = 0, x = 4; (v) at k = 0, 1 | 2, 16, 2^64; X = 1: 3 > 1 fails, X = 2: 4 ≤ 4; 4·T₁(2) = 16 ≤ T₁(16) = 65536; 2^t·2^y = 2^(y+t); 2·2 ≤ T₂(1) = 4 | holds; (iii) needs X ≥ 2 | Check added |
| 2.9 growth scales | σ_X at s = 0; s ↦ 2^(s+1); σ(s) = 2 in the level inequalities | dim 2 ≤ X + 2, 4 ≤ 4, (X+2)² ≤ (X+2)⁴; 16 > 8; (8·2)^20·3 = 3·2^80 ≤ 2^82, 3·4 = 12 ≤ 16 ≤ σ(s+2) | holds | none |
| 3.1 𝒮 and (a)–(d) | F = ℚ, ℚ(i); B = 0; τ = ∅ | bracket 1 at ℚ; at ℚ(i) λ + (1 + log 2)^κ + log 2 (log 4 / 2); B = 0 gives 0 ≥ bracket·Q^κ ≥ 1, impossible; empty family length 0 < ℓ | (a)–(d) hold | none |
| 3.1 faithfulness | the source's declaration and the definitions it uses | hypotheses 1–6 and the conclusion match term by term (Main.lean extraction lines 295–300, standing lines 108–109 and 234–236); Defs.lean 114–122 (norm), 265 and 276–278 (short), Tangent.lean 51–52 with Jacobian.lean 26–28, Hypersurface.lean 32–34, Place/Basic.lean 59–78; heights are Mathlib's absLogHeight₁ (Absolute.lean 12) | agrees | none |
| 4.1 | κ = 0; k = κ = 1; k = 0; H = 1, k = κ = 1 | U = ∅; heights ≤ 2H, 3e^(4H) ≤ e^(98H); empty tuple has no relation; #S ≤ (3e²)² ≈ 493 ≤ e^10 | holds (route constant 5) | none |
| 4.2 | R = Y = 1; ±2; R = 4 with 1, 1.1, 1.2 | 11 values; same integer part, 4R > 2; ⌊8 log 1.1⌋ = 0 (8·0.0953 = 0.76), ⌊8 log 1.2⌋ = 1 (1.46), 4·0.1 ≤ 1 | holds; sign needed | Check added |
| 5.1 | σ(s) = 2; α = ∅, n = 3; x_(c(a)) = 12 | 𝒮 hypotheses: 2 ≤ 2^4, 3·2^80 ≤ 2^256 ≤ σ(s+8), Q^κ ≤ L ≤ 2L; #M ≥ e^(2L)/216 > 1 once L > 2.69 (L ≥ 2^κ); q = 6 ≤ e^(2 log 12) = 144; n − 1 − #α(2b+1) ≥ 2 from #α(2b+1) + 2 < n | holds | none |
| 5.2 | σ(s) = 2, #ι = 2; all points equal | σ(s+4) ≥ 2^16: M₀ = 2(σ(s+4)+1) ≤ σ(s+4)², M₀ + M₀² ≤ σ(s+4)^5 ≤ σ(s+7); heights (2·2+1)L = 5L; 2·5 + 2 = 12 < σ(s+4) + 1; equal points: X₀ − X₁, height 0 | holds | none |
| 5.2 closeness direction | η = 0, L = log 2, points 1 and 2 | 2·abs(2 − 1) = 2 ≤ 2; 2·abs(1 − 2) = 2 > 1 | asymmetric | definition says "close to", Check added |
| 6.1 | κ = T₂(σ(s+16)) ≥ 16, Q = 49(κ+1)^k | log₂ 49 ≈ 5.61 ≤ 6; κ(6 + κ²) ≤ κ⁴ for κ ≥ 3; κ⁴ = 2^(2^(σ′+2)); σ′ + 2 ≤ σ(s+22); 49(κ+1)^k·L/Q = L | holds for every scale | none |
| 6.2 | L = 36σ; classes | 18σL = L²/2; L²/2 ≤ e^L; ∏ e^(η+2L)·e^(#ιL) = e^(3#ιL + Ση) | holds | none |
| 6.3 | σ(s) = 2; ι empty; η very negative | 3σ² = 12 ≤ σ(s+2); e^(3σL₀) ≤ 4^(3σL₀) = 2^(6σL₀); 6σ ≤ 2^(σ(s+25)); e^(3σ·H/(3σ²)) = e^(H/σ); 0 is rigid for all η, bound below 1 once η < −log T₄(σ(s+26)) − H/σ(s) | holds; η ≥ 0 needed | negative-control Check added |

Generality in both directions: every statement is at the source's generality or wider (A in Layer 1, growth scales in Layers 5–6). No Lean carrier exists yet; the PKG chooses carriers at the same generality.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs and follow-ups

- The planned Parts II (targets §§7–13) and III (§14) are this roadmap's continuations; their triage is separate. Part II should cite this design's numbering (table above).
- A roadmap that proves 𝒮 from the Witt-vanishing theory (the open targets on prime vanishing state the engine, not 𝒮) would remove the hypothesis of Layers 5–6. It is not planned here.

## Gaps

One, planned as a section of its own:

- `step-normalised-places` → 2.1. Tau Ceti has the place type and the product-formula normalisation, Mathlib has `adicAbv` for every base, but neither has the absolute value p^(−ord/e) that restricts to abs_p, with its order, step and restriction rules. The natural owner, GlobalNumberFields, is a completed roadmap, so it is planned here; the README says where it belongs.

## Ownership

- **Roadmaps on main and open heads** (`roadmaps grep`, case-insensitive): "growth scale|GrowthScale" (only unrelated uses in CertifiedModularFunctionComputation and SieveMethodsAndPrimePatterns); "log tangent|short family|slow log|rigid rational|relation tangent" (none of these objects); "hypersurface of (bounded|small) degree and height|relation of degree … and height" (no match); "Zariski tangent space|tangent space to the relations" (only scheme-theoretic tangent spaces); "rigid points|slow tangent" (rigid analytic points only); coefficient-sum and size patterns (TruncatedCountingAndTheAbcConjecture's length L(P), noted above); "adelic norm|AdelicNorm" (adelic group norms, unrelated); Malle index patterns (ArithmeticStatisticsPartV §3.9, now cited; FiniteGroupInvariants Layer 8 cites the same section).
- **Supplier stability.** `roadmaps overlaps` on ArithmeticStatisticsPartI, PartIV, PartV and ArithmeticGaloisDuality: the open pull requests that change them (#4629 for PartI; #3027 and #7247 for ArithmeticGaloisDuality) keep §0.7 and §R02.3.1 with their headings and the Hermite item (checked with `roadmaps show --pr`). PartIV and PartV have no open changes.
- **Open pull requests of the brief's list.** GlobalNumberFields (#1339) revises regulator bounds and order Picard functoriality, nothing on places. LatticeSystemsWithRealScalingAndPlaces is about abstract lattice systems. ExplicitConsequencesOfAbc is not cited (above).
- **Board.** No package on the board or in the board-packages index states these objects; AdelicHeightsAndSuccessiveMinima and TruncatedCountingAndTheAbcConjecture hold only review reports of roadmaps nested elsewhere.
- **Library.** Mathlib and Tau Ceti at the pins have no step-normalised absolute value, no size, no tangent space to relations, no log tangent norm, no rigid points and no growth scales (grep by object). Tau Ceti has `Nat.tower`, the place type and the automorphism extension, which are cited.

## Sources

LSABC26 only, at commit 6b1a33c. All files cited by the README are in the worker's cache and were read there; the key ones re-read for this design: Place.lean, Place/Basic.lean, TorusLocalHeight.lean, Size/Polynomial.lean, Ball.lean, Combination.lean, Tangent.lean, Jacobian.lean, Hypersurface.lean, Adelic/Norm.lean, Adelic/Duality.lean, TangentVectors/Defs.lean, TangentVectors/Main.lean, RigidPoints.lean, Scale.lean, Ackermann.lean (blob extraction), CardBound.lean, Subfield.lean, PermutationIndex.lean, FieldCounts.lean, Bounds.lean, Discriminant/Basic.lean, House/Ball.lean, Height/Absolute.lean. Witness lines (raw extraction line = file line + 4): RigidPoints.lean 70–76, 121–122, 137–144, 198–202, 247–250, 286–287, 319–320; Main.lean 295–300; Defs.lean 114–122, 127–128, 265, 276–278; Scale.lean 46–56, 287–289, 329–333; Ackermann.lean (html) 870, 984–986; CardBound.lean 162–164; Hypersurface.lean 32–34, 80–82; Subfield.lean 18–19, 32–34; Discriminant/Basic.lean 103. Nothing is requested: `needs-references.toml` is not written. No passage is copied.

## Checks run

- **Direction** (`gate --candidate … --only EffectiveCountsOfNumberFieldsAndClassGroupTorsion`):

```
candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsion is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
depcheck: 50 roadmaps, 175 edges, 0 problem(s)
```

- **Sections** (`gate --sections … --name EffectiveCountsOfNumberFieldsAndClassGroupTorsion`):

```
sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Full gate on a scratch copy** (README with a placeholder Suggested.lean and metadata.toml): every check 0, including latex, tex, readme-ids-missing, round-labels, layer-ids, target-ids and statement-hygiene; the two failures are the scratch artefacts `depcheck: NOT IN ORDER` and `git: not a git repository`.
- **Citations** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere. It does not check library names on this host, so all 51 backticked names were grepped at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): all exist; three backticked expressions with arguments were rewritten as bare names.
- **Reader** (the content repository's gen_umbrella Tree.refs on a scratch tree with the four suppliers and GlobalNumberFields): 97 references, 0 unresolved, every supplier citation resolved to its section; own references are the sections cited on *Needs:* lines and the layer-level Dependencies paragraphs.
- **Worker checks**: `depgraph.sign_problems` 0; `lanes.design.validate_plan` []; design_summary "6 layers, 19 targets, 48 tests, 1 gap"; `board.file_problems` [] for README, plan.json and sources.toml; `gates.manifest_text_problems` [].

## For the package

Headline candidates for Suggested.lean: 6.3 (and 6.1, 6.2) with 𝒮 as a hypothesis, 5.1, 4.1, 4.2, 1.1(iii), 2.5(i) and 2.8(v). The definitions they need: the index on embeddings, the step-normalised absolute value on Tau Ceti's place type, sizes and relations over a set, the relation tangent space, bounded-height relations, the log tangent norm and its lattice, short vectors and families, slow vectors and rigid points, growth scales, and 𝒮 as a `Prop` (no sorry'd data).

## Suspicious text

None. The source's README gives build instructions to its users; they were treated as data and not run.
