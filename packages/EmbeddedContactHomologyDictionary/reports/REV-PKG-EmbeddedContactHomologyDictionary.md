<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34959#issuecomment-7727992941 -->
Review (claude) of ba36270

Verdict: needs_changes

**Source independence:** 24 passages compared with 9 sources, none shared; largest share Hut09, 61 of 215 locators; contents compared with Hut09: independent.

**Research link:** the vocabulary in which Colin–Ghiggini–Honda (2012) state HF = ECH through open books and Cristofaro-Gardiner–Humilière–Seyfaddini (2020) prove the simplicity conjecture via PFH spectral invariants; also Hutchings's ECH capacities (2013 notes). Rests on the README's Downstream consumers and on CGH1, CGHS, HutLN as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The pairing `Q_τ(Z, Z′)` of 3.2 is not well defined for four arbitrary positively transverse weighted links: a component of `α` may cross a different component of `α′`

   An implementer who formalises 3.2 as written ("Let `α, β, α′, β′` be positively transverse weighted links (1.4), for instance orbit sets", README 3.2, first paragraph, with the bullet "`Q_τ` is well defined and symmetric") is asked to prove something false. Two distinct embedded Reeb orbits are disjoint, so Hut09, Definition 2.12 never meets the problem; two distinct positively transverse loops need not be. Take a point `p` where a component `K` of `α` and a component `K′ ≠ K` of `α′` cross, and the local model `[0, ∞) × ℝ³` with collar coordinate `t = 1 − s`, `K` the `x`-axis and `K′` the `y`-axis (both can be positively transverse to `ξ`). Let `S′ = {(t, (0, u′, 0))}` and `S_c = {(t, (u, 0, t·c(t)))}`. For `c ≡ 1` the interiors are disjoint. For `c(t) = t − 1` they meet exactly at `t = 1, u = u′ = 0`, transversally (the four tangent vectors `(0; 1,0,0), (1; 0,0,1), (0; 0,1,0), (1; 0,0,0)` are independent). Both surfaces are embedded, transverse to the boundary, have the same one-strand end braid around `K`, are disjoint from `S′` near the boundary and are homotopic relative to the boundary, so they represent the same `Z`; the linking term does not change, because `S′` has no strands around `K`. So `#(Ṡ ∩ Ṡ′) − ℓ_τ(S, S′)` takes the values `0` and `±1` on one pair of classes.

   Nothing else in the roadmap uses the bad case: `Q_τ(Z) = Q_τ(Z, Z)` has `α′ = α`, the twisted grading of 3.3 glues along the common end `ρ`, and (2.10) is applied with `α′ = α`. The smallest change is one hypothesis in the first sentence of 3.2: any component of `α` and any component of `α′` are equal or disjoint, and likewise for `β, β′` (automatic for orbit sets). The local model above would serve as a negative-control Check. The closing sentence of 3.2 ("The proofs use the end braids only through the identification of 2.2 given by `τ`, so they hold for positively transverse weighted links") then holds under that hypothesis.

2. **F02** (P2) CGH1, Definition 3.2.1 tames by `ds ∧ dt + ω`, not by `ds ∧ λ + ω`, and is strictly stronger than the admissibility of 1.5; the four variants do not agree

   README 1.5 says that on a symplectization its conditions "are those of HutLN §1.3, HT07 Definition 1.1, CGHS §3.1 and CGH1 Definition 3.2.1", asks to "prove that the first four variants agree", and later writes "tameness by `ds ∧ λ + ω` (CGH1 Definition 3.2.1)". CGH1's definition (CGH1 line 653: `J_ς` is `s`-invariant, sends `∂_s` to `R_ς`, preserves `ξ_ς`, and is tamed by `ds ∧ dt + ω`) is for the structure `(α_ς, ω)` with `α_ς = C dt + ς(f_t dt + β_t)` (CGH1 (3.1.1)), so `dt` is not a multiple of `α_ς` where `ς β_t ≠ 0`. The mathematics of 1.5 about `ds ∧ λ + ω` is correct; what is false is that this is CGH1's condition, and with it the claimed agreement.

   Instance. At a point take `T = span(∂_t, e₁, e₂)`, `ω = e¹ ∧ e²`, `α = dt + β` with `β(e₁) = 1`, `β(e₂) = 0` (so `C + ςf = 1`, `ς = 1`). Then `R = ∂_t`, `ξ = span(w₁ = e₁ − ∂_t, w₂ = e₂)`, `ω(w₁, w₂) = 1`. Put `J∂_s = R`, `Jw₁ = μ w₂`, `Jw₂ = −w₁/μ` with `μ = 1/8`: `J` preserves `ξ` and `ω(w, Jw) > 0` on `ξ`, so `J` is admissible in the sense of Hut09, HT07 and CGHS. For `v = ½R + w₁`, `Jv = −½∂_s + μ w₂`, and `(ds ∧ dt + ω)(v, Jv) = ½(½ − 1) + μ = −1/4 + 1/8 = −1/8 < 0`, while `(ds ∧ α + ω)(v, Jv) = 1/4 + 1/8 > 0`. So this `J` satisfies the first three variants and not CGH1's. The converse holds: restricting `ds ∧ dt + ω` to `ξ` gives `ω(w, Jw) > 0`.

   Smallest change: in 1.5 say that CGH1, Definition 3.2.1 tames by `ds ∧ dt + ω`, which implies the conditions here and coincides with them (up to the factor `C`) for `ς = 0`, where `α₀ = C dt`; claim agreement for the three variants HutLN/Hut09, HT07 and CGHS only; and drop "(CGH1 Definition 3.2.1)" after "tameness by `ds ∧ λ + ω`". The instance above is a ready negative-control Check.

3. **F03** (P2) The class `[ω_φ] ∈ H²(Y_φ; ℝ)`, its pairing with `H₂`, and the integrals `∫_Z ω` over relative classes are used throughout Layers 5, 7 and 8 and no layer, supplier section or pinned declaration is cited for them

   The monotonicity headline, the Novikov completion and both PFH spectral invariants rest on these objects: the equation `[ω_φ] = ν (c₁(ξ) + 2 PD(Γ))` "in `H²(Y_φ; ℝ)`" (Conventions, Monotonicity), `⟨[ω_φ], Z − Z′⟩` and the height `−⟨[ω_φ], ·⟩` on `H₂(Y_φ)` (5.3), the flux `∫_B ω` over a 2-chain (7.2), and the action `A(α, Z) = ∫_Z ω` for `Z ∈ H₂(Y, α, ρ)` (8.2). These need integration of a closed 2-form over singular 2-chains, its descent to (relative) homology, and the comparison of the de Rham class with real singular cohomology in which the integral class `c₁(ξ) + 2 PD(Γ)` lives. The `*Needs:*` lines of 5.3, 7.2 and 8.2 and the supplier contracts name none of this; the only period homomorphism the README cites is `TauCeti.SmoothMappingTorus.timePeriodHom`, which is in degree one (`TauCeti/Geometry/Manifold/DeRham/MappingTorus.lean`; the underlying `TauCeti.homologyPeriodHom` in `DeRham/HomologyPeriod.lean` is defined on `H₁` only). So the statement the simplicity-conjecture consumer needs, `c_σ(φ) = inf{L : σ ∈ im(PFH~^L → PFH~)}` with `PFC~^L` cut out by `∫_Z ω_φ ≤ L`, has a clause with no provider.

   The owners exist on main: DifferentialGeometry, Layer 8 (the de Rham theorem; its summary names chain integration and the de Rham isomorphism at 8.3–8.5) and DeRhamCohomologyAndDuality, Layer 3 (relative de Rham theory; §3.2 is relative integration). Smallest change: add to the `*Needs:*` of 5.3, 7.2 and 8.2, to the Conventions entry on monotonicity and to the supplier contracts the sections of those two roadmaps that provide (a) the pairing `H²_dR × H₂ → ℝ` compatible with the integral lattice and (b) the integral of a closed 2-form over a relative class with one-dimensional boundary support, each resolved by section; where the pinned Tau Ceti already realises one of them, name the declaration instead. I read those roadmaps' summaries and headings, not every item, so the exact subsection is for the author to pick.

4. **F04** (P2) Two statements 4.1 asks to prove are, by the README's own account, statements of SymplecticFieldTheory §1.3, a roadmap on main

   README 4.1 lists under "Prove the following" the contact-case Stokes identity `∫_C dλ = A(α₊) − A(α₋) ≥ 0` and "A closed `J`-curve in a contact symplectization is constant", and then says: "For contact ends the last two statements are those of SymplecticFieldTheory §1.3 for its stable punctured maps. Here they are proved for the curves of this section". The Scope section repeats it ("In the contact case their Stokes identity and the constancy of closed curves are SymplecticFieldTheory §1.3's statements"). SymplecticFieldTheory §1.3 on main reads: "Prove positivity, the end Stokes formula, action bounds, and the exclusion of nonconstant closed components in the exact case". A closed curve has no ends, markers or nodes, so the second statement is the same theorem about the same object; 6.1 then uses it. That gives the theorem two owners, and SymplecticFieldTheory is the earlier one in the merge order.

   Smallest change: cite SymplecticFieldTheory §1.3 in the `*Needs:*` of 4.1 (and in the supplier contracts) for the constancy of closed curves and for the contact Stokes identity, and keep as this roadmap's own target only what §1.3 does not state: that a curve of 4.1, whose ends converge in `C^∞` to iterates `γ^k`, is a punctured map to which §1.3 applies. If a hypothesis of §1.3 fails for the curves of 4.1 (for instance nondegeneracy of the limit orbit in its convergence statement), say which, and keep only that case here.

**Summary.** The package is careful and almost all of it survives recomputation: every sampled locator was found in the text, every Check I recomputed is true, the one Lean statement elaborates with `sorry` as its only warning and is not padding. Four points need a change before acceptance: the relative intersection pairing of 3.2 is not well defined at the generality stated (two links at the same end may cross), 1.5 identifies its admissibility condition with a definition of CGH1 that is strictly stronger, the pairing of `[ω]` with homology and the integrals `∫_Z ω` have no cited supplier, and two statements of 4.1 are ones the README itself says SymplecticFieldTheory §1.3 already makes. There are three small corrections and two format notes, none blocking.

## C01 — `TauCeti.TopPair.singularHomologyFunctor` does not exist at the pin; the declaration is `TopPair.singularHomologyFunctor`

The name is cited in the `*Needs:*` of 1.4 (line 355) and in the Tau Ceti supplier contracts (line 1467). In `TauCeti/AlgebraicTopology/Singular/Relative.lean` the functor is declared inside `namespace TopPair` with no enclosing `TauCeti` namespace; `#check @TauCeti.TopPair.singularHomologyFunctor` fails with an unknown identifier and `#check @TopPair.singularHomologyFunctor` succeeds. Write the name without the `TauCeti.` prefix in both places. Every other library name in the README and the Lean file (72 of them) resolved by `#check` at the pin.

## C02 — The first "Prove" bullet of 1.2 restates three Tau Ceti theorems without saying so

"`P_γ` is a symplectic linear map. Its characteristic polynomial does not depend on the base point, and `P_{γ^k} = P_γ^k`" is exactly `TauCeti.SmoothForm.IsStableHamiltonian.isSymplectomorphism_linearizedReturnEquiv`, `charpoly_linearizedReturn_eq_of_flowOf` and `linearizedReturn_natCast_mul` (`TauCeti/Geometry/Contact/StableHamiltonian/Flow.lean`), which appear only in the `*Needs:*` line. A reader takes the bullet for work to do. Attach the three names to the bullet as the other bullets of 1.2 do (the finiteness and mapping-torus bullets already name their declarations), and keep as targets what is new: the passage to `Flow.ClosedOrbit`, and `det(1 − P) = 2 − tr P` with its consequences.

## C03 — The definition of a `τ`-representative in 2.3 omits the clause its first Check relies on

2.3 defines a `τ`-representative as one "whose end braids are `τ`-trivial parallel strands in distinct rays", and the first Check then says the trivial cylinder is not one "because its projection to `Y` has rank one". That reason is the first clause of Hut02, Definition 2.3 (the projection to `Y` is an immersion near the boundary; Hut02 line 380), which the README's definition does not state. Add the clause to the definition, so that the Check tests the definition given.

## N01 — In 3.2, symmetry of `Q_τ` is attributed to Hut02, Lemma 2.5; the lemma gives well-definedness and the change formulas, and symmetry is the sentence before it (also stated after Hut09, Definition 2.12). Cite Hut09 there, or "Hut02 §2.4".

## N02 — The Downstream consumers section assigns open books and the HF-curve index to "the comparison roadmap named above", which exists neither on main, nor as an open pull request, nor as a package. The text does say "planned separately"; "a planned roadmap" in the Not-treated list would keep a reader from searching for it.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EmbeddedContactHomologyDictionary/Suggested.lean`: exit 0, one warning (`declaration uses sorry`, line 70). No `set_option`, no sorry'd data, one theorem, no definitions. `#check @` of the theorem: binders `[IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M]`, `φ`, `hσ`, `σ.IsSymplectic` are all in the elaborated type and match README 1.1 (mapping tori).

**One-tactic probe (every sorried theorem: 1).** `simp` (no progress), `rfl`, `infer_instance`, `aesop`, `grind`, `constructor <;> simp_all` all fail on `isStableHamiltonian_timeForm_fiberForm`; no Tau Ceti file states `IsStableHamiltonian` for the time and fibre forms (searched `Geometry/Symplectic/Manifold/Suspension/`, `DifferentialForm/MappingTorus.lean`, `VectorField/MappingTorus.lean`). Not padding.

**Headline theorems (4).** Mapping tori are stable Hamiltonian: stated. ECH index, ellipsoid, monotonicity: named in the module docstring as not statable, with the missing carriers (relative Chern number, braids with writhe in a trivialization, `PD(Γ)` as a class). The declarations it names for comparison (`TauCeti.cylinderClutchingNumber`, `TauCeti.OrientedPDCode.writhe`, `TauCeti.SmoothMappingTorus.evalFundamentalClass_mk_eulerClass_verticalOrientation`, `TauCeti.HomologicalOrientation.bijective_singularCapLinearMap_intFundamentalClass`) exist at the pin.

**Library names.** 73 names checked by `#check` in one file against the pin; 72 resolve, one does not (C01). Statements opened and compared: `TauCeti.SmoothForm.IsStableHamiltonian` (`Geometry/Contact/StableHamiltonian.lean`: closed, `Module.Dual.IsContact` at each point, kernel condition; no orientation, as the Conventions say); `Module.Dual.IsCylindricalComplexStructure` (`Geometry/Contact/Symplectization/Cylindrical.lean`: five fields including `invariant`, as the contracts say); `TauCeti.SymplecticForm.conleyZehnderIndex_eq_sigNeg_sub` (index `sigNeg Q − n` with `ω(Lw, u) = Q(w, u)`); `TauCeti.GLSymplectic.sign_det_one_sub_eq_negOnePow` (`sign det(1 − B) = (−1)^{n − k}`); Mathlib `HomologicalComplex.homotopyCofiber.d` (`−d_F` on the first summand, `φ + d_G` into the second); `TauCeti.SmoothMappingTorus.homeomorphMappingTorus` (to the topological torus of `φ⁻¹`).

**Adversarial table** (sampled targets, headlines, and every target a finding touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, trivializations | `τ′ = ρ⁻¹∘τ` | `τ′ − τ = deg(τ∘τ′⁻¹) = deg ρ = 1`; `CZ_{τ′} = CZ_τ − 2k`; `w_{τ′} = w_τ − m(m−1)`, matching Hut09 (2.4), (2.7) | true | none |
| Conventions, CZ sign | `L = εJ₀`, `ω(e₁, J₀e₁) = 1` | `Q(w,w) = −ε‖w‖²`, `sigNeg = 2`, index `2 − 1 = 1`; matrix index on `Matrix.J` basis gives `−1` for the same matrices in a `+1` basis | true | none |
| Conventions, writhe embedding | Jacobians at `θ = 0` | Hut09 map: `det[(0,1,0),(½,0,0),(0,0,−½)] = +¼`; alternative map: `−1` | true | none |
| Conventions, monotonicity | `S²`, area `A`, degree `d` | `⟨c, [S²]⟩ = 2 + 2d`, `ν = A/(2+2d) > 0`, LT12's `λ = −ν < 0` | true | none |
| 1.1 mapping tori (headline, Lean) | `dim M = 0`; odd `dim M`; `σ = f σ₀` with a zero | point: `(dt, 0)` on `S¹`, `IsContact` holds vacuously on `ker dt = 0`, `R = ∂_t`; odd: hypothesis empty; degenerate `σ`: fails, as the Check says | true | none |
| 1.1 same 2-form | `α_t = (1−t)α₀ + tα₁` | `α_t(R₁) = (1−t)α₀(R₁) + t > 0`; `ι_{R₁} dα_t = 0` | true | none |
| 1.1 Check, CGH1 interpolation | `ι_{∂_t} d(f dt + β)` | `−d_S f + ∂_t β`; zero iff `∂_t β = d_S f`; then `dα₁ = d_S β`; for `β − t d_S f`: `−2 d_S f` | true (source sign slip, below) | none |
| 1.1 Check, `S³` | `λ₀(R)` | `½ · 2 · Σ(x² + y²) = 1`, period `π` | true | none |
| 1.2 types and signs | `diag(2, ½)`, `diag(−2, −½)`, rotation `2π/5`, `−1` | `det(1−P) = −½, 9/2, 2 − 2cos(2π/5) ≈ 1.38, 4`; `(−1)² = 1` degenerate | true | C02 |
| 1.3 orbit sets | `∂E(1, √2)`, `L = 3`; `h·h` | actions `0, 1, 1.414, 2, 2.414, 2.828`; `(3,0)` has `3`, `(2,1)` has `3.414`; `ε(h²) = −1 ≠ ε(h)²` so admissibility is needed | true | none |
| 1.5 admissible `J` | `Je₁ = e₂ + εR`, `Je₂ = −e₁ + ε∂_s` | `J²e₁ = −e₁`, `J²e₂ = −e₂`; form `= a² + b² + x² + y² + ε(ax − by)`, positive for `|ε| < 2` | Check true | none |
| 1.5 "four variants agree" | `μ = 1/8`, `v = ½R + w₁` | `(ds∧dt + ω)(v, Jv) = −1/8`; `(ds∧α + ω)(v, Jv) = 3/8` | false for CGH1's variant | R02 |
| 2.1 CZ | `θ = 1/√2`, `k = 1..4`; `τ′`; `m = 2` | `1, 3, 5, 5`; `θ′ = −0.293`, `CZ = −1`; `μ_τ = 4`, `μ_{τ′} = −2`, difference `6 = (m² + m)` | true | none |
| 2.1 parity | elliptic, `h₊` (`n = 0`), `h₋` (`n = 1`) | `(−1)^{CZ+1} = +1, −1, +1 = ε` | true | none |
| 2.2 half twist | crossing at `θ = π` | heights `∓r/2`→ strand `y = −r` on top; directions `(r/4, 1)`, `(−r/4, 1)`; cross product `r/2 > 0`: right-handed, writhe `1`; full twist `2 = 0 + 0 + 2ℓ`, `ℓ = 1` | true | none |
| 3.1 `c_τ` | `τ′` on `γ₁`, `m = 1` | `c_{τ′} = c_τ − m(τ − τ′) = 1 + 1 = 2` | true | none |
| 3.2 `Q_τ(Z, Z′)` well defined | crossing components, `c ≡ 1` and `c(t) = t − 1` | interior counts `0` and `±1`, linking term unchanged | false at stated generality | R01 |
| 3.2 change formulas | `A ∈ H₂`; `τ′`, `m = 1` | `Q(Z+A) = Q(Z) + 2A·Γ` from (2.10) twice and symmetry; `Q_{τ′}(γ₁) = 0 + 1` | true | none |
| 3.2 representative formula | change of `τ` on both sides | `m(τ − τ′)` on the left; `−m(m−1)(τ − τ′) + m²(τ − τ′) = m(τ − τ′)` on the right | consistent | none |
| 3.3 independence of `τ` (headline) | one unit, multiplicity `m` | `m + m² − (m² + m) = 0`; on `γ₁`: `2 + 1 − 1 = 2` | true | none |
| 3.3 ellipsoid (headline) | `∂E(1, √2)`: `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` | formula gives `2, 4, 6, 8, 10, 12`; sum of terms `(m₁+m₂) + 2m₁m₂ + Σ(2⌊·⌋+1)` equals the closed form; F1.4 sign gives `I(γ₁) = 0`, collision with `∅` | true | none |
| 3.3 fibre value (headline) | `S²`, `T²`, genus 2 with `d = 1`; `S¹ × Σ₂` | `2 + 2d`, `2d`, `0`; class vanishes on `[Σ]` and on tori `S¹ × c` | true | none |
| 3.3 twisted grading | rotation of `S²`, `d = 1`, `γ₀` off the poles | `CZ(γ₊) = 1`, `CZ(γ₋) = −1`, `c = Q = 0`; `I = 1, −1`; difference `2 = 0 + 0 + 1 − (−1)`; both odd | true | none |
| 3.4 closed classes | line in `ℂP²`, exceptional sphere | `3 + 1 = 4`; `1 − 1 = 0`; adjunction `3 = 2 + 1`, `1 = 2 − 1` | true | none |
| 4.1 Fredholm index | plane at `γ₁`; change of `τ` at an end of multiplicity `q` | `−1 + 2 + 1 = 2`; `2q(τ − τ′) + 2q(τ′ − τ) = 0` | true | R04 (ownership) |
| 4.2 non-additivity | plane over `γ₁` with `ℝ × γ₂` | `8 − 4 = 4 ≠ 2 + 0` | true | none |
| 5.1 complex | parity of a differential term | `I = 1` forces `ε(β) = −ε(α)` | true | none |
| 5.2 `U` | index-2 steps on `∂E(1, √2)` | `2→0, 4→2, 6→4, 8→6, 10→8` with actions decreasing | true | none |
| 5.3 monotonicity (headline) | `T²`, `φ = id`, `Γ = d[S¹×pt]`; genus 2, `d = 1` | `ν = A/(2d)`; `⟨c(Γ), [Σ]⟩ = 0` against area `A > 0`: no `ν` | true; `[ω_φ]` pairing unowned | R03 |
| 5.3 reference cycles | shear `(x + f(y), y)`, `f(y₀) = 0`, `f(y₁) = 1` | `[γ₁] − [γ₀] = ±(1, 0)`; `Γ = 2[γ₀] ± (1,0)` not divisible by 2; perturbed trace `2 ± ε f′ g″` | true | none |
| 6.1 contact class | current from `∅` | `0 ≤ −A(β)` forces `β = ∅` | true | R04 (closed curves) |
| 6.2 cone | grading; ellipsoid model; base-point map | `ECĈ_n = ECC_n ⊕ ECC_{n−1}`, `D` of degree `−1`; Mathlib `X n = F_{n−1} ⊕ G_n` with `F_k = ECC_{k+1}`, `G_k = ECC_{k−1}`; homology `𝔽₂(ζ₀, 0)`; second components `U_{z′}a + ∂Ka` against `U_z a + K∂a` | true | none |
| 7.1 sign of a torus | basis change; CGH1's boundary form | `a′ = ca/f`; with `R = (−y∂_θ + ∂_t)/(f₀ − g₀y − y²/2)` the time-`f₀` flow gives `∂_y ↦ ∂_y − ∂_θ + (g₀/f₀)∂_t = v₁ − (1/f₀)v₂`: `a = −1/f < 0` | true | none |
| 7.2 perturbed structure | `R′ = R₀ + λX` | `(ω + λ df ∧ α₀)(R′, ·) = λ² df(X) α₀ = 0` | true | R03 (flux integral) |
| 8.1 spectrum | `∂E(1, √2)` | `c₁..c₆ = 1, √2, 2, 1+√2, 2√2, 3`; `c₀ = 0` with `η = [∅]` for every `L > 0` | true | none |
| 8.2 action | `Z ↦ Z + [S²]` | action `+A`, grading `+(2 + 2d)`; contact case `∫_{S²} dλ = 0` | true; `∫_Z ω` unowned | R03 |

**Sources: sampled locators (all read in the texts).** 1.1: Hut09, Definition 2.1 and Examples 2.2–2.3 (lines 220–251); CGHS §3.1, Example 3.2, §3.1.1 observations 1–2 (lines 903–1005); CGH1 §3.1 (lines 632–650). 1.2: Hut09 §2.2 (lines 252–268); Hut02 §1.2 (lines 76–89); HutLN, Example 1.8. 1.3: Hut09, Definition 2.4; Hut02, Definition 1.1; HS06, Definition 11.6; HutLN §1.4 item 3. 1.5: Hut09, Definitions 4.1–4.2; HT07, Definition 1.1; CGHS §3.1; HS05 §2 (lines 239–244); CGH1, Definition 3.2.1 (R02). 2.1: Hut09 (2.1)–(2.4), footnote 5, Notation 2.13, (2.12); HutLN (3.2); Hut02 (7). 3.1: Hut09, Definition 2.6, (2.5), (2.6); Hut02 §3.3; HutLN, Exercise 3.10. 3.2: Hut09, Definition 2.12, (2.10), (2.11); Hut02, Lemma 2.5, Proposition 3.1(b) with (13), §3.3. 3.3: Hut09, Definitions 2.14–2.15, Remark 2.16; HutLN (3.6), (3.7), Remarks 3.9, (3.12), (3.13), Exercise 3.11; Hut02, Proposition 1.6; CGHS (22)–(24). 5.1: HutLN §3.5, (1.15), Lemma 5.10, Theorem 1.6; HT07, Theorem 7.20; HS06, Definitions 11.8–11.9 and (107); Hut09 footnote 3. 5.2: HutLN §3.8, (3.15), §1.4 item 1, Proposition 4.1. 5.3: HS05 (5)–(8) and "The chain complex"; LT12, Definition 1.1, (1.6), Corollary 1.3, (6.4), (6.6); CGHS (19). 6.1: HutLN §1.4 item 2; CGH1, Lemma 6.2.3 and Theorem 6.2.4. 7.1: CGH0 §4.1, Definition 4.1.1, (P1)–(P4), Proposition 4.1.2(3), Definition 4.3.1, Remark 4.3.2; CGH1, Lemma 2.1.2 and (2.1.1). 7.2: CGH1 §§2.2, 3.3, 3.7, (2.2.1); CGH0, Lemma 7.3.1; CGH2, Theorems 1.0.1–1.0.2. 8.2: CGHS §3.3, (25), observations 1–2, Remark 3.10. Also CGH3, Lemma 6.1.6. No locator was flagged as unverified by the author. All twelve cited works are in the manifest.

**Supplier citations (all sections are new in this round).**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContactGeometry Layer 2 | yes (main) | yes | Reeb field with `α(R) = 1`, `ι_R dα = 0` |
| 1.2, Conventions | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes (main) | yes | monodromy of `SmoothMappingTorus φ` is `[φ]` |
| 1.4 | AlgebraicTopology §2.1 | yes (main) | yes | relative chains on `TopPair` |
| 1.4, 3.2, 5.3 | AlgebraicTopology §6.4 | yes (main) | yes | closed-manifold duality by cap with a fundamental class |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes (main) | yes | tame and compatible `J` |
| 1.5, Conventions | ContactGeometry §4.1 | yes (main) | yes | `θ ↦ e^t α`, `ω = dθ` |
| 2.2 | GeometricTopology Conventions, §4.2 | yes (main) | yes | right-handed crossing `+1`, Hopf link `+1`; regular projections |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes (main) | yes | §2.3 states the closed case; the relative count is 3.1's own target |
| 4.1 | HeegaardFloer §4.6b (F2.6b), §4.6e (F2.6e) | yes (main) | yes | somewhere injectivity; positive local intersection multiplicities |
| 5.3 | MorseNovikov §1.1 | yes (main) | yes | support condition `{a(h) ≠ 0 ∧ N(h) < C}` finite; `N = −⟨[ω_φ], ·⟩` allows action `→ −∞` |
| 5.3, 7.2 | AlgebraicTopology §5.2 | yes (main) | yes | Wang sequence with `id − φ_*` |
| 5.3, 7.2, 8.2 | (none) for `[ω]` and `∫_Z ω` | — | — | R03 |
| 4.1 | SymplecticFieldTheory §1.3 (compared, not consumed) | yes (main) | states the two results 4.1 re-proves | R04 |

Compared-only citations resolved: HeegaardFloer §3.4 (F1.4) ("a small positive rotation on ℝ² has index −1"), SymplecticFieldTheory §§0.1, 1.1 (Check: index `−1` in the F1.4 normalization), 1.2, 1.3, DGFloer Conventions (Floer grading, `μ = −CZ_HF`), Layer 7.C and §10.1, TaubesGromov §1.1, HamiltonianReduction §R1a.0.

**Dependency check.** Output: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every supplier named is on main; none is on the never-cite list.

**Duplication audit.** Searched the roadmaps on main and the open roadmap pull requests for embedded contact homology, ECH index, periodic Floer, stable Hamiltonian, relative intersection pairing, ECH spectrum, Morse–Bott torus: no roadmap plans these objects (the hits for "stable Hamiltonian" and "relative intersection pairing" are Hamiltonian reduction for GGP pairs and arithmetic surfaces). The list of packages under review holds no other package. `additions.json` is empty and the README has no supplier gap. No id is cited that an open pull request drops.

Overlap check: read ContactGeometry, DGFloer, MorseNovikov, SymplecticFieldTheory, TaubesGromov (and HamiltonianFloerOperations by search only); shared: the contact Stokes identity and the constancy of closed curves in an exact symplectization, owner SymplecticFieldTheory §1.3 (R04); nothing else shared.

**Downstream use.**

- Downstream use: PFH spectral invariant `c_σ(φ)` (the simplicity-conjecture consumer, README Downstream consumers and CGHS (25)), 9 clauses: mapping torus with `(dt, ω_φ)` → 1.1; `d`-nondegenerate `φ` and finiteness → 1.2, 1.3, `TauCeti.IsNondegenerateUpToPeriod`; reference cycle with `τ₀` → 5.3, 3.3; `Z ∈ H₂(Y_φ, α, ρ)` → 1.4; grading `I(α, Z)` → 3.3; admissible `J`, currents → 1.5, 4.2; differential and `∂² = 0` → 5.3 (cited, hypothesis); action `∫_Z ω_φ` → **no provider** (R03); filtration and infimum → 8.2.
- Downstream use: hat ECH with its contact class (the open-book consumer, CGH1 §1.1), 6 clauses: nondegenerate contact form → 1.1, 1.2; `ECC` and `∂` → 5.1; `U_z` and its chain-map property → 5.2 (cited); cone and grading → 6.2, Mathlib `HomologicalComplex.homotopyCofiber`; `∂∅ = 0` → 6.1 (uses closed curves constant: R04); `U_z ∅ = 0` → 5.2.
- In Lean: the one statable headline is stated; I checked its elaborated type against README 1.1 and needed no further hypothesis.

**Copyright and arrangement.** Passages set beside the sources: Hut09 Definitions 2.1, 2.4–2.12, 4.1–4.6; HutLN §1.4 items 1–3, §3.1, §§3.5–3.8; CGHS §3.1, §3.1.1, §3.3; Hut02 Definitions 2.2–2.3, §3.1; HS05 §2; LT12 Definition 1.1; CGH0 §4.1; CGH1 Lemma 2.1.2, §3.1, §3.3. No sentence is reproduced; the closest are definitions the mathematics fixes (the current of 4.2 shares four consecutive words with HutLN line 1430). Hut09's §2 runs 2.1 structures, 2.2 orbits, 2.3 Conley–Zehnder, 2.4 orbit sets, 2.5 Chern class, 2.6 braids, 2.7 pairing, 2.8 index; the README has 1.1, 1.2, 2.1, 1.3–1.4, 3.1, 2.2, 2.3 with 3.2, 3.3: a different order, grouped in three layers by what the index needs, with cobordisms in Layer 1 and Layers 4–8 drawn from other sources. Not a mapping onto a table of contents.

Source independence: 24 passages compared with 9 sources, none shared; largest share Hut09, 61 of 215 locators; contents compared with Hut09: independent.

Research link: the vocabulary in which Colin–Ghiggini–Honda (2012) state HF = ECH through open books and Cristofaro-Gardiner–Humilière–Seyfaddini (2020) prove the simplicity conjecture via PFH spectral invariants; also Hutchings's ECH capacities (2013 notes). Rests on the README's Downstream consumers and on CGH1, CGHS, HutLN as read.

## Not verifiable

- The published numbering of CGH0–CGH3 (Geom. Topol. 2025, Publ. IHÉS 2024): only the arXiv versions were read; the README and the manifest say so.
- The results the README cites without proving (ECH-regularity of generic `J`, `∂² = 0`, invariance, the relative adjunction formula and index inequality, `Uζ_k = ζ_{k−1}`): I checked the locators, not the proofs.
- LeanSearch near-matches for the Lean docstring were not available; the duplication check of the Lean statement rests on the search by constants and on reading the Tau Ceti files named above.

## Source issues

- **Misprint** in HutLN at §3.8, definition of `K_η` (before (3.15)): the source says the count runs over pairs of an index-one current and a point of the whole three-manifold; it should be a point of the path `η`; affects nothing.
- **Misprint** in CGH1 at §3.1, first paragraph: the source says the `t`-derivative of `β_t` equals minus the fibre differential of `f_t`; from its own formula for `dα` it should be plus that differential; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2: the source says the perturbation parameter tends to one; by (P4) of its §4.1 it should tend to zero; affects nothing.
- **Error** in Hut02 at §2.1 with (7) and (11): the source says it uses the convention that Hut09 (2.1) later fixes; its formulas use the opposite one, consistently; affects nothing; corrected in print at Hut09, footnote 5.

## For the human reviewers

- Scope: the README's two named consumers ("Heegaard Floer homology and ECH through open books", "The simplicity conjecture") are planned roadmaps that exist neither on main nor as pull requests; the dictionary is ahead of its users (README, Downstream consumers).
- Licence: all twelve sources were read from arXiv; CGH0–CGH3 are cited by arXiv numbering because the published numbering was not compared (`sources.toml`, `version_note` of each).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ba362707bafcdf2de13a79050943322aedd44427", "job": "REV-PKG-EmbeddedContactHomologyDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
