<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34827#issuecomment-7726317541 -->
Review (claude) of 64a316f

Verdict: accepted

**Source independence:** 24 passages compared with 8 sources (Hut09 Definitions 2.4, 2.5, 2.6, 2.7, 2.11, 2.12, 2.14, 4.1, 4.2, 4.4, 4.5 and §4.2; HutLN §1.4 items 1–3, §1.5, §3.1, §3.8; Hut02 Definition 2.3, Proposition 3.1; HS06 Definition 11.8; CGHS §3.3; CGH0 §4.1; CGH1 Lemma 2.1.2, §2.2; CGH3 Lemma 6.1.6), none shared beyond what the mathematics forces (longest shared run nine words, the opening of the definition of an orbit set); largest share Hut09, 65 of 234 locators; contents compared with Hut09: independent.

**Research link:** Layers 1–7 are the vocabulary in which Colin–Ghiggini–Honda (2012 preprints; CGH1 Theorem 1.2.1, CGH2 Theorems 1.0.1–1.0.2) state the isomorphism of Heegaard Floer homology with ECH, and Layers 3, 5, 8 that of the PFH spectral invariants of Cristofaro-Gardiner–Humilière–Seyfaddini (2020); rests on the README's consumers section and on CGHS §3.3, CGH1 §2.

**Summary.** The design is accepted: the round-2 finding and its four small corrections are repaired, and the repaired passages survive recomputation, including the new existence statement for reference cycles and the new shear Check on `T²`. The fifteen sampled targets were read against Hut09, HutLN, Hut02, HS06, CGHS, CGH0, CGH1 and CGH3 at their locators and all support the statements as written. There is no finding; there are one small correction (the `U` map of 5.2 asks each counted set to be finite but not that finitely many `β` contribute) and two format notes, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

## C01 — In 5.2 the hypothesis on `J` makes each counted set finite, but outside the contact case nothing makes the sum over `β` finite.

Section 5.2 defines `U_z α = Σ_β #{C ∈ M₂(α, β) : (0, z) ∈ C} β` for "`J` such that the sets below are finite" (line 863), and `K_η` likewise. `ECC` is a vector space with the orbit sets as basis, so the sum must have finitely many nonzero terms. For the differential, 5.1 asks for exactly this as the second condition of ECH-regularity ("for each `α`, only finitely many `β` have `M₁(α, β)` nonempty"); 5.2 has no counterpart. For a contact form the action bound gives it (HutLN §3.5 with Exercise 3.8, HutLN line 1745–1750), and on a mapping torus the degree does (1.3), but 5.1 lets `(λ, ω)` be any nondegenerate stable Hamiltonian structure, and 5.2 inherits that setting.

The smallest change: in the first sentence of 5.2 add the second condition, "and, for each `α`, only finitely many `β` give a nonempty set", as in 5.1; the hypotheses of target 5.2 in `design/plan.json` ("J generic") take the same clause. Nothing downstream changes: 6.2 and 8.1 use `U_z` only for contact forms.

## N01 — In 8.1 the condition `U^k η = [∅]` in `ECH^L` presupposes `∅ ∈ ECC^L`, that is `L > 0`.

For `L ≤ 0` the complex `ECC^L` is zero and `∅` has no class in it; read with `[∅] = 0` there, every `L ≤ 0` would satisfy the condition and `c₀ = 0` would fail. Saying "`inf{L > 0 : …}`" (line 1160) pins the reading that the bullet `c₀ = 0` uses.

## N02 — In 6.2 the complexes `F_k = ECC_{k+1}`, `G_k = ECC_{k−1}` are indexed by `ℤ/d(Γ)`, which for `Γ ≠ 0` needs a base generator.

By 3.3 the grading is absolute only for `Γ = 0`; for other classes it is relative. One clause, "after choosing a generator of degree `0`", at the comparison with Mathlib's cone (line 1012) would say so. The cone and its homology do not depend on the choice up to a shift.

## Repair of the round-2 remarks

| round-2 remark | status | the repaired passage |
|---|---|---|
| F01 (P2), twisted PFC fixed `d·γ₀` on every surface | repaired | 5.3: "Fix a reference cycle `ρ` as in 3.3: a weighted link of class `Γ`, positively transverse to `ξ = V` (1.4), with a trivialization `τ₀` over each of its components … For `Σ = S²`, CGHS takes `ρ = d·γ₀` … On any `Σ`, `d·γ₀` is a reference cycle for `Γ` exactly when `Γ = d[γ₀]`"; a new bullet "*Reference cycles exist*" and a new Check on the shear of `T²`; the plan's statement of 5.3 carries the same `ρ` |
| C01, cylindrical structures and positivity already in Tau Ceti | repaired | 1.5: "at each point `(s, y)` it is a cylindrical complex structure … (Tau Ceti's `Module.Dual.IsCylindricalComplexStructure` on `ℝ × T_y Y±`)"; 4.1: "At each point this is Tau Ceti's `…apply_apply_snd_eq` and `…apply_apply_snd_nonneg` … Prove the equality case" |
| C02, "in the contact case" | repaired | 1.4: "(Hut09 §3.3 treats such transversal links, for a stable Hamiltonian structure)" |
| C03, relation to Mathlib's cone | repaired | 6.2: "*Comparison with Mathlib's cone.* … Then `ECĈ` is Mathlib's `HomologicalComplex.homotopyCofiber` of this morphism: in degree `n` it is `F_{n−1} ⊕ G_n = ECC_n ⊕ ECC_{n−1}` with differential `(a, b) ↦ (−∂a, U_z a + ∂b)`" |
| C04, CGH3 lemma | repaired | 6.2: "(CGH3, Lemma 6.1.6)"; the plan and the manifest carry the same locator (CGH3 line 1179–1186 is that lemma) |
| Question on the reading of `c_k` | answered in the text | 8.1: "The equation holds in `ECH^L`, for the `U` map of `ECC^L` (5.2) and the class of `∅` in `ECH^L`, as in the proof of HutLN, Lemma 1.14 ((1.23)–(1.24))" (HutLN line 533–536, 615–626) |

The repaired pattern (a construction of the source on `S²` stated for every surface) was looked for in the rest of the design: 3.3, 4.2, 5.1 and 8.2 use a general `ρ`; the `S²` Checks of 8.2 and the attainment bullet of 8.2 carry their hypotheses (`Σ = S²`, or monotone). The renaming of the monotonicity factor to `ν` is consistent in the Conventions, 5.3 and the plan.

## Adversarial table

Rows cover every passage the repair changed or added, the sampled targets and the headline statements. For sections outside both, the round-2 rows with computed values stand (7.2, 8.2, 5.1).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.3 reference cycles exist | closing condition; Wang sequence with `Σ` connected; `d − 1` copies of `γ` plus one more loop | `[1, x(1)] = [0, φ x(1)]`, so closed iff `φ(x(1)) = x(0)`; `1 − φ_* = 0` on `H₀`, so degree is onto `ℤ` with kernel the image of `H₁(Σ)`; `Γ − (d − 1)[γ]` has degree `1`; `dt(γ̇) = 1` | true | none |
| 5.3 Check, shear of `T²` | `φ(x, y) = (x + f(y), y)`, `f(y₀) = 0`, `f(y₁) = 1`; `d = 2` | `(0, y₁) ↦ (1, y₁) = (0, y₁)`, fixed; `φ(c) − c` lifts with displacement `(1, 0)`; `Γ = 2[γ₀] ± (1, 0)`, and `2v = ±(1, 0)` has no solution in `ℤ²`; `ρ = γ₀ + γ₁` has class `Γ` | `H₂(Y_φ, α, 2γ) = ∅`, `H₂(Y_φ, α, ρ)` an `H₂`-torsor | none |
| 5.3 Check, perturbation | `ψ(x, y) = (x, y ∓ εg′(x))`; `dψ·dφ` | fixed points: `f(y) ∈ ℤ` and `g′(x) = 0`; `[[1, f′], [∓εg″, 1 ∓ εg″f′]]`, `det = 1`, `tr = 2 ∓ εf′g″`; `g″` changes sign between max and min | one fixed point elliptic on each circle | none |
| 5.3 monotone energy (headline) | `S²`; `T²`, `Γ = d[S¹ × pt]`; genus 2, `d = 1` | `ν = A/(2 + 2d)`; `c(Γ)` and `[ω]` both `0` on `S¹ × c`, `ν = A/(2d)`; `0·ν = A` impossible | true | none |
| 6.2 comparison with `homotopyCofiber` | shape `down` on `ℤ` and on `ℤ/2`; degrees | `next n = n − 1`; `X_n = F_{n−1} ⊞ G_n = ECC_n ⊕ ECC_{n−1}`; `φ.f (n−1) : ECC_n → ECC_{n−2}`; `inl ≫ d = −F.d ≫ inl + φ.f ≫ inr` | equals `D` over `𝔽₂` | N02 |
| 6.2 model, sequence, base point | `Uζ_k = ζ_{k−1}`; lift `(a, 0)`; `(a, b) ↦ (a, b + Ka)` | cycles `𝔽₂ζ₀ ⊕ ECC`, boundaries `0 ⊕ ECC`; `D(a, 0) = (0, Ua)`, so `δ[a] = [Ua]`; `U_{z′}a + ∂Ka = U_za + K∂a` | true | none |
| 1.5 cylindrical `J`, HS05-type example | `Je₁ = e₂ + εR`, `Je₂ = −e₁ + ε∂_s` | `J²e₁ = −e₁`, `J²e₂ = −e₂`; value `a² + b² + x² + y² + ε(ax − by) > 0` for `ε` below `1`; `λ(Je₁) = ε ≠ 0` | tame, not cylindrical | none |
| 1.5 rank two | `J² = −1` on a plane | `det J = 1`, `ω(Ju, Jv) = ω(u, v)` | the invariance field follows | none |
| 1.1 same 2-form (headline neighbour) | `R₀ = ηR₁`; `α_t = (1 − t)α₀ + tα₁` | `α₀(R₁) = 1/η > 0`; `α_t(R₁) = (1 − t)/η + t > 0` | true | none |
| 1.2 types and signs | `diag(2, ½)`; `diag(−2, −½)`; rotation `2π/5`; `P = −1` | `det(1 − P) = −½`, `9/2`, `1.38`; `P² = 1` | `ε = −1, +1, +1`; `−1` excluded by the standing hypothesis | none |
| 1.3 `ε(αβ) = ε(α)ε(β)` | `α = β = h` positive hyperbolic | `ε(h²) = −1`, `ε(h)² = +1` | false without admissibility of `αβ`, which is assumed | none |
| 1.4 torsor | exact sequence of the pair; `S¹ × S²` | `H₂(A) = 0`, so `H₂(Y)` injects; `[γ₊]·[S²] = 1 ≠ 0` | nonempty iff `[α] = [β]` | none |
| 2.1 change of trivialization, parity | `τ′ = ρ⁻¹∘τ`; `θ = 1/√2`, `m = 2`; Tau Ceti's parity with `n = 1` | `τ′ − τ = deg ρ = 1`; `CZ`: `1, 3, 5, 5`; `CZ_{τ′} = −1`; `μ`: `4` and `−2`, difference `6 = m² + m`; `(−1)^{1−k} = (−1)^{k+1}` | (2.3), (2.4), (2.12) consistent | none |
| 2.1 sign of the library index | `L = εJ₀`, `Q(w, w) = ω(Lw, w)` | `Q = −ε|w|²`, negative index `2`, value `2 − 1 = 1` | ECH sign | none |
| 2.2 half twist (recomputed) | Hut09's embedding at `θ = π` | heights `∓r/2`; directions `(±r/4, 1)`; cross product `r/2 > 0`; Jacobian `+¼`, the other identification `−1` | writhe `+1` | none |
| 2.3 Checks | trivial cylinder; band `γ + ε(1 − s²)v`; two bands | projection of rank one; `∂_s` gives `∓2εv` at `s = ±1`, `τ`-trivial; disjoint interiors, linking `0` | not a `τ`-representative; `Q_τ(0) = 0`; `w_τ = 0` | none |
| 3.1 change of `τ`, class | `γ₁`, `τ′ − τ = 1`; `Z + [S²]` on `S¹ × S²` | `c_{τ′} = 1 + 1 = 2`; `+2 = χ(S²)` | true | none |
| 3.2 change of `τ`, class, representative formula | `m = 1`; `Z + A`; unit change at multiplicity `m` | `Q_{τ′}(γ₁) = 1`; `Q(Z + A) = Q(Z) + 2A·Γ` by symmetry and (2.10); `w + Q` changes by `−m(m − 1) + m² = m`, as `c₁(N, τ)` does | consistent in Hut09's convention | none |
| 3.3 independence of `τ` (headline) | positive and negative end, multiplicity `m` | `m + m² − (m² + m) = 0` both times | true | none |
| 3.3 ellipsoid (headline) | `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` on `∂E(1, √2)` | formula: `2(2−1+0)`, `2(1+1)`, `2(2+1)`, `2(3+1)`, `2(2+3)`, `2(3+3)` = `2, 4, 6, 8, 10, 12`; actions `1, 1.41, 2, 2.41, 2.83, 3` | bijection onto `2ℕ` in action order | none |
| 3.3 fibre value (headline) | `S²`; `T²`; genus 2 with `Γ = [S¹ × pt]` | `2 + 2d`; `2d`; `−2 + 2 = 0` on `[Σ]` and `0` on `S¹ × c` | grading by `ℤ` in the last case | none |
| 3.4 closed classes | line in `ℂP²`; exceptional sphere in the blow-up | `3 + 1 = 4`; `1 − 1 = 0`; adjunction `3 = 2 + 1`, `1 = 2 − 1` | true | none |
| 4.1 Fredholm index | plane at `γ₁`; trivial cylinder and its `k`-fold cover; `τ`-change at multiplicity `q` | `−1 + 2 + 1 = 2`; `0`; `2q(τ − τ′) + 2q(τ′ − τ) = 0` | true | none |
| 4.1 positivity | `v = a∂_s + bR + w` | `ω(v, Jv) = ω(w, Jw)`, zero iff `w = 0` | library gives `≥ 0`; equality case is the target | none |
| 4.2 `I` under unions | plane `{z₂ = c}` and `ℝ × γ₂` | they meet once, at `(0, c)`; `I = 8 − 4 = 4 = 2 + 0 + 2·1` | agrees with Hut09 (1.2) | none |
| 4.2 `ℝ`-invariant currents | a component fixed by translation | tangent to `∂_s`, hence to `J∂_s = R` | union of trivial cylinders | none |
| 5.2 `U` map | `∅`; index-2 steps; a stable Hamiltonian structure with no action bound | `0 ≤ −A(β)`; actions `1→0`, `1.41→1`, `2→1.41`, `2.41→2`, `2.83→2.41`; sum over `β` not bounded by the hypothesis | true for contact forms | C01 |
| 6.1 contact class | currents from `∅`; ellipsoid; overtwisted form of HutLN §1.4 | `β = ∅`, no ends, closed curves constant; `[∅] ≠ 0` in degree `0`; `∂γ = ∅` | cycle, possibly zero in homology | none |
| 7.1 sign | basis change `v₁′ = cv₁ + ev₂`, `v₂′ = fv₂`; `v = xv₁ + yv₂`; shear `(y, θ − y)` | `a′ = ca/f`; `ω(v, Pv) = x²a·ω(v₁, v₂)`; `dα(∂_y, f∂_θ − g∂_t) = f > 0`, `dh(∂_y) = v₁ − (1/f)v₂` | negative torus, as CGH1 §2.2 says | none |
| 8.1 spectrum | `c₀`; `k ≤ 6` on `∂E(1, √2)`; `L ≤ 0` | `∅ ∈ ECC^L` iff `L > 0`; `1, √2, 2, 1 + √2, 2√2, 3`; `ECC^L = 0` | true for `L > 0` | N01 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | AlgebraicTopology §5.2 | yes, "Wang sequence" | yes | sequence of a mapping torus with first map `id − φ_*`; the identification of its map to `H₀(Σ)` with the degree is part of the bullet in 5.3 |
| 5.3 | MorseNovikov §1.1 | yes, "Completion coefficients and convolution" | yes | `Nov(R, H, N)` with `{h : a(h) ≠ 0 ∧ N(h) < C}` finite, for any homomorphism `N` |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes | yes | almost complex foundations |
| 1.5 | ContactGeometry §4.1 | yes, "The symplectization of a contact structure" | yes | `λ = −θ`, `ω = dθ`, `θ` carried to `eᵗα` |
| 4.1 | HeegaardFloer §4.6b (F2.6b) | yes | yes, the local notion only | stated there for spheres; 4.1 says the closed-curve statements are not used |
| 4.1 | HeegaardFloer §4.6e (F2.6e) | yes | yes | positive local intersection multiplicities of distinct simple branches |
| Conventions, 1.1 | ContactGeometry Layer 2 | yes, "Reeb dynamics, contact vector fields and local flow" | yes | Reeb field |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes, "Bundles over the circle" | yes | monodromy of `TauCeti.SmoothMappingTorus φ` is `[φ]` |
| 1.4, 3.2 | AlgebraicTopology §2.1, §6.4 | yes | yes | relative chains of a pair; cap with a fundamental class bijective |
| 7.2 | AlgebraicTopology §5.2 | yes | yes | as for 5.3 |
| 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | headings resolved; content as read in round 2 |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes | yes | Euler classes; transverse sections and local indices |
| Scope (compared) | SymplecticFieldTheory §§0.1, 1.1–1.3; TaubesGromov §1.1; DGFloer §10.1; HamiltonianReduction §R1a.0; HeegaardFloer §3.4 | yes, all | compared only | SymplecticFieldTheory §1.3 states the Stokes formula and the exclusion of closed components for its stable punctured maps |

All suppliers are roadmaps on main. Dependency check output:

    candidate: EmbeddedContactHomologyDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
    depcheck: 29 roadmaps, 118 edges, 0 problem(s)

No UPWARD or CYCLE line. The design declares no supplier gap and makes no supplier addition.

## Verified sound

- **Sources, the sampled targets** (1.2, 1.3, 1.4, 2.1, 2.3, 3.1, 3.2, 3.3, 3.4, 4.1, 4.2, 5.2, 6.1, 6.2, 7.1), read at the locators this round: Hut09 §2.2, (2.1)–(2.12), footnote 5, Definitions 2.4–2.12, Notation 2.13, Definitions 2.14–2.15, Remark 2.16, (1.2), Definitions 4.1–4.6, §4.2, Example 4.8, Proposition 4.9, Example 4.10, Notation 4.11, Definition 4.12; Hut02 Definition 1.1, Proposition 1.6, §2.2, (5)–(9), Definitions 2.2–2.4, Lemma 2.5, §3.1, (11), Proposition 3.1, (13), §3.3; HutLN §1.4 items 1–3, (1.15), §1.5, (1.20), Lemma 1.14 with (1.23)–(1.24), §3.1, (3.1), Proposition 3.7, §3.5, Remarks 3.9, §3.8, (3.15); HS06 Definitions 11.6–11.8 with (107); CGHS §3.3, (22)–(24); CGH0 §4.1, Definition 4.1.1, (P1)–(P4), Proposition 4.1.2(3), Definition 4.3.1, Remark 4.3.2; CGH1 Lemma 2.1.2, §2.2, (2.2.1), the definition of a connector in §3.2, §3.1, Lemma 6.2.3 and the proof of Theorem 6.2.4; CGH3 Lemma 6.1.6. About 95 locators, all supporting the statements as written. The author flagged no locator as unverified.
- **Library.** All 59 Mathlib and Tau Ceti names of the README were looked up at the pins and exist in the files the contract gives. Opened in full: `Module.Dual.IsCylindricalComplexStructure` (fields `apply_one_zero`, `fst_apply_zero`, `apply_snd_apply_zero`, `pos`, `invariant`; `TauCeti/Geometry/Contact/Symplectization/Cylindrical.lean`), `…apply_apply_snd_eq`, `…apply_apply_snd_nonneg`, `…symplectizationForm_apply_eq`, `…compatible`; `TauCeti.SmoothForm.omegaEnergyDensity_nonneg` and `TauCeti.SmoothForm.omegaEnergy_trivialCylinder` (`…/Symplectization/Energy.lean`); `TauCeti.SmoothForm.isStableHamiltonian_of_isClosed`; `TauCeti.SymplecticForm.conleyZehnderIndex` and `…conleyZehnderIndex_eq_sigNeg_sub` (`TauCeti/Geometry/Symplectic/ConleyZehnder.lean`); `TauCeti.GLSymplectic.sign_det_one_sub_eq_negOnePow` (`sign det(1 − B) = (−1)^(n − k)`); `TauCeti.SmoothMappingTorus.flow_one_mk`; `HomologicalComplex.homotopyCofiber` with its `X` and `d` (`Mathlib/Algebra/Homology/HomotopyCofiber.lean`); `ComplexShape.down`.
- **Duplication.** No roadmap on main or at an open head states embedded contact homology, periodic Floer homology, the ECH index, Morse–Bott tori, the ECH spectrum or orbit sets of Reeb orbits (searched by those objects; the hits for "stable Hamiltonian", "relative intersection pairing" and "writhe" are a reduction of Lie group actions, scheme-theoretic intersection numbers and knot diagrams). The pinned Tau Ceti has no stable Hamiltonian theorem for mapping tori, no orbit sets and no writhe of braids around an orbit.
- Overlap check: read ContactGeometry, DGFloer, SymplecticFieldTheory, MorseNovikov, HeegaardFloer; nothing shared: contact forms, Reeb fields and the symplectization stay with ContactGeometry, stable punctured maps with their energy and Stokes formula with SymplecticFieldTheory (the curves of 4.1 include trivial cylinders, which are not stable, and ends at orbits of stable Hamiltonian structures), Novikov coefficients with MorseNovikov, local intersection multiplicities with HeegaardFloer.
- **Organisation.** Layers are named by their mathematics, and no sentence says the roadmap follows a source. Against Hut09, the source cited most, Layers 1–3 use its §§2.1, 2.2, 2.4, 4.1, then 2.3, 2.6, 2.7, then 2.5, 2.7, 2.8, 4.2: not its order, and the order kept is forced (3.1 needs 2.1; 3.2 needs 2.2 and 2.3; 3.4 needs 1.5). Layers 5–8 rest on HutLN, CGHS, HS05, HS06, LT12 and CGH0–CGH3.
- **Completeness and form.** 8 layers, 23 targets, 77 Checks in the plan; every target has hypotheses and a locator; no machine path, date, pull-request number, LaTeX delimiter or `line N` locator in the README or the manifest; the manifest records all 12 cited works, each fetched from arXiv and certified. No Lean file exists at the design stage, so the probes for padding, statable headlines and `#check` do not apply.
- **Headline statements** (from the Summary): mapping tori are stable Hamiltonian (1.1; not in the pinned Tau Ceti); the ECH index with independence of `τ`, additivity, ambiguity and parity (3.3); the ellipsoid formula (3.3); the fibre value and equal areas under monotonicity (5.3). Each is a stated target with the hypotheses of the Summary.
- Downstream use: the ECH index (Hut09, Definition 2.14; consumer "Heegaard Floer homology and ECH through open books"), 6 clauses: orbit sets → 1.3; `H₂(Y, α, β)` → 1.4; `c_τ` → 3.1; `Q_τ` → 3.2 with 2.2–2.3; `μ_τ` → 2.1 on Tau Ceti's `TauCeti.SymplecticForm.conleyZehnderIndex`; independence of `τ` → 3.3.
- Downstream use: the PFH spectral invariant `c_σ(φ)` (CGHS (25); consumer "The simplicity conjecture"), 8 clauses: `Y_φ` with `(dt, ω_φ)` → 1.1; generators → 1.3; a reference cycle `ρ` of class `Γ` → 5.3 (existence bullet, on every closed connected surface); `H₂(Y_φ, α, ρ)` → 1.4; grading `I(α, Z)` → 3.3 through 3.1–3.2; currents → 4.2; differential and regular `J` → 5.3 (cited, a hypothesis); filtration and `c_σ` → 8.2 through the positivity of 4.1.
- Downstream use: hat ECH and its contact class (CGH1 §1.1; same consumer), 5 clauses: ECC → 5.1; `U_z` → 5.2; cone → 6.2 on Mathlib's `HomologicalComplex.homotopyCofiber`; `∂∅ = 0`, `U_z∅ = 0` → 6.1, 5.2; page complexes and direct limits → 7.2.
- Source independence: 24 passages compared with 8 sources (Hut09 Definitions 2.4, 2.5, 2.6, 2.7, 2.11, 2.12, 2.14, 4.1, 4.2, 4.4, 4.5 and §4.2; HutLN §1.4 items 1–3, §1.5, §3.1, §3.8; Hut02 Definition 2.3, Proposition 3.1; HS06 Definition 11.8; CGHS §3.3; CGH0 §4.1; CGH1 Lemma 2.1.2, §2.2; CGH3 Lemma 6.1.6), none shared beyond what the mathematics forces (longest shared run nine words, the opening of the definition of an orbit set); largest share Hut09, 65 of 234 locators; contents compared with Hut09: independent.
- Research link: Layers 1–7 are the vocabulary in which Colin–Ghiggini–Honda (2012 preprints; CGH1 Theorem 1.2.1, CGH2 Theorems 1.0.1–1.0.2) state the isomorphism of Heegaard Floer homology with ECH, and Layers 3, 5, 8 that of the PFH spectral invariants of Cristofaro-Gardiner–Humilière–Seyfaddini (2020); rests on the README's consumers section and on CGHS §3.3, CGH1 §2.

## Not verifiable

- Lean elaboration: not available in this lane, and the design has no Lean file.
- The published numbering of CGH0–CGH3 and LT12: only the arXiv versions were read, as the README's closing note says.
- Taubes's isomorphism (HutLN, Theorem 1.6) and the overtwisted example of 6.1 are cited through HutLN only; the primary papers were not opened.
- LT12 and HS05 were not reopened this round (5.3's cited statements from them were read in round 2 and are unchanged); HT07, Theorem 7.20 is outside the sample.
- Ownership against the open pull requests was checked through the search of their heads, not by reading each folder.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in HutLN at §3.8, definition of `K_η`: the source says the pairs range over the index-one moduli space times all of `Y`; it should be the moduli space times the path `η`; affects nothing.
- **Misprint** in CGH1 at §3.1, after the formula for `dα`: the source says the `t`-derivative of `β_t` equals minus `d_S f_t`; it should be plus `d_S f_t`, by contracting `dα` with `∂_t`; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2: the source says the perturbation parameter tends to one; it should tend to zero, as its condition (P4) states; affects nothing.
- **Error** in Hut02 at §2.1 with (7) and (11): the source says it uses the trivialization-difference convention later fixed in Hut09 (2.1); its formulas use the opposite one; affects a stated result; corrected in print at Hut09, footnote 5.
- **Misprint** in CGH3 at §6.3, before and in the proof of Lemma 6.3.2: the source says to see a section, a proposition and a claim of the first paper whose numbers are left unresolved; it should give those numbers; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "64a316f15948f86920151730b161afb93f99f698", "job": "REV-DESIGN-EmbeddedContactHomologyDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
