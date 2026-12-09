# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 605051e)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons that are not about the formulas: the folder has no `Suggested.lean`, so the roadmap has no acceptance test, and the analytic existence input of §1.2 (a Fuchsian system on the three-punctured sphere with prescribed monodromy, with its local normal forms), on which every later layer rests, is neither a stated target nor a named supplier. The mathematics that is stated was recomputed and agrees with Gannon's text: the index constant, the β convention, the right-matrix equation and its recurrence, the change-of-exponent matrix, the pairing and the rank-two example all check. There are five small corrections and three format notes, none blocking, and two facts for the human reviewers.

## R01 (P1) — The folder has no `Suggested.lean`, so no headline theorem is stated and nothing was elaborated

The folder holds `README.md` and `metadata.toml` only. A roadmap is accepted against its Lean file: without it there is no statement an implementer can be tested against, and the targeted build of the roadmap's module has nothing to build.

The headlines are within reach of the pins. The pinned Tau Ceti has the scalar pieces (`TauCeti.IsWeakForm` in `TauCeti/NumberTheory/ModularForms/WeakForm.lean`, `TauCeti.ModularForm.j` and the Laurent q-expansion in `TauCeti/NumberTheory/ModularForms/LevelOne/`), and `TauCetiRoadmap/ModularFormsPartII/Suggested.lean` on main already writes a vector-valued carrier as an ordinary definition with a real body (`IsVectorValuedForm`, for `ρ : SL(2, ℤ) →* GL (Fin n) ℂ` and `F : ℍ → Fin n → ℂ`). The smallest change: add `Suggested.lean` with the few definitions needed (the space `M!_k(ρ)` with `ρ(-I) = (-1)^k`, an exponent, the coefficient `a_F(n)` in a gauge, `P_λ`) and the headlines with `sorry`: finite kernel and cokernel with index `-Tr λ + c(ρ,k)` and existence of a bijective exponent (§2.1), freeness of rank d over `ℂ[J]` (§2.2), and the cokernel duality with the dimension formula (§3.2). A headline that cannot be written at the pins is named in the module docstring with the carrier it lacks, and nothing is stated in its place.

## R02 (P2) — The existence step of §1.2 is used by every later target but is not stated anywhere

§1.2 lists among its needs "the specialized analytic existence proof just specified", but no statement is specified: the paragraph before it describes the source's route and says the cited proofs "have not been independently read for this roadmap". An implementer cannot tell what must be proved, with which hypotheses, and §§2.1–3.3 all depend on it (the surjective initial exponent of §2.1 comes from the matrix Φ).

What the route uses, read in Gannon's proof of Theorem 3.1 (pp. 9–10), is two separate facts: (i) for a representation of the free group on two generators whose values on the loops around 0 and 1 have finite order, there is a system `dΨ/dz = Ψ(A₀/z + A₁/(z-1))` on the sphere with that monodromy and no further singular point; (ii) near each singular point c a fundamental solution is `P_c⁻¹ z̃^(λ_c) F_c(z)` with `λ_c` diagonal and `F_c` holomorphic and holomorphically invertible at c (no nilpotent part, since the three local monodromies are diagonalisable here). Neither is in Mathlib or Tau Ceti at the pins, and the README excludes "a general Riemann–Hilbert, bundle or ordinary-ODE library" without naming who provides the special case.

The smallest change: state (i) and (ii) as targets of Layer 1 with exactly these hypotheses and a locator each into a text that has been read, and put them on the `*Needs:*` line of §1.2. Alternatively cite an owner: ComplexComparisonPartII C5.6 on main constructs the analytic canonical logarithmic extension for every finite-rank complex local system; if that is the intended input, say so and state the remaining step (from a logarithmic connection on a bundle over the sphere to the global matrix Φ) as the target here.

## C01 — Integral weight is narrower than both the source and the carrier

Conventions restrict to `k : ℤ` and `ρ : SL₂(ℤ) → GL(V)` because "integral weight avoids a second multiplier or metaplectic convention". Gannon states Theorems 3.1–3.5 for every admissible `(ρ, w)` with `w ∈ ℂ` (Definition 2.1, p. 5; Theorem 3.2, p. 11), and QSeriesPartitionsAndMockModularForms §8.1 already defines the carrier for `k ∈ (1/2)ℤ` and representations of subgroups of `Mp₂(ℤ)`. The half-integral case is the one Gannon compares with Borcherds's obstruction theorem (p. 23), so the restriction leaves out the best-known instance of §3.2. Would the statements be made for `k ∈ (1/2)ℤ` on the existing carrier, with integral weight as the specialisation? If the restriction stays, say in the scope section which results the source proves in the wider case and that no roadmap owns them.

## C02 — Definition 3.1 and equation (40) are on page 17, not page 16

In the References, "Definition 3.1/equation (40) (p.16)": the definition of `M^λ_w(ρ)` as `ker P_(λ-1)` stands under the running head of page 17 (Gannon2013 lines 744–753). Page 16 ends §3.3. The other page numbers given for this source (pp. 5, 9–15, 21–23) agree with the text.

## C03 — Several suppliers are named by description only, so their contracts cannot be checked

The `*Needs:*` lines say "native scalar invariant J", "native scalar normalized/Serre derivative", "the existing analytic ODE supplier", "full-group cusp/elliptic charts and scalar pole-clearing tools", "FuchsianOrbifolds' quotient charts" (no section) and "ModularForms 10B's meromorphic differentials and residue foundation". A reader cannot tell which declaration or section is meant, nor what is assumed of it. The first two exist at the pins as `TauCeti.ModularForm.j` (`TauCeti/NumberTheory/ModularForms/LevelOne/`) and Mathlib `normalizedDerivOfComplex` (`Mathlib/NumberTheory/ModularForms/Derivative.lean`); ModularForms §10B does contain the residue theorem for a compact Riemann surface. Name each declaration with its file, and each roadmap section by number, with the one property used (for J: the normalisation `q⁻¹ + 744 + …` that §2.5 relies on).

## C04 — The relation to the two existing statements of the same carrier is not given

ModularFormsPartII §7.3 on main defines vector-valued forms for the full group with `ρ(-I) = 1` and semisimple `ρ(T)`; for even k and diagonal T that is the space `M!_k(ρ)` used here. The scope section cites that roadmap only for §§7.7–7.8. The open roadmap VectorValuedModularFunctions states the integral-weight specialisation of the QSeries carrier (§1.1) and the central-sign subspace (§1.2), which the Conventions paragraph on `U_k` repeats with "Supply its exact inclusion, representation and translation coordinates" and no provider. One sentence in the scope section saying how `M!_k(ρ)` relates to ModularFormsPartII §7.3, and a citation of VectorValuedModularFunctions §§1.1–1.2 for the specialisation and for `U_k` (or a target here that states them), would give each object one owner.

## C05 — The description does not say what the pull request does

The description opens "Makes the compatible central-sign subspace and empty-space case explicit and identifies the unitary weight-zero actual-nonpositive key with its exact exponent gauge", which describes one late edit. It does not say that the pull request adds a new roadmap (a README of 557 lines and `metadata.toml`, no Lean file), nor that the README refers to VectorValuedModularFunctions, which is itself an open pull request. A first sentence such as "Adds the roadmap PrincipalPartsOfVectorValuedModularForms (three layers: principal-part maps and existence, index and reconstruction, the dual obstruction); it refers to VectorValuedModularFunctions §§2.2 and 3.2, also open" would be right.

## N01 — Text that dates the README or describes how it was written

"every new implementation target is **UNRUN**", "have not been independently read for this roadmap", "in this source pass", "The full text and relevant equations were read", "Codex assistance supported drafting and source review", "not an assumed matrix emitted by a solver": a reader a year from now needs the statement and its locator only. The two links to other roadmaps point at a fixed commit and at a pull-request number; cite the roadmap by name and section.

## N02 — The summary names topics and has no headline with its hypotheses

A reader of the first paragraph learns "finite kernel and cokernel, their index and the precise dual obstruction" but not one statement. Two or three sentences with hypotheses (for instance the index formula for every exponent, and the cokernel duality) would let it be read cold; a supplier-contracts section would collect what C03 asks for.

## N03 — "a linear equivalence between its finite column and row spaces" in §2.4

Line 231: the row space and column space of a matrix are subspaces of fixed meaning; what is meant is the coordinate spaces indexed by the columns and by the rows.

## Questions for the author

- §2.1's route starts from "a sufficiently high real part of an exponent gives injectivity", and its needs list "full-group holomorphic vanishing for sufficiently strong cusp decay". For ρ that is not unitary, which argument is intended (the Wronskian of the independent components and the valence formula, or another)? Gannon calls it easy and gives no proof (p. 12); the complete proof is referred to a paper listed as in preparation, which I could not read.
- §2.5 uses the classical identities that give `f₀ = 1`, `f₁ = 0`, `g₁ = 1`. Is the pinned `TauCeti.ModularForm.j` normalised with constant term 744? I did not open its definition.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions: `ker P_λ = M^(λ+I)`, `M^η = ker P_(η-I)` | trivial ρ, k=0, λ=0, −1 | P₀(1)=1; in gauge −1 the constant sits at n=1, so P₋₁(1)=0 | agrees with Gannon (40), p.17 |
| Conventions: U = S T⁻¹ and β_j | matrix product; η⁻⁴ at k=0 | S T⁻¹ = [[0,−1],[1,−1]], cube = I, Gannon's U (p.4); υ(S)=−1, υ(T)=e^(−πi/3), υ(U)=e^(4πi/3) so β₂=1 | convention fixed; inverse U would give c=−5/6 |
| §2.1 index constant c | trivial k=2; η⁻⁴ k=0; trivial k=4, 6 | −1 (basis J′Jⁿ, leading −q⁻¹: Λ=−1); −7/6 (η⁻⁴J′ leads q^(−7/6)); 0 (E₄); 0 (E₆) | matches (25) and Gannon p.11 |
| §2.1 orders of the elliptic operators | general k | (e^(πik/2)S)² = e^(πik)(−1)^k = 1; (e^(2πik/3)U)³ = e^(2πik) = 1 | true |
| §2.2 basis and freeness | trivial, k=0, Λ=0 | X(1;n) has principal part q⁻ⁿ, a polynomial in J; Ξ=I | matches Thm 3.3(a), pp.13–14 |
| §2.3 actual columns plus trace | trivial rank two, λ=(1,−1) | first column would need q(1+O(q)) in ℂ[J]: impossible | Check true; matches p.15 |
| §2.4 matrix C_ℓ | Λ=0, ℓ=(1,−1); ℓ=0; Σℓ≠0 | one row (1,1), one column (2,0), entry = q¹-coefficient of the constant e₂ = 0; empty matrix; cols−rows = −Σℓ = index | matches Prop 3.1, p.13 |
| §2.5 equation (32) | order q⁻¹ and q⁰ of both sides | both: Λ_k q⁻¹ + (Λ_kχ + χ + 2k − 240Λ_k) | right-multiplication and sign of [·,·] confirmed |
| §2.5 scalar series | product of expansions | Δ/E₁₀ = q+240q²+…; (J−984)Δ/E₁₀ = 1+0q+…; H₀=Λ; H₁ = χ+[Λ,χ] (−2k+2k cancels) | f₀=1, f₁=0, g₀=0, g₁=1 true |
| §2.5 recurrence | entrywise | nC_n+[Λ,C_n] = Σ_(l<n) C_l H_(n−l); entry factor n+λ_i−λ_j | matches (36) |
| §2.5 resonance control | H=Λ=diag(0,2), C=I+aq²E₁₂ | DC+ΛC = Λ+2aq²E₁₂ = CH | Check true for every a |
| §2.5 conversion to Bantay–Gannon | (2.4), (2.14)–(2.16) | their P takes n<0 in gauge Λ+I; J_2007−240 = J−984; (Λ_2007−1)=Λ; matrix on the right | conversion true |
| §3.1 pairing | constant term of FᵗY | Σ_(n≤0) a(n)ᵗ b(−n); residue of f dτ at the cusp = a₀/(2πi) | matches proof of Thm 3.5, p.22 |
| §3.2 duality and dimension formula | trivial scalar k=0, λ=1, 0; η=0,1,2 | coker P₁ dim 1 = dim ℂJ′; coker P₀ = 0 = dim M⁰₂; 1−0=1, 0−0=0, 0−1=−1 against c+d−Tr η | matches (50)–(51) |
| §3.2 dual matrix | weight, leading term, elliptic orders, trace | 8+6−12=2; q^(−I−Λ); E₆ simple zero at i, E₄² double zero at ξ₆; c(1,2)=−1=−1−c(1,0) | matches Prop 3.4, pp.21–22 |
| §3.3 strict polar part | gauge r−I; trivial k=−10 | n≤0 gives actual exponent ≤ r_i−1 < 0; dual exponents ≥ 1−r_i > 0; q⁻¹ pairs with Δ's coefficient 1 | Checks true |
| Rank-two example | λ=(1,−1), k=0 | kernel = constants in component 2; cokernel dim 1; dual form −DJ = q⁻¹+0+…; pairing with p=(1,0) equals 1 | true |
| Key identification with VectorValuedModularFunctions §2.2 | r_i=0 and r_i>0 | λ_i=r_i+c_i, c_i∈{0,−1}; b_i(m)=a_i(m+c_i); m≤0 ⇔ n+r_i≤0 | agrees with that section at its open head |

- Source locators checked against the text: 14 in Gannon2013 (13 agree, one off by a page, C02) and Bantay–Gannon (2.4), (2.14)–(2.16).
- Library declarations opened at the pin: `TauCeti.IsWeakForm` (`TauCeti/NumberTheory/ModularForms/WeakForm.lean`), `TauCeti.ModularForm.j` (uses in `TauCeti/NumberTheory/ModularForms/LevelOne/FunctionField.lean`), Mathlib `normalizedDerivOfComplex` (`Mathlib/NumberTheory/ModularForms/Derivative.lean`).
- Cross-roadmap citations resolved: QSeriesPartitionsAndMockModularForms §§8.1, 8.4a, 8.6; ModularFormsPartII §§7.7–7.8 (and §7.3, not cited); ModularForms §10B; ComplexKahlerGeometry K2, K5b.1; VectorValuedModularFunctions §§2.2, 3.2 at its open head; FuchsianOrbifolds is cited without a section.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: one failure, the missing `Suggested.lean` (R01). No elaboration and no `#check` comparison was possible, and no scratch Lean statement was written.
- Downstream use: index theorem (§2.1), 5 clauses: `M!_k(ρ)` → QSeries §8.1 specialised (no specialisation target here, C04); exponent and `P_λ` → §1.1; finite kernel/cokernel → §2.1; `c(ρ,k)` → Conventions; surjective initial exponent → §1.2, which rests on an unstated input (R02).
- Downstream use: freeness over `ℂ[J]` (§2.2), 3 clauses: bijective Λ → §2.1; J → pinned `TauCeti.ModularForm.j` (unnamed, C03); basis `X(j;n)` → §2.2.
- Downstream use: obstruction (§3.2), 4 clauses: contragredient and `M^(-λ)_(2-k)(ρ*)` → Conventions, §3.1; pairing → §3.1; scalar weight-two constant term → §3.1 via ModularForms §10B; dual fundamental matrix → §§2.2, 3.2. None of the three is in Lean (R01).

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open; FiniteLinearConstraintCertificates not read) and, on main, ModularFormsPartII §7.3 and QSeriesPartitionsAndMockModularForms §8; the finite key is owned by VectorValuedModularFunctions §2.2 and `P_λ` here; the scalar-operator recurrence by ModularCovariantDifferentialEquations §3.5 and the right-matrix recurrence here; the integral-weight specialisation and the central-sign subspace by VectorValuedModularFunctions §§1.1–1.2, used here without citation (C04).

Source independence: 9 passages compared with 2 sources (the routes of §§1.2, 2.1, 2.2, 3.2, the criterion of §2.3, the matrix of §2.4, the recurrence of §2.5, the pairing of §3.1, the Bantay–Gannon conversion), none shared beyond formulas; largest share Gannon2013, 14 of 15 locators; contents compared with Gannon2013 §§3.1–3.5: independent (Layer 2 merges its §§3.2–3.3, §1.1 precedes its §3.1, its §§3.4, 3.6, 4 are unused; the order 1.2 → 2.1 → 2.2 → 3.2 is forced by the `*Needs:*` lines).

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read, and on the README's references.

## Not verifiable

- Röhrl (1957), Kimura (1971), Levelt (1961): each resolves only to a paywalled publisher page; the Riemann–Hilbert existence statement and the local normal form of §1.2 were not read.
- Bolibruch (1990, and the second Bolibruch reference): no legal copy found.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Gannon's Theorems 3.2 and 3.3 could not be read.
- Bantay–Gannon (2007) was read from an OCR of the arXiv file; equation (2.15) is legible, its left-hand side is not.

## Source issues

- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p. 22: the source says the derivative of J has a simple pole at i; it should be a simple zero there, as the displayed formula with E₆ in the numerator shows; affects nothing.
- **Misprint** in Gannon2013 at the sketch of proof of Theorem 3.3, p. 14: the source gives the leading term of the determinant of the fundamental matrix as q to the matrix exponent; it should be q to the trace of that exponent; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (1310.4458v1) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References. The analytic input of §1.2 was not read by the author or by this review.
- Licence: the README's closing paragraph says drafting and source review used a language model; no reused material or adapted formalisation was found.
