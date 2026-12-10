# Review of SchemeKTheoryOperations (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `8671a3a`. The two supplier additions are correct as stated. §5.17 gives homotopy invariance of nonconnective K-theory over perfect 𝔽_p-algebras, and amm-perfectoid Proposition 5.1 with its proof supports it. §6.14 gives duality involutions on ring K-theory spectra and their compatibility with finite transfers; I recomputed its K₀ and K₁ signs, the even-level telescope with its lim¹ argument, the trace isomorphism and all seven new Checks. There is no finding. There are seven small corrections, none blocking: the GeneralAlgebraicKTheory sections §6.14 cites are not the ones it uses, §5.17 is narrower than its source, §5.17's locator, two missing supplier-contract entries, an offer on where ν_E belongs, the description, and one untouched-text pin. There is one format note, and nothing is left for a human to decide.

## C01 — §6.14 cites GeneralAlgebraicKTheory §§2.1 and 2.6 for a construction it carries out without them, and never cites §5.9, the comparison it needs

The first Needs line of §6.14 (line 2811) sends an implementer to GeneralAlgebraicKTheory §2.1 (the isomorphism Q(E^op)≅Q(E)) and §2.6 (equality of K-groups) for the opposite category. But ν_E is built from the iterated S-models of §5.11 and never touches Q. Meanwhile two claims compare the S-model δ_ω with Q-model groups: "for ω=R this is the degree-zero duality of GeneralAlgebraicKTheory §3.2" in the same paragraph, and "under the comparison `BGL(R)⁺≃K(R)₀` of GeneralAlgebraicKTheory §3.14" in the next (line 2813). Both comparisons go through GeneralAlgebraicKTheory §5.9 (`|iS_•A|≃BQA`, which identifies the loop of an automorphism with its Q representative), and §6.14 cites §5.9 nowhere. Two appended list sentences repeat the mismatch. The Layer 6 Dependencies (line 2854) say §6.14 "uses GeneralAlgebraicKTheory §§2.1 and 2.6 for the K-theory of opposite exact categories". *From GeneralAlgebraicKTheory* (line 3221) says these sections "supply the Q-construction of an opposite exact category … §6.14 builds the duality involutions from them".

The smallest repair is to add GeneralAlgebraicKTheory §5.9 (the S/Q comparison and its automorphism loops) to the Needs lines at 2811 and 2815. For §§2.1 and 2.6, either drop them there and in the two list sentences, or say what they are for. For example, if this comparison is intended: π_nν_E agrees under §5.9 with the isomorphism that §2.1's Q(E^op)≅Q(E) induces.

## C02 — §5.17 states only the affine case R = A, though its source covers smooth algebras over A and this roadmap's Bass theory is for qcqs schemes

The source proves K(R)≃K(R[T]) for every smooth algebra R over a perfect 𝔽_p-algebra A (amm-perfectoid Proposition 5.1 and its proof, p. 13). §5.6, which §5.17 extends, is stated for qcqs schemes, and §4.1's Mayer–Vietoris carries the affine statement to every perfect qcqs 𝔽_p-scheme: its affine opens are perfect rings. A text on scheme K-theory would state the theorem at one of these generalities. The RefinedTraceMethodsPartII use is the special case R = A. As an offer, either would work: state it for R smooth over a perfect A, keeping R = A as the displayed case, or add the form for perfect qcqs schemes with §4.1 in its Needs line.

## C03 — The locator of §5.17 names a proposition whose statement is K ≃ KH, not homotopy invariance

Proposition 5.1 of amm-perfectoid states that K(R)→KH(R) is an equivalence (amm-perfectoid line 558). The equivalence K(R)→K(R[T]) is the reduction its proof carries out (line 565), or it follows from the proposition for R and R[T] together with the homotopy invariance of KH. This roadmap does not define KH, so "The theorem is taken from the source" points a reader to a statement about an object they cannot find here. The citation would read: "(amm-perfectoid, Proposition 5.1 applied to A and A[T] with the homotopy invariance of KH; its proof, p. 13, shows the equivalence directly)".

## C04 — The supplier contracts do not list what §6.14 newly takes from GeneralizedCohomology and from Mathlib

§6.14 cites GeneralizedCohomology G3.2, G3.4 and G3.6 (line 2811), and its last Needs line (2823) cites seven Mathlib declarations. All seven exist at the Mathlib pin: `Submodule.traceDual`, `FractionalIdeal.dual`, `differentIdeal`, `traceForm_nondegenerate`, `LinearMap.BilinForm.dualSubmoduleToDual_injective`, `Module.free_of_finite_type_torsion_free'` and `Module.projective_of_localization_maximal`. However, `## Exact supplier contracts` has no GeneralizedCohomology entry, and the Mathlib and Tau Ceti table gained only the Tau Ceti row (line 3213). The change names GeneralizedCohomology only in the Layer 6 Dependencies (line 2854). A reader of the contracts therefore cannot see that the roadmap now uses GeneralizedCohomology's telescopes and Milnor sequence. The repair is a `### From GeneralizedCohomology` subsection, or a sentence in an existing one, naming G3.2, G3.4 and G3.6, plus a row or sentence for the Mathlib names.

## C05 — ν_E is a theorem about every small exact category, which is GeneralAlgebraicKTheory's subject rather than scheme K-theory's

The second paragraph of §6.14 (line 2809) uses only GeneralAlgebraicKTheory §§1.7, 5.3 and 5.11 and GeneralizedCohomology. Its conclusions (naturality, ν_{E^op}∘ν_E≃id, the K₀ and K₁ values) mention no ring and no scheme. GeneralAlgebraicKTheory already owns the group-level form (§2.6) and the S-spectra it is built on (§5.11). Left in §6.14, the result has to be cited from a scheme roadmap by any later roadmap that needs the involution for a general exact category, such as the hermitian K-theory of GeometryOfNumbersAndQuadraticArithmetic Layer 6. As an offer, either would work. One: make that paragraph a unit at the end of GeneralAlgebraicKTheory Layer 5 and cite it from §6.14, keeping D_ω, δ_ω and everything after them here. Two: keep it here and say in one sentence why it is stated in this roadmap.

## C06 — The description counts, and describes, a DerivedModuleAlgebra unit that the head does not contain

The description says "8 new units in 6 supplier roadmaps", "README files only (9)" and "5 gap declarations become ordinary citations". It also has a DerivedModuleAlgebra row in the table of new units and the notes on "DerivedModuleAlgebra §0.26". The head differs:

- It changes 8 READMEs and adds 7 units in 5 suppliers.
- It leaves DerivedModuleAlgebra unchanged, and CohomologyOfGroups still declares `gap:homological-low-degree` against it.
- It turns 4 declarations into citations: `flat-kunneth`, `least-r-period`, `perfect-homotopy-invariance` and `real-chern-bockstein-compatibility`.

What the description says of this folder (§5.17 and §6.14 and their consumers) matches the head. The opening would read "7 new units in 5 supplier roadmaps … README files only (8) … 4 gap declarations become ordinary citations". The DerivedModuleAlgebra row and notes would be removed, or marked as left for a later change.

## C07 — Untouched text: `## Exact supplier contracts` (line 3200) and the module docstring of `Suggested.lean` name pins the repository no longer uses

Both say "Mathlib 1b1ccf4 and Tau Ceti 2fd255d", while `lake-manifest.json` pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. Because the new row at line 3213 names `f98bd9c`, the section now names two Tau Ceti pins. For a separate pull request: update the sentence and the docstring to the manifest's pins.

## N01 — The new reference entry `amm-perfectoid` (line 3304) has no link, unlike the entries above it

The open arXiv copy is arXiv:2203.06472. I read version 1, where Proposition 5.1 is on p. 13.

## Questions for the author

- ArithmeticKTheoryPartII §0.4 applies the duality involution to Bott-inverted mod-q K-groups `K^(β)`. Passing δ through the inversion of the Bott element seems to need δ to be multiplicative for the products of §6.1, and §6.14 does not state that. Is multiplicativity meant to come from elsewhere once that consumer drops its `gap:duality-transfer` token? I could not settle this, because the consumer does not yet cite §6.14 and its route names only the contract.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.17: 𝕂(Spec A)≃𝕂(Spec A[T]), NK_n(Spec A)=0 | A=𝔽_p; A=𝔽_p[x^{1/p^∞}]; A=0 | 𝔽_p: §5.2 gives NK=0; general A: AMM Prop. 5.1 for A and A[T] plus KH A¹-invariance; zero ring 0=0 | holds | C02, C03 |
| §5.17: "neither noetherian nor regular" | noetherian perfect local ring | Frobenius onto ⇒ m=m^{[p]}⊂m² ⇒ m=0; noetherian perfect = finite product of perfect fields | true | none |
| §5.17 Check 2 | Σa_i x^{i/p^m}, a_i∈𝔽_p | p-th root Σa_i x^{i/p^{m+1}}; ⟨x^{1/p^M}⟩ omits x^{1/p^{M+1}}, ideal not finitely generated | true | none |
| §5.17 Check 3 | 𝔽_2[ε], 𝔽_3[ε] | ε^p=0, ε≠0: Frobenius not injective; [1+εT]≠0 in NK₁ (§5.6 Check) | true | none |
| §6.14 D_ω and evaluation | ω=R; nonprincipal ideal of a Dedekind domain; zero ring | Hom(P,ω)≅P^∨⊗ω projective; evaluation iso after local trivialization; zero ring trivial | true | none |
| ν_E on K₀ and the (−1)^r rule | finite-dimensional k-spaces, class [k] | h₁ reflects one S-direction: [k]↦−[k]; h₂ two: +[k]; ν_E[k]=+[k] | consistent | none |
| ν_E on K₁ | automorphism g^op in E^op | nerve identification: g^op↦g reversed=[g⁻¹]; S-reflection gives [g]; loop inversion gives [g⁻¹] | matches README | none |
| even-level telescope and lim¹ | full-turn loop, stable class η | difference (η·ι_k)_k; δ((−kηι_k)_k)=−kηι_k+(k+1)ηι_k=ηι_k, so zero in lim¹ | valid | none |
| δ_ω∘δ_ω=id | ω=R, a unit u | naturality gives K(D_ω D_ω^op)ν_{P^op}ν_P≃K(D_ωD_ω^op)≃id; on K₁ [u]↦−[u]↦[u] | true | none |
| δ_R on K₁ (Check 2) | R=ℚ, u=2; g∈GL_n | δ[2]=[1/2]=−[2]; Hom(g⁻¹,R) in dual basis is (g⁻¹)ᵗ for row and column conventions | true | none |
| π_mδ_R=ψ^{−1} (¶2) | m=0, [P]; m=1, unit u | δ[P]=[P^∨]=ψ^{−1}[P]; contragredient of GL₁ gives [u⁻¹]=−[u]=ψ^{−1}[u] | agree | none |
| Hom_B(P,ω_{B/A})≅Hom_A(P,A) (¶3) | B=A×A; B=0 | φ↦φ(−)(1), inverse α↦(p↦(y↦α(yp))); B-linear by (bφ)(y)=φ(by) | true | none |
| f_*∘δ_ω=δ_A∘f_* (¶3) | general | K(res)K(D_ω)ν=K(D_A res^op)ν=K(D_A)ν_{P(A)^op}K(res) by naturality of ν | true | none |
| inverse different (¶4, Check 1) | ℤ⊂ℤ[i] | Tr(x)=2a, Tr(xi)=−2b ⇒ 𝔡⁻¹=½ℤ[i], 𝔡=(2) principal | true | none |
| Check 3 of §6.14 | 𝔽_p[t]⊂𝔽_p[t^{1/p}] | Tr=0; (s^jτ)(s^i)=δ_{i,p−1−j}, so τ generates Hom_A(B,A) freely | true | none |
| Check 4 of §6.14 | Dedekind B, nontrivial class of 𝔡 | δ_{𝔡⁻¹}[B]=(1,cl 𝔡⁻¹)≠(1,0)=[B] in ℤ⊕Cl(B) | true | none |
| Needs line of ¶1 (C01) | GAKT §§2.1, 2.6 against §5.9 | §§2.1/2.6 are Q-level and group-level; ν built on S (§5.11); S/Q comparison is §5.9 | mismatch | C01 |
| §5.2, cited by §5.17 | Weibel Cor. V.6.13.2 | PDF p.425, printed p.417: K_n(X)≅K_n(X[s]) for regular noetherian X | correct | none |
| §6.4, cited by §6.14 | Weibel IV.5.3.1, (5.3.2), IV.5.7; Kal80 4.12 | printed pp.313, 315; Kal80 4.12 on printed p.289 | correct | none |
| Suggested.lean (unchanged) | lake env lean | three `declaration uses sorry` warnings, no errors | builds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.14 ¶1 | GeneralAlgebraicKTheory §1.7 | yes | yes: sequential representatives and structure maps | — |
| §6.14 ¶1 | GeneralAlgebraicKTheory §2.1 | yes | only Q(E^op)≅Q(E); ν_E does not use it | C01 |
| §6.14 ¶1 | GeneralAlgebraicKTheory §2.6 | yes | only group-level K_n(E^op)=K_n(E) | C01 |
| §6.14 ¶1 | GeneralAlgebraicKTheory §3.2 | yes | yes: P(R); duality [P]↦[Hom(P,R)] (its Check) | — |
| §6.14 ¶1, ¶3 | GeneralAlgebraicKTheory §5.3 | yes | yes: exact natural isomorphism gives homotopy on S | — |
| §6.14 ¶1 | GeneralAlgebraicKTheory §5.11 | yes | yes: iterated-S spectrum and structure maps | — |
| §6.14 ¶1 | GeneralizedCohomology G3.2 | yes | yes: E≃hocolim Σ^{−n}Σ^∞E_n | — |
| §6.14 ¶1 | GeneralizedCohomology G3.4 | yes | yes: spectral telescope, cofinal shift | — |
| §6.14 ¶1 | GeneralizedCohomology G3.6 | yes | yes: Milnor sequence for [hocolim P_i,E] | — |
| §6.14 ¶2 | GeneralAlgebraicKTheory §§3.12–3.14 | yes | yes: BGL(R)⁺≃K(R)₀; also needs §5.9 | C01 |
| §6.14 ¶3 | StableHomotopyKTheory §5.10 | yes | yes: derived smash product | — |

- Source locators checked against the text: amm-perfectoid Proposition 5.1 and its proof (arXiv v1, p. 13; lines 558–569), Theorem 1.5 (line 72); Weibel V.6.13.2, IV.5.3.1, (5.3.2), IV.5.7, II.7.1.5 and IV.6.4/Ex. IV.6.3 (opposite categories); Kal80 4.12.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti.FiniteProjectiveModules.dualFunctor` and `TauCeti.FiniteProjectiveModules.evalNatIso` in `TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Monoidal.lean` (for `[CommRing R]`); `Submodule.traceDual`, `FractionalIdeal.dual` and `differentIdeal` in `Mathlib/RingTheory/DedekindDomain/Different.lean`; `traceForm_nondegenerate` in `Mathlib/RingTheory/Trace/Basic.lean`; `LinearMap.BilinForm.dualSubmoduleToDual_injective` in `Mathlib/LinearAlgebra/BilinearForm/DualLattice.lean`; `Module.free_of_finite_type_torsion_free'` in `Mathlib/LinearAlgebra/FreeModule/PID.lean`; `Module.projective_of_localization_maximal` in `Mathlib/RingTheory/LocalProperties/Projective.lean`.
- Cross-roadmap citations resolved: 11 supplier citations (table above); the consumer sections the added list lines name, RefinedTraceMethodsPartII §§4.3 and 6.2 and ArithmeticKTheoryPartII §0.4, exist and use what the lines say; the added references, Dependencies and contract lines carry no gap, statement or instruction.
- Record: no heading, layer or item of the README at `8671a3a` is removed or renumbered. Both units are appended at their layer's end; existing numbering is untouched.
- Automatic checks: every check passed. Dependency check output: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeKTheoryOperations/Suggested.lean` gives three `declaration uses sorry` warnings and no errors. The change adds no declaration, and nothing in §5.17 or §6.14 is statable at the pins (no K-theory spectra).
- Downstream use: RefinedTraceMethodsPartII §4.3 hypothesis "NK_n(k)=0 for all n" for perfect 𝔽_p-algebras k, 2 clauses: perfect 𝔽_p-algebra → §5.17's hypothesis; ring NK_n → §5.6 with §2.5 (GeneralAlgebraicKTheory §§9.8, 10.5) → §5.17's conclusion.
- Downstream use: ArithmeticKTheoryPartII `gap:duality-transfer`, 5 clauses: Dedekind A⊂B with separable fraction fields → §6.14 ¶4; involution from Hom_B(−,𝔡⁻¹) → δ_{𝔡⁻¹} (¶1); ψ^{−1} on K(A) as a spectrum map → δ_A with π_mδ_A=ψ^{−1} (¶2); trace isomorphism → ¶3–¶4; principal different and smash with M → ¶3 and ¶4 (multiplicativity: Questions).

Overlap check: read GeneralAlgebraicKTheory, KTheoryFiniteLocalFields, MotivicEtaleKTheory and GeometryOfNumbersAndQuadraticArithmetic. The group-level dualities K_n(E^op)≅K_n(E) and K_n(R^op)≅K_n(R) are owned by GeneralAlgebraicKTheory §§2.6 and 3.2, and §6.14 cites them. The coherent C₂-action on K-theory of a ring with duality is owned by GeometryOfNumbersAndQuadraticArithmetic Layer 6; it is a later, more structured object that is not restated here. Nothing else is shared. The 30 new-roadmap pull requests whose files were available, searched for the duality involution, the inverse different and NK of perfect algebras, contain none of these. The nine open pull requests that change this roadmap (#2772, #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) merge cleanly with this head.

Source independence: changed passages only. 9 passages compared (§5.17's statement and three Checks, §6.14's four paragraphs, the new reference entry) with 2 sources: amm-perfectoid Proposition 5.1 and its proof, and Weibel II.7.1.5, IV.6.4 and Ex. IV.6.3 on opposite categories. No run of words is shared beyond "perfect 𝔽_p-algebra". The largest share of the README's locators is Weibel, 209 of 717 (in untouched text). No layer is added, removed or reordered, so the contents were not compared.

Research link: §5.17 is the A¹-invariance of K-theory of perfect 𝔽_p-algebras from Antieau–Mathew–Morrow (2022), used for the K-theory of cusps in RefinedTraceMethodsPartII. §6.14 supplies the duality–transfer compatibility used in cyclotomic transfer descent (ArithmeticKTheoryPartII §0.4). The roadmap rests on Thomason–Trobaugh (1990) and Soulé's operations. This rests on the README and amm-perfectoid.

## Not verifiable

- none. Every locator the change adds or relies on was read. The other 13 targets of the seeded sample lie in untouched text that the change neither cites nor alters, and were not re-read in this review of the change.

## Source issues

- none

## For the human reviewers

- none
