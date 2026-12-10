# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at af45864)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review, all in `Suggested.lean`, are repaired: the file elaborates with `sorry` as its only warning, no definition carries `sorry`, and the headlines cover every integral weight with `ρ(-I)=(-1)^k I`. The mathematics was recomputed (index constant in even and odd weight, the injectivity bound, the fixed-basis normalisation, the recurrence, the pairing, the rank-two example) and agrees with Gannon's text at every locator read. There are two small corrections and two format notes, none blocking; the unread analytic existence sources and the sketch status of Gannon's Theorems 3.2 and 3.3 are left to the human reviewers.

## C01 — §1.2d asks for a proof of the coordinate theorem for `J/1728` that the cited supplier and the pinned library already have

The last paragraph of §1.2d (lines 248–251) says the coarse coordinate, its ramification at 0 and 1 and its simple cusp pole "must also be proved from the compactified quotient and exact J identities", and the `*Needs:*` line of §1.2c names only "exact native J normalization and its elliptic chart/orders". An implementer would re-prove what exists. FuchsianOrbifolds §§6.2–6.4 state it, and the pinned Tau Ceti proves it: `jBiholomorph` with `jBiholomorph_ρ` (value 0) and `jBiholomorph_I` (value 1728) and `localMultiplicity_jSphere_ofCusp` in `TauCeti/Analysis/Complex/Fuchsian/LevelOne/Sphere.lean`; `localMultiplicity_jQuotient_ρ` and `localMultiplicity_jQuotient_I` (both 1) in `TauCeti/Analysis/Complex/Fuchsian/LevelOne/ModularInvariant.lean`.

The smallest change: cite FuchsianOrbifolds §§6.2–6.4 in the `*Needs:*` line of §1.2c and reword the paragraph so that only the adapter remains here, namely that multiplicity one downstairs with stabiliser orders 3 and 2 (FuchsianOrbifolds §§1.2, 6.1) gives `z ~ const·(τ−ξ₆)³` and `z−1 ~ const·(τ−i)²` upstairs.

## C02 — The Lean freeness headline does not name the generators that §2.2 names

§2.2 states that the specific elements `X(j;0)=P_Λ⁻¹(e_j)` for a bijective Λ freely generate over `ℂ[J]` (Gannon Theorem 3.3(a)); `polynomial_fundamental_basis` asserts only that some `d` weak forms do. The Lean statement is true and is the freeness theorem, but a reader matching §2.2 to it finds the link to the principal-part map missing. If the stronger form is wanted, it can be written with the declarations already in the file: for `e`, `W`, `P` with `ExactPrincipalMap e W P` and `Function.Bijective P`, the forms `X j` with `P (X j) = fun i => if i = j then Finsupp.single 0 1 else 0` have the stated closure and unique-expression properties. Otherwise one sentence in §2.2 saying that the Lean headline is the existence form would do.

## N01 — Residue of drafting

Missing spaces remain ("by2πi" in §1.2b, "Lemma3.1, pp8–9", "order3", "order2", "so1.2b" in §1.2c, "weight12 and cusp order1" in §2.1a, "term744" in a Lean docstring); emphatic capitals ("the ONE normalized coordinate", "ALL matrix entries", "INCLUDING", "EVERY", "NO additional +d"); status words ("The current mathematical targets", "distinct from a compile check or proof receipt").

## N02 — Planned names in code font, and the module docstring's form

The namespace `TauCeti.PrincipalPartsOfVectorValuedModularForms` and the nine module names of the implementation table are in code font but exist nowhere, so they read as existing declarations; say they are proposed. The module docstring of `Suggested.lean` does not say that the README is the roadmap nor which headlines (if any) are not statable, and the file has no layer section comments.

## Verified sound

Previous review's findings at this head. R01 (file did not elaborate): repaired, the header is `public import Mathlib` and two `TauCeti.*` modules, `NativeWeak` is local, elaboration gives eight `sorry` warnings and nothing else. R02 (`sorry` in three definitions): repaired, "Closure is a theorem target, not an admitted field of a definition" (`weakSpace_exists`, `principalPart_linearization`, `holomorphicSpace_exists`). R03 (even weight only): repaired, `CentralCompatible k ρ` replaces `ρ (-1) = 1` and `Even k`. C01: repaired, `principalSupport_finite` is proved for every function and its docstring says so. C02: repaired, `hT` and `hcD` are gone. C03: repaired, "ModularCovariantDifferentialEquations §§2.2, 3.1 (actual value span and Wronskian)". C04: repaired, the description says the dictionary is local and names ComplexComparisonPartII §C5.6. N01: partly (N01 above). N02: repaired, §§2.1, 2.2, 3.2 name the five headlines and every declaration has a docstring.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 `P_λ`, kernel `M^(λ+I)` | scalar 1 at k=0, λ=0, −1 | P₀(1)=1; gauge −1 puts the constant at n=1, P₋₁(1)=0 | Checks true; Gannon (23) p.10, (40) p.17 |
| §1.2 existence Φ=q^η A(q) | trivial ρ, k=0 | Φ=I, η=0 | Theorem 3.1, p.9 |
| §1.2a right system, left monodromy | Y → CY; residue at ∞ | CY solves Y′=YΩ; −A₀−A₁; (ST⁻¹)³=I computed, S²=−I | consistent with (21); M₀³=I, M₁²=I after the twist |
| §1.2b Levelt frame | loop Log u → Log u+2πi | Y → P⁻¹exp(2πiL)P·Y; Ω=H⁻¹LH/u+holomorphic | matches (22), p.10 |
| §1.2c pullback, pole clearing | central sign; cusp powers | υ(−I)=(−1)^k so ρ′(−I)=1; q^(k/12), q^(−m−n) | true; source's 2/3 reversal as README says |
| §1.2d normalisation | F=Θa(J) | q^(−η)F = p − q^(−m)B(h−a(J)), second term O(q) | P_ηF=p |
| §2.1 index, `c(ρ,k)` | trivial k=0, 2; η⁻⁴ k=0; η² multiplier k=1 | 0; −1 (range of P₀ misses constants); −7/6 (S=−1, U=e^(4πi/3)); 1/12 (S=−i, e^(πi/2)S=1, Λ=1/12 bijective) | matches (24)–(25), (30), p.11–12; odd weight consistent |
| §2.1 route, removing a kernel vector | F in kernel with a(1)_i≠0, λ′=λ+e_i | surjectivity kept by correcting with multiples of F; kernel dimension −1 | true |
| §2.1a bound B | d=1: k=12, λ=1 and 0; general | kernel 0 and ∋Δ; 12sC > s(k+d−1) ≥ s(k+s−1) = K/12; K<0 gives toNat 0 < 12sC | true, sharp at k=12 |
| §2.2 basis, freeness | trivial k=0, Λ=0; η², k=1 | Ξ=I; M!=η²ℂ[J], Ξ=η² | Theorem 3.3(a), pp.13–14 |
| §2.3 criterion | trivial rank two, λ=(1,−1) | index 0, kernel and cokernel both 1 | Check true; p.15 |
| §2.4 matrix C_ℓ | ℓ=(1,−1); ℓ=0; Σℓ≠0 | row (1,1), column (2,0), entry 0; empty; rows−columns=Σℓ | Proposition 3.1, p.13 |
| §2.5 equation, recurrence | scalar series; n=1; control H=Λ=diag(0,2) | Δ/E₁₀=q+240q²; f=1+0q; H₀=Λ; H₁=χ+[Λ,χ]; both sides Λ+2aq²E₁₂ | matches (32), (36), pp.14–15 |
| §2.5 Bantay–Gannon conversion | (2.15) | (J₂₀₀₇−240)(Λ₂₀₀₇−1)=(J−984)Λ; their J−984, J+744 are J−1728, J | true |
| §3.1 pairing | constant term of FᵗY | Σ_(n≤0) a(n)b(−n); Y has no negative coefficients | Theorem 3.5 proof, p.22 |
| §3.2 duality, dimension formula | trivial rank two λ=(1,−1); c(1,2) | dual space ℂ·DJ in component 1, dimension 1 = cokernel; pairing of (1,0) with −DJ is 1; c(1,2)=−1=−1−c(1,0) | matches (50)–(51), pp.22–23 |
| §3.2 dual matrix | weight; zero orders | 8+6−12=2; E₆ simple zero at i, E₄² double at ξ₆; exponent −I−Λ | matches (47), p.21 |
| §3.3 strict polar parts | trivial k=−10, r=0 | obstruction space M¹₁₂∋Δ, pairing of q⁻¹ with Δ is 1 | Check true |
| Conventions, key of VectorValuedModularFunctions §2.2 | r_i=0, r_i>0 | λ_i=r_i, r_i−1; b_i(m)=a_i(m+λ_i−r_i)=a_i(m+c_i) | agrees with that section |
| Lean `alphaOne`, `beta`, `ellipticIndexConstant` | d=1: k=0, 2, 1 (η²) | α₁=0, β=0, c=0; α₁=1, β₂=1, c=−1; α₁=0, β=0, c=1/12 | equals README's constant |
| Lean `NativeWeak`, `gaugeCoeff` | γ=−I; γ=T; strip 0≤Re τ≤1 | F=(−1)^k ρ(−I)F; gauge function 1-periodic; growth gives a pole of finite order, so `laurentQExpansion_add` applies | linearisation true on the carrier |
| Lean duality headlines | `hcontra`, `hvalue` at T; central sign | ρD(T)=diag(e^(−2πiλ)); ρD(−I)=(−1)^(2−k) | consistent, no hidden hypothesis |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | VectorValuedModularFunctions §§1.1–1.2 | yes, open head | yes | integral specialisation; value span stable with central sign |
| Conventions | VectorValuedModularFunctions §2.2 | yes, open head | yes | same reindexing formula |
| Conventions, §1.1, §1.2c, §3.3 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | weakly holomorphic subspace, cusp expansion with general monodromy |
| Layer 1, logarithmic supplier | ComplexComparisonPartII §C5.6 | yes, main | yes | `CanonicalLogExtension`, monodromy `exp(−2πia)` |
| §2.1, §2.1a | ModularCovariantDifferentialEquations §§2.2, 3.1 | yes, open head | yes | value span; Wronskian weight `s(k+s−1)`, character `det(ρ|U)`, nonzero |
| §2.1a | VectorValuedModularFunctions §1.2 | yes, open head | yes | |
| §2.1a | ModularFormsPartII §7.3 | yes, main | yes | central-trivial specialisation only, as stated |
| §3.1 | ModularForms §10B | yes, main | yes | meromorphic differentials, residue theorem |
| §3.1, supplier contracts | FuchsianOrbifolds §§1.1–1.5, 3.3–3.5, 4.1–4.3, 6.1–6.4 | yes, main | yes | §§6.2–6.4 also give the coordinate theorem (C01) |
| Scope | QSeriesPartitionsAndMockModularForms §8.6; ModularFormsPartII §§7.7–7.8; VectorValuedModularFunctions §3.2; ComplexKahlerGeometry K2, K5b.1 | yes | boundary only | not consumed |

- Source locators checked against the text: 19 in Gannon2013 (Definition 2.1; (3), (12); Lemma 3.1; Theorem 3.1, (21), (22); (23); Theorem 3.2, (24), (25), (30) and the sketch; Proposition 3.1; Theorem 3.3, (32); (36); Definition 3.1, (40); Proposition 3.4, (47); Theorem 3.5, (50), (51)), all agree; Bantay–Gannon (2.4), (2.14)–(2.16) by OCR.
- Library declarations opened at the pin: `TauCeti.UpperHalfPlane.laurentQExpansion`, `laurentQExpansion_add`, `laurentQExpansion_coeff_eq_zero_of_lt_neg`, `exists_neg_le_meromorphicOrderAt_cuspFunction` (`TauCeti/NumberTheory/ModularForms/QExpansion/Laurent.lean`); `TauCeti.ModularForm.j`, `meromorphicOrderAt_cuspFunction_j`, `laurentQExpansion_j_coeff_neg_one`, `laurentQExpansion_j_coeff_zero`, `hasSum_j_sub_inv_qParam` (`TauCeti/Analysis/Complex/ModularForms/LevelOne/JInputs.lean`); `ModularForm.sturm_bound_finiteIndex_SL2Z` (`TauCeti/NumberTheory/ModularForms/SturmBound.lean`); the six declarations of C01; Mathlib `ModularGroup.S`, `ModularGroup.T`, `Derivative.normalizedDerivOfComplex`, `Derivative.serreDerivative_slash_equivariant`, `serreDerivativeMF`.
- Dependency check: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two mentions of this roadmap in its suppliers (VectorValuedModularFunctions §2.2, ModularCovariantDifferentialEquations §3.5) are comparisons, not needs. The pull request changes nothing outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: eight `sorry` warnings, no error. All 26 elaborated signatures compared with the README; no section variables are used, so no binder is lost.
- One-tactic probe on a scratch copy: none of the eight admitted theorems closes with `simp`, `rfl`, `trivial`, `constructor <;> simp` or `simp_all`. `principalPart_linearization` is the first conjunct of `principalPart_finite_index`; it is kept as the statement the definition of the map rests on.
- Downstream use: index theorem (§2.1, `principalPart_finite_index`), 5 clauses: carrier → `NativeWeak` with `ExactWeakCarrier` (QSeries §8.1, VectorValuedModularFunctions §1.1 in prose); central sign → `CentralCompatible`; exponent and `P_λ` → `Exponent`, `ExactPrincipalMap` (§1.1); finiteness → §§1.2d, 2.1a; constant → `ellipticIndexConstant` (Conventions).
- Downstream use: freeness over `ℂ[J]` (§2.2, `polynomial_fundamental_basis`), 3 clauses: diagonal T → `Exponent`; J → pinned `TauCeti.ModularForm.j`; generators and unique expression → §2.2 (existence form, C02).
- Downstream use: obstruction (§3.2, both duality headlines), 4 clauses: contragredient and dual exponent → `hcontra`, `hvalue`; `M^(-λ)_(2-k)(ρ*)` → `HolomorphicWeak`, `ExactHolomorphicCarrier`; pairing → `obstructionPairing` (§3.1); scalar weight-two constant term → §3.1 via ModularForms §10B and FuchsianOrbifolds §§4, 6.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open) and ModularFormsPartII (main); the finite key and unitary weight-zero uniqueness are owned by VectorValuedModularFunctions §§2.2, 3.2, the Wronskian and the scalar indicial recurrence by ModularCovariantDifferentialEquations §§3.1, 3.5, the carrier by QSeriesPartitionsAndMockModularForms §8.1, the coordinate `j : X(1) ≃ P¹` by FuchsianOrbifolds §§6.2–6.4; `P_λ`, the index, the free basis, the right-matrix recurrence and the obstruction are owned here only.

Source independence: 10 passages compared with 2 sources (routes of §§1.2c, 1.2d, 2.1, 2.2, 3.2; criterion of §2.3; matrix of §2.4; recurrence of §2.5; pairing of §3.1; the Bantay–Gannon conversion), none shared beyond formulas; largest share Gannon2013, about 16 of 18 locators; contents compared with Gannon2013 §§3.1–3.5: independent (§1.1 precedes its §3.1, Layer 2 merges its §§3.2–3.3 and adds §2.1a, its §§3.4, 3.6, 3.7 and 4 are unused; the order 1.2 → 2.1 → 2.2 → 3.2 is forced by the `*Needs:*` lines).

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p.23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 and by the consistency computations in the table only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- Bantay–Gannon (2007): read from OCR; (2.15) is legible on its right-hand side only.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p.10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p.10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p.22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Merge order: the README consumes VectorValuedModularFunctions §§1.1–1.2, which is still an open pull request (#4974); the generated depends-on block of the description lists only #5007.
- Licence: the README's closing line credits language-model assistance in drafting; no reused material or adapted formalisation was found.
