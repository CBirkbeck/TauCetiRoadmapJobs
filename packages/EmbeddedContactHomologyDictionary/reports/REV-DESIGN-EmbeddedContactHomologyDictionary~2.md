<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34827#issuecomment-7724660323 -->
Review (claude) of 67b7de2

Verdict: needs_changes

**Source independence:** 21 passages compared with 9 sources (Hut09 Definitions 2.1, 2.5, 2.6, 2.7, 2.11, 2.12, 4.1, 4.2, 4.4, 4.5; HutLN §1.5, §3.1, §3.8; Hut02 Definition 2.3; CGHS §3.1.1, §3.3; CGH1 §2.2, §3.3; CGH0 §4.1; LT12 Definition 1.1; HS05 §2), none shared beyond what the mathematics forces (longest shared run five words); largest share Hut09, about 52 of 185 locators; contents compared with Hut09: independent.

**Research link:** Layers 1–7 are the vocabulary in which Colin–Ghiggini–Honda (2012 preprints; CGH1 Theorem 1.2.1, CGH2 Theorems 1.0.1–1.0.2) state the isomorphism of Heegaard Floer homology with ECH, and Layers 3, 5, 8 that of the PFH spectral invariants of Cristofaro-Gardiner–Humilière–Seyfaddini (2020); rests on the README's consumers section and on CGHS §3, CGH1 §§1–2.

1. **F01** (P2) The twisted PFH complex of 5.3 takes `d·γ₀` as reference cycle for every closed surface, but a class of degree `d` on a surface of positive genus need not be `d[γ₀]`, and then the complex has no generators.

   Section 5.3 lets `Σ` be any closed connected surface and `Γ` any class of degree `d ≥ 1`, and then defines twisted PFC by "Fix a reference cycle `d·γ₀`, where `π|γ₀` is an orientation-preserving diffeomorphism onto `S¹` … Generators are `(α, Z)` with `Z ∈ H₂(Y_φ, α, d·γ₀)`", adding that "this is the twisted grading of 3.3 with `ρ = d·γ₀`". Section 3.3 requires `[ρ] = Γ`, and by 1.4 the set `H₂(Y_φ, α, d·γ₀)` is nonempty exactly when `[α] = d[γ₀]`. So the definition works only for `Γ ∈ d·{classes of sections}`, a hypothesis 5.3 does not state. The source has it for free: CGHS §3.3 assumes `S = S²` throughout, where `H₁(Y_φ) = ℤ` and a class is its degree (CGHS line 1160–1173). The non-monotone bullet of 5.3 (Novikov completion of "the twisted complex") and the general-surface statements of 8.2 inherit the gap, and the non-monotone case is exactly the positive-genus case.

   The instance. On `T² = ℝ²/ℤ²` let `φ(x, y) = (x + f(y), y)` with `f` periodic, `f(y₀) = 0`, `f(y₁) = 1`; `φ` is isotopic to the identity, so `H₁(Y_φ) = ℤ ⊕ coker(φ_* − 1) = ℤ³`. The circles `y = y₀` and `y = y₁` consist of fixed points; for an arc `c` from `(0, y₀)` to `(0, y₁)` the band `c × [0, 1]` shows that the two orbit classes differ by the fibre loop `φ(c) − c`, of class `(1, 0) ≠ 0` in `H₁(T²)`. After the usual perturbation there are nondegenerate orbits `γ₀′`, `γ₁′` of degree `1` in these two classes, and `α = γ₀′γ₁′` has degree `2` and class `Γ = 2[γ₀′] ± (0, 1, 0)`. Sections have classes `[γ₀′] + v`, `v ∈ H₁(T²)`, so `Γ = 2[γ₀]` would need `2v = ±(0, 1, 0)`: impossible. Hence `H₂(Y_φ, α, 2γ₀) = ∅` for every section `γ₀` and every generator of class `Γ`, and the twisted complex of 5.3 is zero while the untwisted one has the generator `α`.

   The smallest change: in 5.3 take as reference cycle any positively transverse weighted link `ρ` with `[ρ] = Γ`, as 3.3 and 5.1 already do (HS06, Definition 11.8, with (107), asks only `[ρ] = Γ`), and present `d·γ₀` as CGHS's choice on `S²`, or whenever `Γ = d[γ₀]`. On the instance, `ρ = γ₀′ ∪ γ₁′` (or two disjoint sections in those classes) is positively transverse with `[ρ] = Γ`, and `H₂(Y_φ, α, ρ)` is a torsor over `H₂(T³)`. The statement of target 5.3 in `design/plan.json` carries the same `d·γ₀` and needs the same change.

**Summary.** The round-1 finding and all nine round-1 remarks are repaired, and the repaired passages survive recomputation: the extension of `c_τ`, `Q_τ` and the twisted grading to positively transverse weighted links is sound, and the new Check with a reference loop off the orbits is correct. One finding blocks: the twisted PFH complex of 5.3 fixes the reference cycle `d·γ₀` for every closed surface, although the source does so only on `S²`; on a surface of positive genus a class of degree `d` need not be `d[γ₀]`, and then the complex as defined has no generators. There are four small corrections and no format notes; the most useful correction is that the pinned Tau Ceti already has the cylindrical almost complex structures and the energy positivity that 1.5 and 4.1 plan to prove. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

## C01 — The pinned Tau Ceti already has the pointwise admissibility condition on cylindrical ends and the positivity identities that 1.5 and 4.1 list under "Prove".

An implementer following 1.5 and 4.1 would define a second predicate and reprove library theorems. `TauCeti/Geometry/Contact/Symplectization/Cylindrical.lean` declares `Module.Dual.IsCylindricalComplexStructure` (`J(1, 0) = (0, R)`, `J` preserves `{0} × ker a`, and `B` is positive and `J`-invariant on `ker a`; its docstring names stable Hamiltonian cylinders), which is the condition of the first bullet of 1.5 at a point. `Module.Dual.IsCylindricalComplexStructure.symplectizationForm_apply_eq` is the identity `(ds ∧ λ + ω)(v, Jv) = a² + b² + ω(w, Jw)` of 1.5, and `Module.Dual.IsCylindricalComplexStructure.compatible` its consequence. `Module.Dual.IsCylindricalComplexStructure.apply_apply_snd_nonneg` and `TauCeti.SmoothForm.omegaEnergyDensity_nonneg` (`TauCeti/Geometry/Contact/Symplectization/Energy.lean`) are the inequality `ω(v, Jv) ≥ 0` of 4.1, and `TauCeti.SmoothForm.omegaEnergy_trivialCylinder` is the zero `ω`-energy of the trivial cylinder in the Check of 4.1.

Define admissibility on the ends through the library predicate plus translation invariance, cite these declarations in 1.5, 4.1 and the Tau Ceti contract, and keep as targets what the library lacks: the comparison of the five sources' variants, the rank-two remark that `J² = −1` gives invariance, and the equality case of the positivity (vanishing exactly on `span(∂_s, R)`).

## C02 — 1.4 says Hut09 §3.3 treats transversal links "in the contact case", but that section is written for stable Hamiltonian structures.

Hut09 §3.2 fixes "a connected closed oriented 3-manifold with a stable Hamiltonian structure" for the whole of §3 (Hut09 line 561–562), and §3.3 defines a transversal link as one transverse to the 2-plane field `ξ` (Hut09 line 580–583); the contact case appears there only in a remark on Lutz twists. The attribution undersells the support the source gives to the generalization made in 1.4–3.2. Drop "in the contact case".

## C03 — 6.2 builds the cone of `U_z` by hand and proves `D² = 0`, without saying how it relates to Mathlib's mapping cone.

Mathlib has the cone for every complex shape: `HomologicalComplex.homotopyCofiber` in `Mathlib/Algebra/Homology/HomotopyCofiber.lean` (and `CochainComplex.mappingCone` is defined as it). `U_z` has degree `−2`, so `Cone(U_z)` with `ECĈ_n = ECC_n ⊕ ECC_{n−1}` is that object only after a shift, and the gradings are in `ℤ/d(Γ)`; that may be the reason for the direct construction. Say so in one sentence, or state the comparison with `HomologicalComplex.homotopyCofiber` as the target in place of `D² = 0`.

## C04 — The quasi-isomorphism `ker U → Cone(U)` for surjective `U` is cited from inside a proof, while the source states it as a lemma.

6.2 cites "CGH3, proof of Lemma 6.3.2". That proof only applies CGH3, Lemma 6.1.6, which is the statement used here: for a chain map `U : C → C` that is surjective, the inclusion `x ↦ (x, 0)` of `ker U` into the cone is a quasi-isomorphism (CGH3 line 1179–1184). Cite Lemma 6.1.6, in 6.2, in the locator of target 6.2 in the plan and in the manifest entry for CGH3.

## Questions for the author

- In 8.1, is the equation `U^k η = [∅]` in the definition of `c_k` read in `ECH^L`, with the filtered `U` map and the class of `∅` in `ECH^L`, as HutLN §1.5 words it, or in `ECH` after applying `ι_L`? The second reading gives a value at most the first. I could not decide whether they always agree (a class `U^k η − [∅]` of `ECH^L` that dies in `ECH` might be a boundary only at higher action), and the ellipsoid Check has `∂ = 0` and cannot tell them apart.
- CGHS cites the invariance statement as LT12, Corollary 1.1, and the arXiv v3 of LT12 has it as Corollary 1.3 (LT12 line 623). Is this the published numbering? The published version was not available to me.

## Repair of the round-1 remarks

| round-1 remark | status | the repaired passage |
|---|---|---|
| F01 (P2), `c_τ`, `Q_τ` undefined at a reference cycle that is not an orbit | repaired | 1.4: "An embedded oriented loop `K` is positively transverse to `ξ` when `λ(K̇) > 0` at every point"; 3.1 and 3.2 open "Let `α, β` be positively transverse weighted links (1.4), for instance orbit sets"; 3.3: "where `c_τ` and `Q_τ` are those of 3.1 and 3.2 for the positively transverse weighted links `α` and `ρ`, with `τ₀` over `ρ`" |
| C01, exceptional sphere placed in `ℂP²` | repaired | 3.4: "In the blow-up of `ℂP²` at a point, the exceptional sphere has `⟨c₁, E⟩ = 1` and `E · E = −1`" |
| C02, attainment of `c_σ` without monotonicity | repaired | 8.2: "For a monotone `(φ, Γ)`, the value `c_σ` of a homogeneous `σ` is the action of a generator" |
| C03, two file paths | repaired | contract: `TauCeti/Geometry/Symplectic/Manifold/TwoForm.lean`, `…/Manifold/JHolomorphic.lean`; both hold the declarations at the pin |
| C04, "generic `J` is regular" | repaired | 5.3: "LT12 §1.1 gives a residual set of PFH-regular `J` … it remarks that an admissible `J` need not lie in that set. HS05 §2 takes `J` generic with `(φ, J)` `d`-regular" (LT12 line 296–302; HS05 line 247–258) |
| C05, HeegaardFloer §§4.6b, 4.6e | repaired | 4.1 *Needs*: "§4.6b (F2.6b), for the local notion of a somewhere injective point, and §4.6e (F2.6e), for the positive local intersection multiplicities … Their statements about closed curves are not used." |
| C06, AlgebraicTopology §6.5 | repaired | no citation of §6.5 remains; 1.4 cites "§6.4 (Poincaré duality, which defines the pairing `A · Γ = ⟨PD(Γ), A⟩`)" |
| C07, DGFloer's grading | repaired | Conventions: "DGFloer grades its Layer 7.C by `μ = −CZ_HF` (its Conventions, Floer grading), which is `+1` on that path" |
| N01, process wording | repaired | "No other roadmap consumes these sections." |
| N02, LT12's letters | repaired | Conventions: "LT12, Definition 1.1, writes `[w_f] = −λ c_Γ` … its (6.4) with (6.6) writes the same condition with the letter `κ`" (LT12 line 97–104, 3106, 3178) |

## Adversarial table

Rows cover every passage the repair changed or added, the sampled targets and the headline statements. For text no repair touched, the round-1 rows with computed values stand; the rows below marked "recomputed" repeat them where the sample required.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4 positively transverse loop | Reeb orbit; reversed orbit; `γ₀` on `Y_φ`; `K̇ = aR + v` | `λ(γ̇) = 1`; `−1`; `dt(γ̇₀) > 0`; `(λ∧ω)(K̇, e₁, e₂) = a·ω(e₁, e₂) > 0` | `ξ`restricted to `K` is the oriented normal bundle | none |
| 1.4 `H₂(Y, α, β)` for weighted links that cross | `α`, `ρ` meeting transversally; shared component | union is a graph, `H₂ = 0`; boundary `(mᵢ − nⱼ)[αᵢ]` on a shared circle | torsor over `H₂(Y)`, nonempty iff `[α] = [ρ]` | none |
| 2.1, 2.2 change of trivialization | `τ′ − τ = 1`; `m = 2` full twist; elliptic `θ = 1/√2` | `CZ_{τ′} = 1 − 2 = −1`; `w_{τ′} = 2 − 2 = 0`; `ℓ_{τ′} = 1 − 1 = 0`; `μ` drops by `m² + m = 6` | (2.4), (2.7), (2.8), (2.12) with one sign convention | none |
| 3.1 change of `τ`, additivity, reversal | `γ₁` on `∂E(1, √2)`; chain `γ₁γ₂ → γ₂ → ∅` | `c_{τ′}(γ₁) = 1 + 1 = 2`; `c(γ₁γ₂, γ₂) = 2 − 1 = 1`; `c(Z) + c(−Z) = c(0) = 0` | consistent | none |
| 3.2 additivity, reversal, action of `H₂(Y)` | same chain; `Z ↦ Z + A` | `Q(γ₁γ₂, γ₂) = 2 − 0 = 2 = 2·lk(γ₁, γ₂)`; `Q(−Z − A) = −Q(Z) − 2A·Γ = −Q(Z + A)` | reversal compatible with (2.10) since the shift is linear in `A` | none |
| 3.3 independence of `τ` | one unit on a positive end, on a negative end | `m + m² − (m² + m) = 0`; `−n − n² + (n² + n) = 0` | true | none |
| 3.3 twisted grading | unit change of `τ₀` on a component of weight `d`; `ρ = ∅` | change `−(d + d²)`, even; `I(α, Z) = I(α, ∅, Z)` | depends on `τ₀` by even shifts, as CGHS §3.3 says | none |
| 3.3 Check, reference loop off the orbits | `[t, x] ↦ (t, R_{tθ}x)`; `d = 1` | `(t + 1, φ⁻¹x) ↦ (t, R_{tθ}x)`, well defined; flow `(t, y) ↦ (t + s, R_{sθ}y)`; `CZ(γ₊) = 2⌊θ⌋ + 1 = 1`, `CZ(γ₋) = 2⌊−θ⌋ + 1 = −1`; `c = Q = 0` on the annuli; `I = 1, −1`; `I(γ₊, γ₋) = 0 + 0 + 1 + 1 = 2`; with `Z + k[S²]`: indices `±1 + 4k`, each odd integer once | agrees with CGHS (24) for `d = 1` | none |
| 3.3 ellipsoid (recomputed) | `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³`, `θ₁ = 1/√2`, `θ₂ = √2` | `1+0+1`, `1+0+3`, `2+0+4`, `2+2+4`, `2+0+8`, `3+0+9` = `2, 4, 6, 8, 10, 12`; formula for `γ₁`: `2(2·1 − 1 + 0) = 2` | true | none |
| 3.3 fibre value (headline) | `S²`; `T²`; genus 2, `d = 1`, tori `S¹ × c` | `2 + 2d`; `2d`; `−2 + 2 = 0`; `0 + 0` | true | none |
| 4.1 `δ(C)` and index | plane at `γ₁`; trivial cylinder; `τ`-change at multiplicity `q` | `−1 + 2 + 1 = 2`, adjunction `1 = 1 + 0 + 0 − 0`; `0`; `2q(τ − τ′) + 2q(τ′ − τ) = 0` | true | none |
| 5.1 twisted differential | `Z ∈ H₂(α, ρ)`, `[C] ∈ H₂(α, β)` | `Z − [C] ∈ H₂(β, ρ)`; equals `Z′` with `Z′ + [C] = Z` of 4.2 | consistent with CGHS (23); HS06's class is `−Z` | none |
| 5.2 `U` map | `∅`; index-2 steps on `∂E(1, √2)` | `0 ≤ ∫dλ = −A(β)`; actions `1→0, 1.414→1, 2→1.414, 2.414→2, 2.828→2.414` | true | none |
| 5.3 monotone energy (headline) | `S²`; `T²`, `Γ = d[S¹ × pt]`; genus 2 | `ρ = A/(2 + 2d)`; `ρ = A/(2d)`; `0·ρ = A` impossible; `⟨[ω], Z − Z′⟩ = ρ(I(Z) − I(Z′))` | true | none |
| 5.3 twisted PFC | `T²`, `φ(x, y) = (x + f(y), y)`, `d = 2` | `[γ₁′] − [γ₀′] = ±(0, 1, 0)`; `Γ = 2[γ₀′] ± (0, 1, 0) ∉ 2·{sections}`; `H₂(Y_φ, α, 2γ₀) = ∅` | definition empty off `Γ = d[γ₀]` | R01 |
| 6.2 cone | degrees; model `Uζ_k = ζ_{k−1}`; base point | `a ∈ ECC_n`, `b ∈ ECC_{n−1}`, `Ua, ∂b ∈ ECC_{n−2}`; cycles `𝔽₂ζ₀ ⊕ ECC`, boundaries `0 ⊕ ECC`; `U_{z′}a + ∂Ka = U_za + K∂a` | true | C03, C04 |
| 7.1 sign | negative torus, `Pv₁ = v₁ + av₂`, `a < 0` | `v₁` turns towards `−v₂`, clockwise for `ω(v₁, v₂) > 0`; elliptic perturbation has `θ ∈ (−1, 0)`, `2⌊θ⌋ + 1 = −1` | agrees with CGH0, Proposition 4.1.2(3) in the ECH sign | none |
| 7.2 flux and `H₂(N)` | Wang sequence with `H₂(S) = 0`; `ζ′ = ζ + ∂C`; closed torus | `H₂(N) ≅ ker(h_* − 1)`; `∫_{B + C − h(C)} ω = ∫_B ω` as `h^*ω = ω`; `det(w, v)` mod `1` | true | none |
| 1.1 Check, CGH1 interpolation (recomputed) | `ι_{∂_t} d(f_t dt + β_t)` | `−d_S f_t + ∂_tβ_t` | README's sign right, source's wrong | none |
| 8.1 spectrum | `∂E(1, √2)`, `k ≤ 6`; `c_k ≤ c_{k+1}` | `0, 1, √2, 2, 1 + √2, 2√2, 3` (next candidates `2 + √2 = 3.41`, `1 + 2√2 = 3.83`); `U^k(Uη) = [∅]` | equals `N(1, √2)` | question |
| 8.2 reference shift and action | `Z ↦ Z + [S²]`, `d = 1`; `Z′ + [C] = Z` | action `+A`, grading `+2 + 2 = 4`; `A(β, Z′) = A(α, Z) − ∫_C ω` | true | none |
| 1.5, 4.1 positivity against the library | `x = (s, v)`, `u = v − a(v)R` | `Ω(x, Jx) = s² + a(v)² + B(u, Ju)` is `symplectizationForm_apply_eq` | already in Tau Ceti | C01 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | ContactGeometry Layer 2 | yes, "Layer 2: Reeb dynamics, contact vector fields and local flow" | yes | Reeb field |
| Conventions, 1.5 | ContactGeometry §4.1 | yes, "The symplectization of a contact structure" | yes | `λ = −θ`, `ω = dθ`, fibre scaling by `eˢ` |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes, "Bundles over the circle" | yes | monodromy of `TauCeti.SmoothMappingTorus φ` is `[φ]`, with `flow_one_mk` |
| 1.4 | AlgebraicTopology §2.1 | yes, "Relative chain quotients" | yes | relative singular chains of a pair |
| 1.4, 3.2 | AlgebraicTopology §6.4 | yes, "Poincaré–Lefschetz duality" | yes | cap with a fundamental class is bijective; the pairing is defined from it here |
| 7.2 | AlgebraicTopology §5.2 | yes, "Wang sequence" | yes | mapping-torus sequence with `id − φ_*` |
| 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | right-handed crossing `+1`, linking number half the mixed count, Hopf link `+1`; diagrams and braid closures |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes | yes | Euler class; transverse sections and local indices |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes | yes | almost complex foundations |
| 4.1 | HeegaardFloer §4.6b (F2.6b) | yes | yes, the local notion only | stated there for spheres; the README says the closed-curve statements are not used |
| 4.1 | HeegaardFloer §4.6e (F2.6e) | yes | yes | positive local intersection multiplicities and the perturbation to a transverse immersion |
| 5.3 | MorseNovikov §1.1 | yes, "Completion coefficients and convolution" | yes | support condition `{h : a(h) ≠ 0 ∧ N(h) < C}` finite |
| Conventions | HeegaardFloer §3.4 (F1.4); SymplecticFieldTheory §1.1; DGFloer Conventions | yes | compared only | DGFloer: "Layer 7.C uses `μ = −CZ_HF`" |
| Scope | SymplecticFieldTheory §§0.1, 1.2–1.3; TaubesGromov §1.1; DGFloer §10.1; HamiltonianReduction §R1a.0 | yes, all | compared only | DGFloer §10.1 uses the spectral invariants `ρ(·, σ)` of its source |

All eight suppliers are on main, hence earlier than this roadmap. Dependency check output:

    candidate: EmbeddedContactHomologyDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
    depcheck: 29 roadmaps, 118 edges, 0 problem(s)

No UPWARD or CYCLE line. The design declares no supplier gap and makes no supplier addition.

## Verified sound

- **Sources, the sampled targets** (1.2–1.5, 2.1, 2.2, 3.3, 5.1–5.3, 6.2, 7.1, 7.2, 8.1, 8.2), read at the locators: Hut09 Definitions 2.1, 2.4–2.9, 2.11, 2.12, 2.14, 2.15, Notation 2.13, Remark 2.16, (2.1)–(2.12), Examples 2.2–2.3, footnote 3, §3.3, Definitions 4.1–4.6, Example 4.8, Proposition 4.9, (4.2), Notation 4.11, Definition 4.12; HutLN Example 1.8, §1.4 items 1–3, (1.15), §1.5, (1.19), (1.20), §3.1, Definition 3.5, (3.6), (3.7), §3.5, Remarks 3.9, §3.7, Exercises 3.10–3.11, (3.12), (3.13), §3.8, (3.15), Lemma 5.10; Hut02 §1.2, Definition 1.1, Proposition 1.6, Definitions 2.2–2.3, Lemma 2.5, §3.1, Proposition 3.1(b), §3.3; CGHS §3.1, Examples 3.1–3.2, (15), Lemma 3.3, §3.1.1, (19), footnote 14, (22)–(25), observations 1–2; HS05 (8) and the definition of `d`-regular; HS06 Definitions 11.6–11.9; HT07 Definition 1.1, Theorem 7.20; LT12 Definition 1.1, (1.6), §1.1, Corollary 1.3, (6.4), (6.6); CGH0 §4.1, Definition 4.1.1, (P4), Proposition 4.1.2, Definition 4.3.1, Remark 4.3.2, §7.3, Lemma 7.3.1; CGH1 §1.1, Lemma 2.1.2, §2.2, (2.2.1), §3.1, Definition 3.2.1, §3.3, §3.7, the proof of Theorem 6.2.4; CGH2 Theorems 1.0.1–1.0.2; CGH3 §6.1, Lemmas 6.1.6 and 6.3.2. About 110 locators; all support the statements as written, except the dropped hypothesis of R01 and the two attributions of C02 and C04. The author flagged no locator as unverified.
- **Library.** All 49 Mathlib and Tau Ceti names of the README were opened at the pins and exist in the files the contract gives. `TauCeti.SmoothForm.IsStableHamiltonian` has the fields `isClosed`, `isContact`, `ker_le_ker` and no orientation, as the Conventions say; `TauCeti.SmoothMappingTorus.flow_one_mk` states `flow φ 1 (mk φ t x) = mk φ t (φ x)`; `Matrix.J` is in `Mathlib/LinearAlgebra/SymplecticGroup.lean`.
- **Duplication.** No roadmap on main or at an open head states embedded contact homology, periodic Floer homology, the ECH index, orbit sets, the relative first Chern number or Morse–Bott tori (searched by those objects). Tau Ceti has no stable Hamiltonian theorem for mapping tori, no orbit sets and no writhe of braids around an orbit; it has the cylindrical complex structures and energy densities of C01. Mathlib has the general cone of C03.
- Overlap check: read ContactGeometry, DGFloer, SymplecticFieldTheory, TaubesGromov, MorseNovikov, HeegaardFloer; nothing shared: Reeb orbits of contact forms and stable punctured maps stay with SymplecticFieldTheory, closed configurations with TaubesGromov, Novikov coefficients with MorseNovikov, and the Scope section says so for each.
- **Organisation.** The layers are named by their mathematics and no sentence says the roadmap follows a source. Against Hut09, the source cited most, Layers 1–3 take its sections in the order 2.1, 2.2, 2.4, 4.1 / 2.3, 2.6, 2.7 / 2.5, 2.7, 2.8, 4.2, which the dependency lines force (3.1 needs 2.1; 3.2 needs 2.2, 2.3; 3.4 needs 1.5); Layers 5–8 rest on HutLN, CGHS, HS05, LT12 and CGH0–CGH3.
- **Completeness and form.** 8 layers, 23 targets, 76 Checks in the plan; every layer ends with Examples and Dependencies; no machine path, no date, no pull-request number, no LaTeX delimiter, no `line N` locator in the README or the manifest; the manifest records all 12 cited works. No Lean file exists at the design stage, so the probes for padding, statable headlines and `#check` do not apply.
- **Headline statements** (from the Summary): mapping tori are stable Hamiltonian (1.1); the ECH index with independence of `τ`, additivity, ambiguity and parity (3.3); the ellipsoid formula (3.3); the fibre value and equal areas under monotonicity (5.3). Each is a stated target with the hypotheses of the Summary.
- Downstream use: the ECH index (Hut09, Definition 2.14; consumer "Heegaard Floer homology and ECH through open books"), 6 clauses: orbit sets → 1.3; `H₂(Y, α, β)` → 1.4; `c_τ` → 3.1; `Q_τ` → 3.2 with 2.2–2.3; `μ_τ` → 2.1; independence of `τ` → 3.3.
- Downstream use: the PFH spectral invariant `c_σ(φ)` on `S²` (CGHS (25); consumer "The simplicity conjecture"), 8 clauses: `Y_φ` with `(dt, ω_φ)` → 1.1; generators → 1.3; `H₂(Y_φ, α, d·γ₀)` → 1.4, nonempty on `S²` since `H₁(Y_φ) = ℤ`; grading `I(α, Z)` → 3.3 through 3.1–3.2 for transverse links; currents → 4.2; differential and regular `J` → 5.3 (cited, a hypothesis); action filtration → 8.2 through the positivity of 4.1; `c_σ` and its attainment → 8.2. On surfaces of positive genus the third clause fails as R01 says.
- Downstream use: hat ECH and its contact class (CGH1 §1.1; same consumer), 5 clauses: ECC → 5.1; `U_z` → 5.2; cone → 6.2; `∂∅ = 0`, `U_z∅ = 0` → 6.1, 5.2; page complexes and direct limits → 7.2.
- Source independence: 21 passages compared with 9 sources (Hut09 Definitions 2.1, 2.5, 2.6, 2.7, 2.11, 2.12, 4.1, 4.2, 4.4, 4.5; HutLN §1.5, §3.1, §3.8; Hut02 Definition 2.3; CGHS §3.1.1, §3.3; CGH1 §2.2, §3.3; CGH0 §4.1; LT12 Definition 1.1; HS05 §2), none shared beyond what the mathematics forces (longest shared run five words); largest share Hut09, about 52 of 185 locators; contents compared with Hut09: independent.
- Research link: Layers 1–7 are the vocabulary in which Colin–Ghiggini–Honda (2012 preprints; CGH1 Theorem 1.2.1, CGH2 Theorems 1.0.1–1.0.2) state the isomorphism of Heegaard Floer homology with ECH, and Layers 3, 5, 8 that of the PFH spectral invariants of Cristofaro-Gardiner–Humilière–Seyfaddini (2020); rests on the README's consumers section and on CGHS §3, CGH1 §§1–2.

## Not verifiable

- Lean elaboration: not available in this lane, and the design has no Lean file.
- The published numbering of CGH0–CGH3 and LT12: only the arXiv versions were read, as the manifest's version notes say.
- Taubes's isomorphism (HutLN, Theorem 1.6) and the overtwisted example of 6.1 are cited through HutLN only; the primary papers were not opened.
- Ownership against the open pull requests was checked through the search of their heads, not by reading each folder.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in HutLN at §3.8, definition of `K_η`: the source says the pairs range over the index-one moduli space times all of `Y`; it should be the moduli space times the path `η`; affects nothing.
- **Misprint** in CGH1 at §3.1, after the formula for `dα`: the source says the `t`-derivative of `β_t` equals minus `d_S f_t`; it should be plus `d_S f_t`, by contracting `dα` with `∂_t`; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2: the source says the perturbation parameter tends to one; it should tend to zero, as its condition (P4) states; affects nothing.
- **Error** in Hut02 at §2.1 with (7) and (11): the source says it uses the trivialization-difference convention later fixed in Hut09 (2.1); its formulas use the opposite one; affects a stated result; corrected in print at Hut09, footnote 5.
- **Misprint** in CGH3 at the proof of Lemma 6.3.2: the source says to see a claim of the first paper whose number is left unresolved (two question marks); it should give that claim's number; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "67b7de235d3eb9af29e0105b190f44daf6866f12", "job": "REV-DESIGN-EmbeddedContactHomologyDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
