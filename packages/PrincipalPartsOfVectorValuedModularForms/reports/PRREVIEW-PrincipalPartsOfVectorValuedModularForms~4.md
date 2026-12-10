# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at d966170)

**Verdict:** needs changes

**Summary.** Changes are needed, and all three findings are in `Suggested.lean`; the README's mathematics was recomputed (index constant, the new injectivity bound of §2.1a, the fixed-basis normalisation of §1.2d, the recurrence, the pairing, the rank-two example) and agrees with Gannon's text at every locator read. The Lean file does not elaborate (it imports another roadmap's module, whose predicate is not visible, and applies subtype elements as functions), three definitions carry `sorry` in their fields, and the headlines are stated for even weight only although the README states them for every integral weight and that statement can be written at the pins. There are four small corrections and two format notes, none blocking; the analytic existence sources (Röhrl, Bolibruch, Kimura, Levelt) could not be read and are left to the human reviewers.

## R01 (P1) — `Suggested.lean` does not elaborate, so no headline is tested

The roadmap's acceptance test has to elaborate with `sorry` as its only warning; at this head it stops with four errors, so nothing below line 37 is checked against the pins.

Elaborating the file gives: at line 37, unknown identifier `TauCetiRoadmap.ModularFormsPartII.IsVectorValuedForm`; at lines 131 and 133, "Function expected" for `X j τ` and `F τ`. The first comes from line 1, `import TauCetiRoadmap.ModularFormsPartII.Suggested`: a roadmap's Lean file may import only Mathlib and `TauCeti.*` modules, and that file is in any case a `module` whose definitions are not exported, so the predicate cannot be reached this way. The second is a missing coercion: `X j` and `F` are elements of the subtype `Weak`, not functions.

The smallest change: delete line 1; define the carrier predicate locally with a real body (holomorphy of each component, the transformation law, the vertical-strip bound: the eight lines of the predicate of ModularFormsPartII §7.3, which the README already names as the dictionary); add `import Mathlib.LinearAlgebra.Semisimple` and the modules for `MDifferentiable` on `ℍ`, which were arriving through the deleted import; write `(X j : Values d) τ` and `(F : Values d) τ` in `polynomial_fundamental_basis`. With exactly these edits a scratch copy elaborated with `sorry` warnings only.

## R02 (P2) — Three definitions have `sorry` in their bodies

`weakSpace` (line 40), `principalPartMap` (line 82) and `holomorphicSpace` (line 138) are `def`s whose closure or linearity fields are `by sorry`. Every headline is stated through them, so each headline is a statement about objects that depend on an admitted proof rather than about definitions with real bodies.

For `weakSpace` the three fields are elementary (zero, sums and scalar multiples of holomorphic covariant functions with an exponential bound) and can simply be proved. For the other two the fields are genuine theorems (additivity of the Laurent expansion under meromorphy at the cusp), so they belong in theorem statements: for instance define `principalPart` as a plain function, and let the index headline assert `∃ P : Weak →ₗ[ℂ] PrincipalParts d, (∀ F, P F = principalPart e F) ∧ …`; and take `holomorphicSpace` as the `Submodule.span` of the set now used as its carrier, or state the duality with that set directly. C01 below shows that `principalPart` itself then needs no admitted input.

## R03 (P2) — The Lean headlines assume even weight and `ρ(-I) = 1`; the README states them for every integral weight with `ρ(-I) = (-1)^k`

The Summary and Conventions take `k : ℤ` and `ρ(-I)=(-1)^k I`; all five Lean theorems carry `(hc : ρ (-1) = 1)` and `(hk : Even k)`. An implementer who proves the file has proved nothing for odd weight, which is half of the README's scope (for odd k the Lean carrier is the zero space, as the file's closing comment says).

The module docstring says the general headline "requires the full carrier exported by QSeries layer 8.1". It does not: the carrier is a predicate on `F : ℍ → Fin d → ℂ` for `ρ : SL(2, ℤ) →* GL (Fin d) ℂ`, and the local definition R01 asks for has no central-sign clause at all. In the scratch copy the predicate

    def NativeWeak {d : ℕ} (k : ℤ) (ρ : Rep d) (F : Values d) : Prop :=
      (∀ j, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) fun τ => F τ j) ∧
      (∀ (γ : SL(2, ℤ)) (τ : ℍ), F (γ • τ) =
        ((((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : ℂ) * τ +
          ((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℂ)) ^ k) •
          ((ρ γ : Matrix (Fin d) (Fin d) ℂ) *ᵥ F τ)) ∧
      ∀ j, ∀ a b C : ℝ, 0 < C → ∃ A B : ℝ, ∀ τ : ℍ,
        a ≤ τ.re → τ.re ≤ b → C ≤ τ.im → ‖F τ j‖ ≤ A * Real.exp (B * τ.im)

elaborates, and all headlines elaborate over it. The smallest change: use this carrier, replace `hc` by the README's hypothesis that `ρ(-I)` is the scalar matrix `(-1)^k`, and drop `Even k`; in the two duality theorems `hcD` goes, since the contragredient has the same central sign and `2 - k` the same parity. Then the docstring's "not statable" paragraph and the closing comment go.

## C01 — `principalSupport_finite` holds for every function, so it is not the analytic obligation its docstring describes

The docstring (line 70) calls the statement "a genuine local analytic obligation" needing holomorphy, growth and T-covariance. A Laurent series over ℂ has support bounded below, so the set of `m : ℕ` with nonzero coefficient at `-m` is finite for any `f : ℍ → ℂ` whatever: in a scratch file the statement for arbitrary `f` closed with `Set.finite_Iic` and `HahnSeries.order_le_of_coeff_ne_zero`. The analytic content (that this formal series is the expansion of the actual function) is in the other targets. Prove the statement in place for all `Values d` and correct the docstring; `principalPart` then depends on no `sorry`.

## C02 — Two hypotheses of the Lean headlines follow from the others

`hT` (semisimplicity of `ρ(T)`) follows from any `Exponent ρ`, whose field says `ρ(T)` is a diagonal matrix; `hcD : ρD (-1) = 1` follows from `hcontra` and `hc`, since `ρD(-1) = (ρ(-1)⁻¹)ᵗ = 1`. A reader takes them for independent assumptions. Once the carrier is local (R01) neither is needed as a binder.

## C03 — The Wronskian supplier of §2.1a is cited without its section

§2.1a says "ModularCovariantDifferentialEquations' Serre-Wronskian targets" and the `*Needs:*` line of §2.1 names no section either. The statement used (weight `s(k+s−1)`, character `det(ρ|U)`, nonvanishing for independent coordinates) is §3.1 of that roadmap at its open head, with the value span of its §2.2; cite those two sections.

## C04 — The description says the Lean file reuses the ModularFormsPartII predicate and omits one supplier

"Suggested.lean reuses the existing ModularFormsPartII actual-function predicate and supplies native … acceptance signatures": at this head that reuse is the import that fails (R01). The list of suppliers omits ComplexComparisonPartII §C5.6, which the README consumes for the logarithmic extension in Layer 1. After the repair, text such as "Suggested.lean defines the carrier predicate locally (the conditions of ModularFormsPartII §7.3 without the central-sign clause)" and one clause naming ComplexComparisonPartII §C5.6 would be right.

## N01 — Residue of drafting in the README

Emphatic capitals and status words ("required implementation work HERE", "The current native Suggested acceptance subset", "not a declaration/Lean-proof receipt", "Codex assistance supported drafting and source review"); five stray `>` lines between the paragraphs of the supplier contracts; missing spaces ("0 and1", "Theorem3.1", "p9 Eq21", "*Needs:*1.2a–1.2b", "k0", "η0").

## N02 — The README never names the Lean declarations, and eight of them have no docstring

No README section mentions `principalPart_finite_index`, `exists_bijective_exponent`, `polynomial_fundamental_basis` or the two duality theorems, so a prose statement cannot be matched to its formal one; `Rep`, `Values`, `NativeWeak`, `gaugeFunction`, `gaugeCoeff`, `principalPart`, `alphaOne` and `beta` carry no docstring.

## Verified sound

Previous review's findings at this head: R01 (no Lean file) partly repaired, the file exists and does not elaborate (R01 above); R02 (existence step unstated) repaired by §§1.2a–1.2d and the paragraph on the logarithmic supplier; C01 answered in the scope section ("Gannon's wider complex-weight and half-integral multiplier results are outside this integral-weight implementation scope"); C02 repaired ("Definition 3.1/equation (40) (p.17)"); C03 repaired by the supplier contracts; C04 repaired ("Carrier and central restriction"); C05 repaired (the description opens "Adds PrincipalPartsOfVectorValuedModularForms"); N02, N03 repaired; N01 partly (N01 above). Both questions are answered: §2.1a, and `laurentQExpansion_j_coeff_zero` gives 744.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 `P_λ`, kernel `M^(λ+I)` | trivial scalar k=0, λ=0, −1 | P₀(1)=1; gauge −1 puts the constant at n=1, P₋₁(1)=0, index 1 | Checks true; Gannon (23), (40) |
| §1.2 existence of Φ=q^η A(q) | trivial ρ, k=0 | Φ=I, η=0 | matches Theorem 3.1, p.9 |
| §1.2a three-puncture system | orders at z=0,1 with z=J/1728 | J(ξ₆)=0, J(i)=1728: M₀³=I, M₁²=I; residue at ∞ is −A₀−A₁; M·Y solves Y′=YΩ | consistent; left monodromy correct |
| §1.2b diagonal Levelt frame | semisimple E preserving the valuation flag | E diagonalisable in an adapted basis, so L=E+A diagonal, H invertible | consistent with (22), p.10 |
| §1.2c pullback and pole clearing | weight and central sign; cusp powers | Δ^(k/12) has υ(−I)=(−1)^k so ρ′(−I)=1; factors give q^(k/12), q^(−m−n) | true; source's 2/3 assignment is reversed, as the README says |
| §1.2d fixed-basis normalisation | identity q^(−η)F for F=Θa(J) | q^(−m)B·h=p; q^(−m)B(h−a(J))=O(q); so P_ηF=p | surjectivity proved as written |
| §2.1 index, constant c | trivial k=0,2,4,−2; η⁻⁴ k=0 | 0; −1 (basis J′Jⁿ, Λ=−1); 0; −1; −7/6 | matches (24)–(25), p.11 |
| §2.1 Lean `alphaOne`, `beta`, `ellipticIndexConstant` | d=1 trivial, k=0, 2 | k=0: α₁=0, β=0, c=0; k=2: ker(−1+1) gives α₁=1, e^(4πi/3) gives β₂=1, c=−1 | Lean constant equals README's |
| §2.1a injectivity bound B | d=1: k=0 λ=0; k=12 λ=1 and λ=0; υ⁻² λ=5/6; general | kernels 0, 0, ∋Δ (λ<B), 0; 12sC > s(k+d−1) ≥ s(k+s−1) = K/12 | true; bound sharp at k=12 |
| §2.2 basis and freeness | trivial, k=0, Λ=0 | X(1;n) is the polynomial in J with principal part q⁻ⁿ; Ξ=I | matches Theorem 3.3(a), pp.13–14 |
| §2.3 actual columns plus trace | trivial rank two, λ=(1,−1) | column 1 would be q(1+O(q)) in ℂ[J]: impossible | Check true; p.15 |
| §2.4 matrix C_ℓ | Λ=0, ℓ=(1,−1); ℓ=0; Σℓ≠0 | row (1,1), column (2,0), entry 0; empty matrix; rows−columns = Σℓ | matches Proposition 3.1, p.13 |
| §2.5 equation and recurrence | scalar series; n=1; resonance control | Δ/E₁₀=q+240q²; f=1+0q; H₀=Λ; H₁=χ+[Λ,χ]; (1+λ_i−λ_j)χ_ij both sides; DC+ΛC=Λ+2aq²E₁₂=CH | matches (32), (36) |
| §2.5 Bantay–Gannon conversion | (2.15) | their J−240 and Λ−1 equal J−984 and Λ here | true |
| §3.1 pairing, weight-two constant term | trivial scalar k=0, λ=1 | Σ c_(1−m)(J′)_(m−1) = constant term of F·J′ = 0; residue a₀/(2πi) | true |
| §3.2 duality, dimension formula | trivial scalar: λ=0, 1; c(1,2), c(1,−2) | coker 0 = dim M⁰₂; coker 1 = dim ℂJ′; −1 = −1−c(1,0); −1 = −1−c(1,4) | matches (50)–(51), pp.22–23 |
| §3.2 dual matrix | weight; elliptic orders | 8+6−12=2; E₆ simple zero at i, E₄² double zero at ξ₆; exponent −I−Λ | matches (47); source's "pole" is a zero |
| §3.3 strict polar parts | gauge r−I; trivial k=−10 | kernel M^r; dual exponents ≥ 1−r_i > 0; q⁻¹ pairs with Δ's coefficient 1 | Checks true |
| Rank-two example | λ=(1,−1), k=0 | kernel: constants in component 2; cokernel dim 1; −DJ=q⁻¹+…; pairing with p=(1,0) is 1 | true |
| Lean `principalSupport_finite` | arbitrary `f : ℍ → ℂ` | proved in scratch from boundedness below of the support | holds with no hypothesis (C01) |
| Lean headlines over a local carrier | scratch copy, `#check` of 9 declarations | all elaborate; binders `hc`, `hT`, `Even k`, `0 < d` present in each | generality narrower than README (R03) |

- Source locators checked against the text: 21 in Gannon2013 (Definition 2.1 p.5; Lemma 3.1 pp.8–9; Theorem 3.1 and (21), (22) pp.9–10; Theorem 3.2, (24)–(25) p.11; sketch p.12; Proposition 3.1 p.13; Theorem 3.3, (32) pp.13–14; (36) and the criterion p.15; Definition 3.1, (40) p.17; Proposition 3.4, (47) pp.21–22; Theorem 3.5, (50)–(51) pp.22–23), all agree; Bantay–Gannon (2.4), (2.14)–(2.16) by OCR.
- Library declarations opened at the pin: `TauCeti.ModularForm.j`, `meromorphicOrderAt_cuspFunction_j` (= −1), `laurentQExpansion_j_coeff_neg_one` (= 1), `laurentQExpansion_j_coeff_zero` (= 744), `hasSum_j_sub_inv_qParam` (`TauCeti/Analysis/Complex/ModularForms/LevelOne/JInputs.lean`); `TauCeti.UpperHalfPlane.laurentQExpansion` (`TauCeti/NumberTheory/ModularForms/QExpansion/Laurent.lean`); `ModularForm.sturm_bound_finiteIndex_SL2Z` (`TauCeti/NumberTheory/ModularForms/SturmBound.lean`, hypothesis as §2.1a quotes it); Mathlib `Derivative.normalizedDerivOfComplex`, `Derivative.serreDerivative`, `Derivative.serreDerivative_slash_equivariant`, `serreDerivativeMF`.
- Cross-roadmap citations resolved: QSeriesPartitionsAndMockModularForms §§8.1, 8.4a, 8.6; ModularFormsPartII §§7.3, 7.7, 7.8; ModularForms §10B; FuchsianOrbifolds §§1.1–1.5, 3.3–3.5, 4.1–4.3, 6.1–6.4; ComplexComparisonPartII §C5.6 (`CanonicalLogExtension`, monodromy `exp(−2πi Res)`); ComplexKahlerGeometry K2, K5; VectorValuedModularFunctions §§1.1, 1.2, 2.2, 3.2 and ModularCovariantDifferentialEquations §3.1 at their open heads.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: the build failure (R01), `sorry` inside three definitions (R02) and the roadmap import (part of R01) are real. Elaboration of the file at this head: 4 errors. One-tactic probe: not possible on the file as it stands; by reading, no theorem restates a definition; `principalSupport_finite` is C01.
- Downstream use: index theorem (§2.1), 5 clauses: carrier `M!_k(ρ)` → QSeries §8.1 with VectorValuedModularFunctions §1.1 (in Lean: local predicate, R01/R03); exponent and `P_λ` → §1.1; finiteness → §§1.2d, 2.1a; `c(ρ,k)` → Conventions; bijective Λ → §2.1.
- Downstream use: freeness over `ℂ[J]` (§2.2), 3 clauses: bijective Λ → §2.1; J → pinned `TauCeti.ModularForm.j`; generators `X(j;0)` → §2.2.
- Downstream use: obstruction (§3.2), 4 clauses: contragredient and `M^(-λ)_(2-k)(ρ*)` → Conventions, §3.1; pairing → §3.1; weight-two constant term → §3.1 via ModularForms §10B and FuchsianOrbifolds §§4, 6; dual fundamental matrix → §§2.2, 3.2.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open) and ModularFormsPartII (main; its open revision not read); the finite key and unitary weight-zero uniqueness are owned by VectorValuedModularFunctions §§2.2, 3.2, the Wronskian and the scalar indicial recurrence by ModularCovariantDifferentialEquations §§3.1, 3.5, the carrier by QSeriesPartitionsAndMockModularForms §8.1; `P_λ`, the index, the free basis, the right-matrix recurrence and the obstruction are owned here only.

Source independence: 11 passages compared with 2 sources (routes of §§1.2a–c, 2.1, 2.2, 3.2; criterion of §2.3; matrix of §2.4; recurrence of §2.5; pairing of §3.1; the Bantay–Gannon conversion), none shared beyond formulas; largest share Gannon2013, about 14 of 16 locators; contents compared with Gannon2013 §§3.1–3.5: independent (Layer 2 merges its §§3.2–3.3 and adds §2.1a, §1.1 precedes its §3.1, its §§3.4, 3.6, 3.7, 4 are unused; the order 1.2 → 2.1 → 2.2 → 3.2 is forced by the `*Needs:*` lines).

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p.23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 and by the consistency computations in the table only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- Bantay–Gannon (2007): read from OCR; (2.15) is legible on its right-hand side only.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p.10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p.10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the sketch of proof of Theorem 3.3, p.14: the source gives the determinant's leading term as q to the matrix exponent; it should be q to the trace of that exponent; affects nothing.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p.22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Licence: the README's closing paragraph says drafting and source review were assisted by a language model; no reused material or adapted formalisation was found.
