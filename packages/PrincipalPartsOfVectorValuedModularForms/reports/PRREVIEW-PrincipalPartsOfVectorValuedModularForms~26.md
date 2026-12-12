# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 56e177c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous finding is repaired: §4.6a now takes its invariant-constant theorem from VectorValuedModularFunctions §§1.3, 3.1–3.2 and owns only the strict actual-exponent/gauge dictionary and the Rademacher comparison. The new scalar route in §3.1 (a weight-two weak form is `−D(Q(j))`, so its constant term vanishes) is correct and every library input it names exists at the pins. There are two small corrections (the description still calls a merged supplier open; "at i and at ρ" should say orbits) and two format notes, none blocking. The points for the human reviewers are those of the previous review, less the merge-order one.

## C01 — The description still calls ModularCovariantDifferentialEquations §3.6 an open supplier that must merge first

The description says "Section 1.2e uses the compatible-weight weak frame from ModularCovariantDifferentialEquations §3.6, open supplier #5350 … The supplier revision merges first." That revision has merged: ModularCovariantDifferentialEquations on main now has "3.6 Weakly holomorphic frames at every compatible weight", so a reader is told to wait for something that is already there. Text that would be right: "Section 1.2e uses the compatible-weight weak frame of ModularCovariantDifferentialEquations §3.6 (on main) for initial principal-part surjectivity." VectorValuedModularFunctions §§1.3, 3.1–3.2, consumed by §4.6a, are likewise on main as cited.

## C02 — In the j-derivative route of §3.1, the zeros are at the orbits of i and ρ, not at two points

"ω has exactly these zero orders and no other upper-half-plane zeros" (line 976), read literally, is not what is meant: `ω=E₄²E₆/Δ` vanishes at `i+1`, and so does every weight-two f. The extension h of `f/ω` has to be built at every point of the two elliptic orbits. Say "at every point of the orbit of i" and "of ρ", and "no zeros outside these two orbits"; covariance of f and ω carries the local orders along each orbit (the factor `(cτ+d)²` does not vanish).

## N01 — The Needs line of the j-derivative route names its library inputs in words

All of them exist at the pins and could be named: `TauCeti.ModularForm.analyticOrderAt_E₄_comp_ofComplex_ρ` and `analyticOrderAt_E₆_comp_ofComplex_I` (JInputs.lean), `TauCeti.ModularForm.valence_formula` (NumberTheory/ModularForms/LevelOne/ValenceFormula.lean), Mathlib's `Derivative.normalizedDerivOfComplex_E₄` (RamanujanFormula.lean) and `normalizedDerivOfComplex_discriminant` (Discriminant.lean), which give `Dj=−ω` in two lines. The quotient extension and the Laurent derivative rule are then visibly the two things this route asks an implementer for.

## N02 — Missing spaces

"Definition3 and Theorem1" (§4.6a and the References), "Section4.6a" (Scope).

## Previous findings

- R01 — repaired: "Consume VectorValuedModularFunctions §1.3 … and specialize its §§3.1–3.2 to the full modular group … The invariant-constant theorem retains its existing owner"; Scope now reads "Section4.6a consumes its §§1.3,3.1–3.2".
- C01 — repaired: the alternative route names FuchsianOrbifolds §§1.5, 3.5, 4.1–4.3, 5.4, 6.1, `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex` and `MDifferentiable.exists_eq_const_of_compactSpace`; the hedge about congruence subgroups is gone.
- C02 — repaired: Whalen, arXiv:1406.0571v2, Definition 3 and Theorem 1, is the first entry of the References.
- N01 — repaired: the state-of-work sentence is gone, "physical frequency" is identified with the actual exponent `n+λ_j`, and the module table has a row for §4.6a.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.1 route: weight-two f vanishes to order ≥1 at i, ≥2 at ρ | S at i: factor `i²=−1`; ST at ρ: factor `(ρ+1)²=e^(2πi/3)`; valence `1/6=−1+1/2+2/3` | `f(i)=−f(i)`; order at ρ ≡ 2 mod 3; `ω` itself realises (1,2) with a simple pole at ∞ | true |
| §3.1 route: ω has orders 1 at i, 2 at ρ | E₆ order 1 at i, E₄ order 1 at ρ (JInputs), Δ≠0; weights 4, 6: valence `1/3`, `1/2` | `E₄²E₆`: order 2 at ρ, 1 at i, none off the orbits | true up to orbits (C02) |
| §3.1 route: `Dj=−ω` | `DE₄=(E₂E₄−E₆)/3`, `DΔ=E₂Δ`; leading q-terms | `D(E₄³/Δ)=(E₂E₄³−E₄²E₆−E₂E₄³)/Δ=−E₄²E₆/Δ`; `Dj=−q⁻¹+…`, `ω=q⁻¹+…` | true, sign right |
| §3.1 route: `f=−D(Q(j))`, constant term 0 | `h=f/ω=P(j)`, `Q′=P`; `f=ω` (P=1, Q=X); `f=0` | `−D(j)=ω`; `a_(Dg)(0)=0·a_g(0)=0`; `ω=(1−24q+…)·q⁻¹(1+24q+…)=q⁻¹+0+…` | true |
| §3.1 route: `exists_aeval_j_eq` over ℂ | hypotheses: MDiff, SL₂(ℤ)-invariance, cusp function meromorphic at 0, coefficients `n≤0` in range of `algebraMap R ℂ` | at R=ℂ the range is all of ℂ; the other three remain to prove, as the README says | matches the declaration |
| §3.1 route: no circularity | inputs: JInputs, WeaklyHolomorphic, valence formula, Mathlib derivative identities | none mentions vector-valued forms or this roadmap's pairing | independent of §3.2 |
| §4.6a via VectorValuedModularFunctions §§3.1–3.2 | Γ=SL₂(ℤ), finite image; trivial ρ with `F=j+c`, `G=j`; ρ without trivial summand | finite image ⟹ T-eigenvalues roots of unity ⟹ `λ_j` real, invariant H by §1.3; `F−G=c∈V^ρ`; `V^ρ=0` ⟹ `F=G` | specialization valid |
| §4.6a: strict polar part versus gauge band `n≤0` | trivial scalar, λ=−1 and λ=0, F=1 | actual exponent 0 in both: strict polar part empty; `P_(−1)(1)=0`, `P_0(1)=1` | distinction stated correctly |

The rows for the untouched statements stand as in the previous review, of `5d06102`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.6a | VectorValuedModularFunctions §1.3 | on main | yes: invariant positive-definite Hermitian form from finite image | |
| §4.6a | VectorValuedModularFunctions §3.1 | on main | yes: no negative actual exponent at any cusp, weight 0, invariant H ⟹ constant in `V^Γ`, any finite-index Γ | |
| §4.6a | VectorValuedModularFunctions §3.2 | on main | yes: equal polar parts ⟹ invariant constant; one cusp class for the full group | |
| §4.6a | FuchsianOrbifolds §1.5 | on main | yes: descent of invariant functions | alternative route |
| §4.6a | FuchsianOrbifolds §3.5 | on main | yes: q-expansion criterion, bounded extension | alternative route |
| §4.6a | FuchsianOrbifolds §§4.1–4.3 | on main | yes: carrier, compact connected, analytic atlas | alternative route |
| §4.6a | FuchsianOrbifolds §5.4 | on main | yes: descent and extension to the compactification | alternative route |
| §4.6a | FuchsianOrbifolds §6.1 | on main | yes: effective level-one group is cofinite | alternative route |

- Library declarations opened at the pins: `TauCeti.ModularForm.exists_aeval_j_eq` (NumberTheory/ModularForms/LevelOne/WeaklyHolomorphic.lean), `TauCeti.ModularForm.j`, `analyticOrderAt_E₄_comp_ofComplex_ρ`, `analyticOrderAt_E₆_comp_ofComplex_I` (Analysis/Complex/ModularForms/LevelOne/JInputs.lean), `TauCeti.ModularForm.valence_formula` (LevelOne/ValenceFormula.lean), `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex` (Fuchsian/Covolume.lean); Mathlib `Derivative.normalizedDerivOfComplex_E₄`, `normalizedDerivOfComplex_discriminant`, `MDifferentiable.exists_eq_const_of_compactSpace`.
- Cross-roadmap citations resolved on main: VectorValuedModularFunctions §§1.3, 3.1, 3.2; FuchsianOrbifolds §§1.5, 3.5, 4.1–4.3, 5.4, 6.1; ModularCovariantDifferentialEquations §3.6 (now on main).
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; the file is unchanged since `5d06102`.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised. No file outside the folder changed.
- Seeded sample: the change touches none of its targets; they stand as previously read.
- The pull request's text against this head: the paragraphs on the j-derivative route and on §4.6a describe the head; one stale sentence (C01).

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations and FuchsianOrbifolds on main; the weight-zero invariant-constant theorem is owned by VectorValuedModularFunctions §§3.1–3.2 and §4.6a now cites it; the polynomial-in-j theorem is Tau Ceti's and is cited by name; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (Whalen, as read in the previous review), none shared; the j-derivative passage cites no source text, only library declarations; largest share Gannon2013, 27 of 37 locators; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §2.2a uses the free-module theorem of Candelori–Franc (2015), §1.2e the existence theorem of Knopp–Mason (2009). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Whalen, Definition 3 and Theorem 1: the locators were read in the previous review and are unchanged; the text was not reopened this round, and the proof of Theorem 1 was not checked.
- Candelori–Franc proofs, Röhrl, Bolibruch, Kimura, Levelt and Bantay–Gannon "in preparation": as in the previous review; the change does not touch what rests on them.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- none

## For the human reviewers

- Scope: the open CertifiedModularFunctionComputation §§1.1–1.3 states the horocycle estimate that §2.1d here states in its no-retained-coefficient case; that roadmap consumes this one, so the citation would be added there.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§2.1d, 4.2a, 4.6a state no source theorem; they are derived in the README from the S-law, the native Sturm bound, quotient descent and linear algebra. The new j-derivative route of §3.1 likewise cites library declarations only.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none read by this review; the README lists them as external proof obligations.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
