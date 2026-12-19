# Review of EntireCurvesAndGeneralTypePartIII (pull request #7264 at f522cb6)
**Verdict:** needs changes

**Summary.** This needs changes for one reason, which is about supply rather than the mathematics: the README cites EntireCurvesAndGeneralType, the first part of the family, 62 times (cones, curvature fields, branched-cover data, the Green formula on the disc, pseudoconvex open sets), and that roadmap is not on main, not an open roadmap pull request and not in the merge order. Nothing else came up: every sampled locator matches the AAC26 step it names, the Checks and worked examples recompute, the five Lean statements match the README and elaborate, and the suppliers on main and EntireCurvesAndGeneralTypePartII state what is used. There is one small correction (the description's sentence about prerequisites) and no format notes. One licence question is left for the human reviewers.

## R01 (P1) — The roadmap's cones, curvature fields, branched-cover data, Green formula and pseudoconvex sets are cited from EntireCurvesAndGeneralType, which is not on main, not an open roadmap pull request and not in the merge order

An implementer of (54)–(58), 13.1(e), (4), (9), (15), (16), (19) or Layer 16 is sent to sections that nobody can open in the repository. This pull request cannot merge before that roadmap does, and neither the README nor the description says so.

The README cites "EntireCurvesAndGeneralType §…" 62 times on 51 lines. These include the needs lines of (54), (55), (56), (58), 13.1(e), (4), (9), (15), (16), (19), 16.1 and (25)–(28), the Conventions (cones, frames, F_χ, Φ_(δ,φ), ω_(δ,φ), branched-cover data) and the contract under "From TauCetiRoadmap.EntireCurvesAndGeneralType". On main (e9b5230) there is no folder of that name, no open roadmap pull request adds one, and the merge order lists EntireCurvesAndGeneralTypePartII, PartIII and PartIV but not the first part. The first part exists only as a design on the job board, and changes have been requested on it. That design does state what this README uses. I read §§3.1(b)(i), 3.2(c)(ii)–(iii), 3.3(d) with its polydisc Check, 4.1, 4.2(a), 4.3(b)(i)–(vi), 4.4, 4.5(d)(ii)–(iii), 4.6(f), 6.1, 6.2(a)(i)–(iii) and 6.2(b) there, so no statement here is wrong. The supply is simply missing from the repository. EntireCurvesAndGeneralTypePartII, which this roadmap also cites, has the same dependency.

The smallest change: once its design is repaired, open EntireCurvesAndGeneralType as a roadmap pull request, place it before EntireCurvesAndGeneralTypePartII and this roadmap in the merge order, and name it in this pull request's merge-order paragraph. The citations then resolve at its head and the README needs no edit. Stating those sections here instead would re-plan the first part, so I do not suggest it.

## C01 — The description calls everything that is not on main a consumer, but EntireCurvesAndGeneralType is a prerequisite

The dependencies paragraph says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." EntireCurvesAndGeneralType is neither on main nor a consumer: it supplies §§3.1–3.3, 4.1–4.6 and 6.1–6.2 (R01). The validation sentence reports no dependency problems. That is true of the check, but the check cannot see a supplier that is neither on main nor in the merge order. A sentence that would be right: "Roadmaps on main are cited by name. EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartII are prerequisites that are not yet on main; EntireCurvesAndGeneralTypePartIV is the one consumer named."

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 12.2(d)(i) matrix reading | W = diag(2, 1/4), c = 1; W = I₂; c = 0 | M = diag(√0.4, √3.2): \|det M\|² = 1.28, tr = 1.6 < 2; det W = 1/2 < 1, so both sides false; c = 0: left side true for W = −I | holds; c > 0 needed and stated | none |
| 12.1(b) and 12.2(d)(ii), n = 1 | Lev(f; y; 1) = L; w = \|z\| | \|m\|²L ≥ 1 for all \|m\|² > 1/c iff L ≥ c; Lev(\|z\|) = 1/(4\|z\|), pointwise exactly when \|z\| ≤ 1/(4c) | holds | none |
| 12.3(e) semicontinuity of φ_min,δ | C = ℂ², K = 0, δ = 0 and δ = 3 | constant γ is a supersolution iff δ < 2 + e^γ: δ = 0 gives all γ, φ_min ≡ −∞; δ = 3 gives γ > 0 | holds; +∞ excluded by Part II (43)(i) | none |
| (54) regular zero sets | C = ℂ², f = \|y₁\|²/\|y\|²; n = 0 axes cone | critical values {0, 1}: g = 0 fails at (0, 1), constants outside {0, −1} work; n = 0: need c ∉ {−a₁, −a₂} | holds; = step 54 (Brody.lean) | none |
| (55) smooth minimum | C = ℂ², K = 0, δ = 3, φ = 2, ψ = 1 | χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w·log 2, 1), positive for w < 1/log 2; κ′(0) = 1/2, κ″(0) = 1/(4w) | holds; = step 55 | none |
| (56) bump below a touching function | ψ = γ > 0, δ = 3; route step 4 | γ/2 is a supersolution below γ; ψ′(y) = ψ(y) − 4ε, φ(y) ≤ ψ(y) − 3ε | holds; source's eventual hypothesis is equivalent | none |
| (58) headline, envelope bound | n = 1, χ(t) = (1, t), g = 1 | Gram(F_χ) = 1; c = 1/(2e^D(1 + \|t\|²)²); witness frame ((1, s), (0, m)) has Gram \|m\|²; source's c = Gram/(2e^D\|χ\|^(2(n+1))) | holds; Lean matches README | none |
| (4) headline, two forms agree | \|z₁\|² − ½\|z₂\|²; \|z₁\|; n = 0 | first: Lev(e₂) = −1/2, circle mean w(y) − 1/2, both forms fail; \|z₁\|: both hold; n = 0: both trivially true | holds | none |
| (6) viscosity sub-mean value | E = ℝ: \|x\|, −\|x\|; \|x\|² on ℝ^d; dim 0 | 0 ≤ 1/2; −\|x\|: ψ = −Kx² has Δψ = −2K, and 0 > −1/2; mean d/(d + 2); dim 0: ball is {c} | holds | none |
| (9) small-scale control | \|z\|², \|z\| on B(0, 1) ⊆ ℂ | w_s − w = m₂s², Λ = 1; \|z\|: s·m₁ > Λs², so 0 excluded; route bounds nπⁿ‖ρ‖Λ₀s², (121π)ⁿ‖ρ‖Λ₀ recomputed | holds | none |
| (10) uniform integrability | κ(\|z\|²/16 − 1); max(log(\|z\|²/16), −κ); n = 0 | ≤ πe^κ; 16π(1 + κ − 2 log 4), unbounded in κ; n = 0: C = e^κ; κ = α/(36π)ⁿ gives ∫(−u_y) ≤ 1 | holds | none |
| (11) a priori inequality | n = 1, φ = a\|z\|², α = e^((a−c)\|z\|²) | left aπ/(2c − a), right c²π/(2c − a)², gap (c − a)²; wrong sign: 0 against π/3 at c = 2a | holds | none |
| (13) Weyl's lemma for ∂̄ | u = conj(z₂) on ℂ²; n = 1 | ∂̄₁u = 0, ∂̄₂u = 1, not a.e. holomorphic; n = 1 is the pinned weak ∂̄u = 0 lemma | holds | none |
| (15), (16) L² on pseudoconvex sets | Ω = ℂ, φ = \|z\|², g = conj(z), F = 1, w = 0 | least ∫\|z̄ − h\|²e^(−\|z\|²) = π by ⟨z̄, z^k⟩ = 0; ∫F·e^(−φ) = π: constant 1 sharp; source has 2 | holds | none |
| (19) peak functions (Lean) | v = l\|z\|², n = 1; decay rate β > l | c² = l/(π(1 − e^(−l))) gives integral 1, decay c²e^(−l\|y\|²); β > l: Liouville forces the limit to vanish | holds; C uniform in R, as (21) needs | none |
| (21) headline, bump property | w = 0 on a disc, C = 1; \|z\| + \|z\|²; Gaussian example | Faber–Krahn forces C < 4/j₀² ≈ 0.69; 0 ∉ G since s·m₁ > Λs²; count of order Am, ratio of order m·e^(−1/(4A)) | holds; c > 0 needed | none |
| (22) twist by ψ | ψ = Re(az); ψ constant | remainder 0; factor in [e^(−nK/2), e^(nK/2)], ratio grows ≤ e^(nK), count C·e^(nK)·τmⁿ ≥ Cτmⁿ | holds | none |
| 16.1 functions on the cover | trivial cover; P = t² − ξ, Δ = 4ξ | ρ_a = (2 + \|ξ\|²)^(−a²), the source's radius with Δ = 1; 4ξ = −4P + 2t·∂_tP; t holomorphic on Z | holds | none |
| (25) correction to the cover | ℓ at ξ = (1, 0) ∈ ℂ²; trivial cover | Lev(ℓ; e₁) = 1/4 = \|v\|²/(1 + \|ξ\|²)², Lev(ℓ; e₂) = 1/2; disc area πρ_a | holds; = step 25 | none |
| (26) growth gives polynomials | P = t(t − ξ), Δ = ξ²; P = t² − ξ | (2t − ξ)² − 4P = ξ²; t/ξ needs s₁ = 1/ξ, so e = 0 fails, Δ·h = ξt; double cover: entire in t, e = 0 works | holds | none |
| (27) many independent functions | trivial cover, n = 1, w = \|ξ\|² | every ξ^j is L² for (a, m\|ξ\|² + τmℓ), so the count is unbounded, above Cτm | holds | none |
| (28) sup bounds | trivial cover, h = ξ^q, w = jℓ | L² iff j > q + 1; \|ξ\|^(2q) ≤ B(1 + \|ξ\|²)^(j+E′); lower bound for ρ_a and exponent of s^(−2n) recomputed | holds | none |
| (29) headline, polynomials with growth | trivial cover, w = aℓ; a = b = 0 | det = aⁿ(1 + \|ξ\|²)^(−(n+1)); binom(D + n, n) ≥ (ma)ⁿ/n!, τ ≤ aⁿ/(C·n!); a = b = 0: Liouville makes w constant | holds; Lean matches step 29 | none |
| Supply from EntireCurvesAndGeneralType | main at e9b5230; open heads; merge order | 62 citations on 51 lines; no folder on main, in no open pull request, not in the order; board design has changes requested | unowned in the repository | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1(c), 13.1(b), (6) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | main | yes | subsolution relative to K, F nonincreasing in the Hessian |
| 12.3(e), (55), (56), (58) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b), 8.3 | open head, earlier in the order | yes | (43)(i), (iii), (iv) as used; Lean bodies identical to that roadmap's |
| 13.1(d), (15), (16) | SingularHermitianMetricsAndL2Methods §0.1 | main | yes | line characterisation and the C² criterion |
| (16) | SingularHermitianMetricsAndL2Methods §0.3(a) | main | yes | real-valued w is not ≡ −∞ |
| (10) | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | uniform statement for n ≥ 1; n = 0 treated apart |
| (15), (16) | SingularHermitianMetricsAndL2Methods §3.1 | main | yes | continuous plurisubharmonic exhaustion |
| (19) | SingularHermitianMetricsAndL2Methods §3.7(a) | main | yes | Euclidean balls, A ≥ 0 |
| 14.4(a), (15), (16), (19) | SingularHermitianMetricsAndL2Methods §3.8 | main | yes | φ of class C²; norm with 0/0 = 0 |
| 13.1(d), (6) | PDE §3.2a | main | yes | sphere-mean definition |
| 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b) | no, board design only | in the design, yes | R01 |
| (19), (25), (28) | EntireCurvesAndGeneralType §3.2(c) | no | in the design, yes | R01 |
| (15), (16), (19) | EntireCurvesAndGeneralType §3.3(d) | no | in the design, yes | R01 |
| (54)–(58) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(i)–(vi), 4.4, 4.5(d)(ii)–(iii), 4.6(f) | no | in the design, yes | R01 |
| 16.1, (25)–(28) | EntireCurvesAndGeneralType §§6.1, 6.2(a), 6.2(b) | no | in the design, yes | R01 |
| 12.5 | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3 | open head, earlier in the order | yes | (55), (56): supersolutions, φ_min,δ, (43)(iii) and (43)(iv) with compact S |
| 12.6 | EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.2(b) | open head, earlier in the order | yes | (58): supersolutions at a point and their infimum φ_min,δ |
| 13.3 | PDE §3.2a | main | yes | (6): upper semicontinuous sphere-mean subharmonic functions |
| 14.1 | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | (10): uniform bound for n ≥ 1, A = 1; n = 0 treated apart |
| 14.5 | SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1 and 3.8 | main | yes | (15), (16): C² criterion, regularisation, continuous exhaustion, Hörmander's estimate |
| 15.2 | SingularHermitianMetricsAndL2Methods §§3.7 and 3.8 | main | yes | (19): sub-mean value on Euclidean balls with A = Λ; Hörmander's estimate |

Downstream use: (58), 11 clauses: cone C → EntireCurvesAndGeneralType §4.1, none in the repository (R01), restated as `Cone`; curvature field K → its §4.4 (R01), `Cone.IsCurvatureField`; δ, U open → Mathlib; χ, g holomorphic → Mathlib `DifferentiableOn`; frame F_χ → its §4.1 (R01), `frameOf`, `Cone.IsFrame`; supersolutions → EntireCurvesAndGeneralTypePartII §8.2(a); φ_min,δ → its §8.2(b); Φ_(δ,φ) → EntireCurvesAndGeneralType §4.5 (R01), `potential`; class P → 12.1(a) `IsClassP`; det ≥ c in the viscosity sense → 12.1(c) `DetGeViscosity`; polydisc → Conventions `polydisc`.

Downstream use: (29), 9 clauses: Z → EntireCurvesAndGeneralType §6.1 (R01), `BranchedCoverData`; branches → its §6.1 (R01), `BranchedCoverData.IsBranch`; local determinant bounds → 16.1(b)(ii) `BranchedCoverData.HasLocalDetBounds`; X/Δ^e → its §6.1 (R01), `BranchedCoverData.quotNormSq`; ℓ → Conventions; S ∈ ℂ[ξ][t] and deg_t → Mathlib `Polynomial`, `MvPolynomial`; values S(p) → `evalAt`; linear independence → Mathlib `LinearIndependent`; the ceiling ⌈m(a + τ)⌉ → Mathlib `Nat.ceil`.

Downstream use: (21), 6 clauses: polydisc → Conventions; class P → 12.1(a); \|w\| ≤ b → bare hypothesis; det ≥ c > 0 → 12.1(c); bump property → 15.4(a) `HasBumpProperty`; \|∂̄g\|² → `dbarNormSq` on Tau Ceti `TauCeti.conjWirtingerDeriv`.

- Source locators checked against the text: the 15 sampled targets (steps 6, 9, 10, 13, 15, 16, 25–29, 54–56, 58 and the definitions in Space.lean, Cone.lean and EqnRoot.lean) against cached AAC26 files, with the step numbers read off the field order of BirationalData.lean; 22 cited proof files confirmed to prove their step; 6 DemaillyCADG locators (printed pp. 330, 332, 364, 370, 371, 376).
- Library declarations opened at the pins: 17 Tau Ceti declarations, among them `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero` (Analysis/Complex/RiemannExtension.lean), `TauCeti.addHaar_image_criticalPoints_eq_zero` (Analysis/Calculus/Sard/OutermostStratum.lean), `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (Analysis/InnerProductSpace/Harmonic/Weyl.lean); 34 cited Mathlib names all resolve under `#check`.
- Cross-roadmap citations resolved: SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 1.2, 3.1, 3.2, 3.7, 3.8, 3.8a, 9.1; PDE §3.2a; FiniteDifferenceStabilityAndMethodOfLines §8.1; EntireCurvesAndGeneralTypePartII §§8.2, 8.3 at its head; boundary claims about PseudoholomorphicCurveAnalysis §3.2, ComplexKahlerGeometry §3.5, ComplexHessianEquations, HamiltonJacobiAndConservationLaws and OptimalControlAndHamiltonJacobi.
- Elaboration of Suggested.lean at the pins: 5 `sorry` warnings and nothing else; `#check @` of 15 declarations: every hypothesis is in its own signature, types match the README; a one-tactic probe (rfl, simp, trivial, infer_instance) closes none of the 5 theorems.
- Dependency check output: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line; it does not see EntireCurvesAndGeneralType, which is in none of the lists it reads.
- Automatic checks: all passed; none set aside.
- No hidden or bidirectional characters, no machine paths, no change outside the folder; `metadata.toml` has `topic = "math.CV"` and `core = true`.

Overlap check: read EntireCurvesAndGeneralTypePartII, SingularHermitianMetricsAndL2Methods, ComplexHessianEquations, PDE, OptimalControlAndHamiltonJacobi and FiniteDifferenceStabilityAndMethodOfLines. Objects shared, with their owners: supersolutions and their infimum (EntireCurvesAndGeneralTypePartII §8.2, cited); plurisubharmonic functions with values in [−∞, ∞), Skoda's and Hörmander's estimates (SingularHermitianMetricsAndL2Methods §§0.1, 1.2, 3.8, cited); viscosity sub- and supersolutions (FiniteDifferenceStabilityAndMethodOfLines §8.1, cited); subharmonic functions (PDE §3.2a, cited). (11) is the flat case of SingularHermitianMetricsAndL2Methods §3.2, and 12.2(d)(i) is the argument inside the route of EntireCurvesAndGeneralTypePartII §8.2(e); the README says both. Nothing is doubly owned. Object searches over all open heads (bump property, viscosity and disc forms, circled mollifiers, ∂̄ Weyl lemma, det ≥ c) found no other owner.

Source independence: 26 passages compared with 2 sources (15 sampled statements against AAC26's Lean, which has no prose; 6 DemaillyCADG locators; 5 further passages: the Derivatives convention, the bullets of 12.1(c), 13.4(c), the route of (11) against CADG VII §§1–2, and steps 3–4 of (14) against the proof of CADG VIII Th. 1.2), none shared. Largest share: AAC26, 41 of 47 locators. Contents compared with AAC26 (the step order of BirationalData.lean): independent. Layers 13–16 run in step order 4–29 because the needs lines force it ((5) needs 13.1(e), (7) needs (6), (14) needs (11)–(13), (21) needs (4)–(10), (19), (20), (27) needs (21), (22), (25), (29) needs (26)–(28)). Layer 12 gathers steps 54–58 with the definitions, and each layer's scope is the roadmap's own.

Research link: (58) and (29) are steps 58 and 29 of the Alpöge–Anonymous–Claude (2026) Lean proof that a projective variety whose punctured cone carries no entire curve is of general type, and (14)–(16) are Hörmander's weighted L² estimates (Demailly, CADG, Ch. VIII); rests on the README and AAC26, BirationalData.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published, personal and fit tests: headlines (4), (21), (29), (58) are steps 4, 21, 29, 58 of AAC26 (Space.lean, Brody.lean, EqnRoot.lean), unrefereed. Field: mathematics, several complex variables. No author match: CBirkbeck against Alpöge, Sutherland, Demailly.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `Cone` keeps AAC26's structure name and its `eqn` and `smooth` fields (AH/HyperbolicCones/Cone.lean); `IsClassP`, `DetGeAt`, `DetGeViscosity`, `IsPshDisc`, `HasBumpProperty` and `BranchedCoverData` restate Space.lean and EqnRoot.lean definitions, renamed. The README gives AAC26 as Apache-2.0.
