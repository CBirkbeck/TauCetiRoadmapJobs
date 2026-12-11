# Review of ClassicalSolutionsOfLinearElasticity (pull request #5441 at 71e9e80)

**Verdict:** accepted

**Summary.** Accepted: every one of the twelve statements was recomputed (fields, stresses, constants of each "exactly when", the jumps, the two integrals) and agrees with the README and with `Suggested.lean`, which elaborates with `sorry` as its only warning; both suppliers state what is cited. There are three small corrections and three format notes, none blocking. Love's treatise, the only external source, could not be read through the sources service, so none of its locators was checked against the text; that, and the placing of the subject, are left to the human reviewers.

## C01 — The `*Needs:*` lines of 2.1, 4.1, 5.1 and 5.2 point at §1.1, which provides none of what those sections use

An implementer of the screw dislocation or of the torsion field reads "*Needs:* §1.1" (lines 353, 396, 420; "§1.1 (definitions)" in the Dependencies of Layers 4 and 5, lines 384 and 438) and is sent to Lamé's radial fields, on which 4.1, 5.1 and 5.2 do not depend: §1.1 defines only `lameRadial`. What these sections use is the Lamé operator and the stress, partial derivative and divergence, which belong to the suppliers. Write, in each of those lines, "EllipticSystemsAndElasticity §4.4; HalfSpaceElasticityAndHertzContact §1.1" (2.1 does also use §1.1 at `n = 2`, so it keeps §1.1 and adds the two).

## C02 — The closing claim of 5.2 (free lateral surface, twisting couple `Cτ`) uses §5.1 and a formula for the couple that is stated nowhere

The sentence after the displayed integral (lines 416–418) says that the couple is `Cτ` with `C = 9√3μa⁴/5`, but the theorem of 5.2 only evaluates the integral, the `*Needs:*` line does not list §5.1, and the identity that links the two, `M = ∫_T (x₁σ₂₃ − x₂σ₁₃) = μτ ∫_T (x₁² + x₂² + x₁∂₂φ − x₂∂₁φ)` (from the stresses of §5.1), is not written. Add that one line to the sentence and "§5.1 (for the consequence)" to the `*Needs:*` line.

## C03 — The route of 3.1 derives again the two stress formulas that EllipticSystemsAndElasticity §5.3 states

§5.3 of the supplier has, under "Prove", `σ₁₁ + σ₂₂ = 4 Re φ′` and `σ₂₂ − σ₁₁ + 2iσ₁₂ = 2(z̄φ″ + ψ′)` for Kolosov's displacement. The route of 3.1 (lines 278–280) obtains the same two identities from `∂_z u`, `∂_z̄ u` without saying they are the supplier's, and 3.2 then cites "the formulas of the route of §3.1". A reader cannot tell whether these are targets here or there. Say in 3.1 that the two formulas are those of EllipticSystemsAndElasticity §5.3, read in the carrier `planeStress` (which that roadmap does not declare), and keep the derivation as the route if wanted; in the supplier contracts, add the stress formulas to the §5.3 entry.

## N01 — `TauCeti.PDE.annulusTorsionStressFunction` (line 481) reads as a Tau Ceti declaration

The pinned Tau Ceti has no such name; the sentence means a declaration of the outside repository whose namespace happens to be `TauCeti.PDE`. Say "in PaperLib's `TauCeti.PDE` namespace".

## N02 — Two Mathlib inputs are named in words or by the less fitting declaration

"Mathlib smoothness of the norm off the origin" (1.1) is `contDiffAt_norm` (`Mathlib/Analysis/InnerProductSpace/Calculus.lean`). For the integral of 4.2, which is over `ℂ`, the fitting statement is `Complex.integral_comp_polarCoord_symm` (`Mathlib/Analysis/SpecialFunctions/PolarCoord.lean`), not the one on `ℝ × ℝ`.

## N03 — 3.1 and 4.2 carry no external locator

Both are proved in full in the README, which suffices; the general far field of 3.1 is standard in the complex-variable literature, and a locator beside "Proved here" would help a reader who wants a second reference.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Lamé's radial fields | general `n`; `n = 1`; `n = 2`, `λ = μ = 1`, `A = 0`, `B = 1`, `x = (3,4)` | `div u = nA`; stress `((nλ+2μ)A + 2μB/rⁿ)δ − 2nμB xx/rⁿ⁺²`; `n = 1` gives `(λ+2μ)A`; `σ₀₀ = 50/625 − 36/625 = 14/625` | agrees with README and Lean | none |
| 1.2 Shell | solved the 2×2 system; `n = 2, 3`, `a = 1`, `b = 2`, `p_a = 1`, `p_b = 0`; shrink fit `a,c,b = 1,2,3` | `B = (p_a−p_b)aⁿbⁿ/(2(n−1)μ(bⁿ−aⁿ))`, `A` as stated; hoop `5/3`, `5/7`, `3/14`; `δ = 384P/120 = 16P/5`; plane-stress factor `1/E` | agrees | none |
| 1.3 Cavity | both directions; control `A = 1` | `σ_rr = −p(a/r)ⁿ`, `σ_θθ = p(a/r)ⁿ/(n−1)`; diagonal limit `(nλ+2μ)A` forces `A = 0`; control gives `σ_rr(a) = (nλ+2μ) − (nλ+2μ+p) = −p` | agrees | none |
| 1.4 Radial classification | `n = 1`; general `n`; `λ = −2μ` | `Lu = (λ+2μ)g′x/r`, `g = f′ + (n−1)f/r`; `n = 1`: `f″ = 0`, `f = Ar + B`, exponent `n − 1 = 0` in Lean; `λ = −2μ`: every `f` | agrees; hypothesis needed | none |
| 2.1 Rotating field | `w = −Cr²x`; `x = 0` with `B = 0` | `div w = −4Cr²`, `Lw = −ρω²x`; `σ_θθ` coefficient `(4λ+2μ)C = (1+3ν)ρω²/8`; `σ_rr − σ_θθ = −4μB/r² − 4μCr²`, Lean's `(2−2ν)/8` equals `4μC/ρω²`; at `0` Lean's `0/0 = 0` matches `2(λ+μ)Aδ` | agrees | none |
| 2.2 Free discs | solved both; `λ = μ = 1`, `ρ = ω = 1`, `b = 2`, `a = 1` | `A = K b²/(2(λ+μ))`, annulus `B = Ka²b²/(2μ)`, `K = (3+ν)ρω²/8`; centre `5/3`; hole `7/2`; limit `10/3 = 2·5/3`; determinant `4μ(λ+μ)(b²−a²)/(a²b²)` | agrees | none |
| 3.1 Kirsch | boundary condition coefficient by coefficient; uniaxial, biaxial, shear | coefficients `β = −2Γa²`, `α = −conj(Γ′)a²`, `δ = −conj(Γ′)a⁴`; hoop `4Γ + 4Re(conj(Γ′)e^{−2iθ})`: `3T`, `−T`, `2T`, `4τ` at `−π/4`; far field `4Γ`, `2Γ′`; supplier's uniaxial potentials recovered | agrees | C03 |
| 3.2 Edge dislocation | `b = 1`, `b = i` | `γ = −iDb/2`; jump `πiγ(κ+1)/μ = b`; `b = 1`: trace `−2Dy/r²`, `σ₁₂ = Dx(x²−y²)/r⁴`, `σ₂₂−σ₁₁ = 4Dx²y/r⁴`; `b = i`: trace `2Dx/r²`, `σ₁₂ = Dy(x²−y²)/r⁴`; plane strain `D = μ/(2π(1−ν))` | agrees with all three Lean entries | none |
| 4.1 Screw dislocation | stresses, jump, cylinder traction | `σ₁₃ = −μbx₂/(2πr²)`, `σ₂₃ = μbx₁/(2πr²)`, `σ₃₃ = 0`; jump `(b/2π)(π − (−π)) = b`; `σ₁₃x₁ + σ₂₃x₂ = 0` | agrees | C01 |
| 4.2 Energy | density, integral | `W = μ|∇w|²/2 = μb²/(8π²r²)`; `∫ 2πr W dr = (μb²/4π) log(R/r₀)`; cut is a null set | agrees | N02 |
| 5.1 Torsion field | gradient entries | `div u = 0`, `σ₁₂ = 0`, `Lu = μτ(0,0,Δφ)`, `σ₁₃ = μτ(∂₁φ − x₂)`, `σ₂₃ = μτ(∂₂φ + x₁)` | agrees | C01 |
| 5.2 Triangle | three sides; integral by `t = x₁ + 2a` | on `x₁ = √3x₂ − 2a` both sides equal `−2x₂ + √3a`; `∫(x₁³−3x₁x₂²) = −12√3a⁵/5`; polar moment `3√3a⁴`; total `9√3a⁴/5 = √3s⁴/80`, ratio `3/5` | agrees | C02 |
| Conventions: `λ*`, `ν₂`, `κ` | plane stress and plane strain | `λ*/(λ*+2μ) = λ/(2(λ+μ))`; `(λ*+3μ)/(λ*+μ) = (5λ+6μ)/(3λ+2μ) = (3−ν)/(1+ν)`; plane strain `3−4ν` | agrees | none |
| Summary: positivity claim | `μ > 0`, `nλ+2μ > 0`; 3-d material in plane stress | `λ+2μ > 0` for `n ≥ 1`, `λ+μ > 0` for `n ≥ 2`; `λ*+μ = μ(3λ+2μ)/(λ+2μ) > 0` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticSystemsAndElasticity §4.4 | yes, on main | yes: `lameOperator`, identical body in its `Suggested.lean` | Conventions of that README name the operator |
| 1.1 | HalfSpaceElasticityAndHertzContact §1.1 | yes, at its open head | yes: `partialDeriv`, `divergence`, `stress`, identical bodies | declared as a dependency in the description |
| 3.1 | EllipticSystemsAndElasticity §5.3 | yes, on main | yes: `planeLameOperator_kolosov` for `μ > 0`, `λ + μ > 0`, open `Ω`; same displacement expression | also states the stress formulas (C03) |
| 3.2 | EllipticSystemsAndElasticity §5.3 | yes, on main | yes, on `Complex.slitPlane` | none |
| Conventions | EllipticSystemsAndElasticity §5.2 | yes, on main | yes: `λ* = 2λμ/(λ+2μ)`, the two values of `κ` | none |
| Scope | EllipticSystemsAndElasticity §4.2 | yes, on main | yes: traction problem unique up to rigid motions | not used by any target |

- Downstream use: Lamé's shell (Summary, first headline), 5 clauses: field → 1.1 `lameRadial`; Lamé system → EllipticSystemsAndElasticity §4.4; stress and traction → HalfSpaceElasticityAndHertzContact §1.1; `n ≥ 2`, `μ ≠ 0`, `nλ+2μ ≠ 0` → 1.2; constants → 1.2.
- Downstream use: Kirsch's hole (Summary, third headline), 5 clauses: potentials → 3.1; plane system → §5.3 of the supplier; plane stress → `planeStress` (3.1); traction and hoop on `|z| = a` → 3.1; limit at infinity → 3.1 (`cocompact ℂ`).
- Downstream use: edge dislocation (Summary, fourth headline), 4 clauses: potentials → 3.2; slit plane and `log` → Mathlib `Complex.slitPlane`, `Complex.log`; jump → the two Mathlib limits of `Complex.arg`; stresses → 3.2. The README names no consumer roadmap; the statements were taken from its Summary.
- Source locators checked against the text: 0 of 19 (Love unreadable through the sources service).
- Library declarations opened at the pin: 9 Mathlib (`iteratedFDeriv_two_apply`, `ContDiffAt.isSymmSndFDerivAt`, `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`, `Complex.isOpen_slitPlane`, `Complex.differentiableAt_log`, the two `Complex.tendsto_arg_nhdsWithin_…` limits, `integral_comp_polarCoord_symm`, `MeasureTheory.integral_prod`) and `TauCeti.Stokes.stress` (`TauCeti/Analysis/PDE/Stokes/LocalIdentities.lean`); all exist as described. No elasticity, dislocation or torsion-of-prisms declaration in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 6 of 6 (table above). No other roadmap, on main or open, states Lamé's shells, the rotating disc, the general Kirsch field, the dislocations or the torsion of the triangle.
- Automatic checks: all passed at this head; nothing outside the folder changes. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates, 12 `sorry` warnings and nothing else. Elaborated signatures compared with the README, statement by statement: `n − 1` is a real subtraction in 1.2 and 1.3, no binder lost, nothing changed. One-tactic probe (`simp` in place of each `sorry`): none of the 12 closes.
- Pull request text read against the head: counts (12 theorems, 20 definitions, 6 copied) and the listed statements agree; the open supplier is declared.

Overlap check: read HalfSpaceElasticityAndHertzContact, EllipticSystemsAndElasticity, StokesReciprocity, GeneralEllipticBoundaryProblems; shared objects: the Lamé operator, plane operator, Kolosov's theorem and its stress formulas (owner EllipticSystemsAndElasticity §§4.4, 5.3), the stress on `Eⁿ` (owner HalfSpaceElasticityAndHertzContact §1.1), both cited; the uniaxial Kirsch hole is a Check of EllipticSystemsAndElasticity §5.3 and the general field is owned here.

Source independence: 0 passages compared with 0 sources, because Love (1920) could not be read; largest share Love, 19 of 19 locators; contents not compared with Love (table of contents not read). The cited articles come from three separate chapters and Kirsch's hole is not taken from Love.

Research link: none found. The README's only external source is Love (1920) and it names no research article and no consumer roadmap; the fields are the classical solutions of Lamé, Kirsch, Volterra and Saint-Venant. Rests on the README.

## Not verifiable

- Every locator into Love, 3rd ed. (Arts. 98 (iii)–(vi), 100 (54)–(57), 101, 102 (67), (71)–(73), 156A (5), (6), (8), (9), (c), 216 (1)–(5), (7), 222; pp. 139–146, 221–226, 316–317, 324): the sources service refuses the archive.org item (host in no licence class) and finds no other legal copy; no local copy.
- The paragraph of 3.2 comparing the field with Love's displacement (6), its traction (8) and the correction (9): depends on Love's formulas.
- The Check of 2.1 that Love's (71) differs only by terms in `z` averaging to zero: same reason.
- The declarations and files named under "Prior formalization" in three outside repositories: not opened.

## Source issues

- none

## For the human reviewers

- Scope: the only external source is a 1920 textbook (Love); the README names no research article and no downstream roadmap. The twelve theorems verify explicit classical fields.
- Not tested: Love's text and table of contents could not be read (archive.org item `cu31924001072259`, host unclassified by the sources service), so wording, arrangement and all 19 locators are unchecked.
- Licence: the cited scan is a library digitisation of a 1920 book on archive.org; its status as a legal source is yours to classify.
