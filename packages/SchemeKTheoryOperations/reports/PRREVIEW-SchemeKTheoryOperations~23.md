# Review of SchemeKTheoryOperations (pull request #5313 at 75279ac)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `8671a3a`. The folder's text is the one the previous review read, and I checked it again from the start: §5.17 against amm-perfectoid Proposition 5.1 and its proof, and §6.14 by recomputing its K₀ and K₁ signs, the even-level telescope with its lim¹ argument, the transfer and trace isomorphisms and all seven new Checks, with every cited supplier section and library declaration opened. There is no finding. There are six small corrections and one format note, none blocking; the previous review had no finding, its remark on the description is repaired, and its other remarks stand because the text is unchanged. Nothing is left for a human to decide.

## C01 — §6.14 cites GeneralAlgebraicKTheory §§2.1 and 2.6 for a construction that does not use them, and omits §5.9, the comparison it needs

The first Needs line of §6.14 (line 2811) sends an implementer to GeneralAlgebraicKTheory §2.1 (`Q(E^op)≅Q(E)`) and §2.6 (equality of K-groups) for the opposite category, but `ν_E` is built on the iterated S-models of §5.11 and never touches Q. Two claims do compare the S-model `δ_ω` with Q-model groups: "for `ω=R` this is the degree-zero duality of GeneralAlgebraicKTheory §3.2" in the same paragraph, and "under the comparison `BGL(R)⁺≃K(R)₀` of GeneralAlgebraicKTheory §3.14" in the next (line 2813). Both pass through GeneralAlgebraicKTheory §5.9 (`|iS_•A|≃BQA`, with the loop of an automorphism identified with its Q representative), which §6.14 cites nowhere. The two appended list sentences repeat the mismatch: the Layer 6 Dependencies (line 2854) and *From GeneralAlgebraicKTheory* (line 3221, "supply the Q-construction of an opposite exact category … §6.14 builds the duality involutions from them").

The smallest repair is to add GeneralAlgebraicKTheory §5.9 to the Needs lines at 2811 and 2815, and either to drop §§2.1 and 2.6 there and in the two list sentences or to say what they are for (for example: under §5.9, `π_nν_E` agrees with the isomorphism that §2.1's `Q(E^op)≅Q(E)` induces).

## C02 — §5.17 states only the case R = A, though its source covers smooth algebras over A and this roadmap's Bass theory is for qcqs schemes

The source proves the result for every smooth algebra R over a perfect 𝔽_p-algebra A (amm-perfectoid Proposition 5.1, arXiv v1 p. 13). §5.6, which §5.17 extends, is stated for qcqs schemes, and §4.1's Mayer–Vietoris carries the affine statement to every perfect qcqs 𝔽_p-scheme, whose affine opens are perfect rings. The RefinedTraceMethodsPartII use is the special case. As an offer: state it for R smooth over a perfect A with R = A as the displayed case, or add the form for perfect qcqs schemes with §4.1 in its Needs line.

## C03 — The locator of §5.17 names a proposition whose statement is K ≃ KH, not homotopy invariance

Proposition 5.1 of amm-perfectoid states that `K(R)→KH(R)` is an equivalence (amm-perfectoid line 558); the equivalence `K(R)→K(R[T])` is what its proof establishes (line 565), or follows from the proposition for A and A[T] with the homotopy invariance of KH. This roadmap defines no KH, so "The theorem is taken from the source" points at a statement about an object a reader cannot find here. The citation would read: "(amm-perfectoid, Proposition 5.1 applied to A and A[T], with the homotopy invariance of KH; its proof, p. 13, shows the equivalence directly)".

## C04 — The supplier contracts do not list what §6.14 newly takes from GeneralizedCohomology and from Mathlib

§6.14 cites GeneralizedCohomology G3.2, G3.4 and G3.6 (line 2811) and seven Mathlib declarations (line 2823), all of which exist at the pin. `## Exact supplier contracts` has no GeneralizedCohomology entry for them, and its Mathlib and Tau Ceti table gained only the Tau Ceti row (line 3213); GeneralizedCohomology's telescopes and Milnor sequence appear only in the Layer 6 Dependencies (line 2854). The repair is a sentence or subsection under the contracts naming G3.2, G3.4 and G3.6, and a row or sentence for the Mathlib names.

## C05 — `ν_E` is a theorem about every small exact category, the subject of GeneralAlgebraicKTheory rather than of scheme K-theory

The second paragraph of §6.14 (line 2809) uses only GeneralAlgebraicKTheory §§1.7, 5.3 and 5.11 and GeneralizedCohomology, and its conclusions (naturality, `ν_{E^op}∘ν_E≃id`, the K₀ and K₁ values) mention no ring and no scheme. GeneralAlgebraicKTheory owns the group-level form (§2.6) and the spectra (§5.11). Left here, a later roadmap that needs the involution for a general exact category must cite a scheme roadmap for it. As an offer: make that paragraph a unit at the end of GeneralAlgebraicKTheory Layer 5 and cite it from §6.14, keeping `D_ω`, `δ_ω` and what follows here; or keep it and say in one sentence why it is stated in this roadmap.

## C06 — Untouched text: `## Exact supplier contracts` (README line 3200) and the module docstring of `Suggested.lean` (line 9) name pins the repository no longer uses

Both say "Mathlib 1b1ccf4 and Tau Ceti 2fd255d", while `lake-manifest.json` pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. The new row at line 3213 names `f98bd9c`, so the section now names two Tau Ceti pins. For a separate pull request: bring the sentence and the docstring to the manifest's pins.

## N01 — The new reference entry `amm-perfectoid` (line 3304) has no link, unlike the entries above it

The open copy is arXiv:2203.06472; in version 1 Proposition 5.1 is on p. 13.

## Questions for the author

- ArithmeticKTheoryPartII §0.4 applies the duality involution to Bott-inverted mod-q groups. Passing δ through the inversion of the Bott element seems to need δ to be multiplicative for the products of §6.1, which §6.14 does not state. Is that meant to come from elsewhere once the consumer cites §6.14? I could not settle it: the consumer's route (its line 105) still names only its contract.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.17: 𝕂(Spec A)≃𝕂(Spec A[T]), NK_n=0, all n | A=𝔽_p; A=𝔽_p[x^{1/p^∞}]; A=0 | AMM 5.1 for R=A and R=A[T] (smooth over A), K nonconnective (line 81), KH A¹-invariant; 𝔽_p: §5.2 agrees; 0=0 | holds | C02, C03 |
| §5.17 "neither noetherian nor regular" | noetherian perfect local ring | Frobenius onto gives m=m^{[p]}⊂m², so m=0: noetherian perfect means finite product of fields | true | none |
| §5.17 Check 2 | Σa_i x^{i/p^m} | p-th root Σa_i x^{i/p^{m+1}}; (x^{1/p^M}) omits x^{1/p^{M+1}} | true | none |
| §5.17 Check 3 | 𝔽_2[ε], 𝔽_3[ε] | ε^p=0, ε≠0, Frobenius not injective; 1+εT nonzero in NK₁ | true | none |
| §6.14 D_ω, evaluation | ω=R; nonprincipal Dedekind ideal; zero ring | Hom(P,ω)≅P^∨⊗ω projective; evaluation iso after trivializing ω locally | true | none |
| ν_E on K₀, the (−1)^r rule | [k] over a field k | h₁ reflects one S-direction: −[k]; times −1: +[k]; r=2: +[k] | consistent | none |
| ν_E on K₁ | g^op in E^op | S and nerve reflections cancel on the 2-cell, label g: [g]; times −1: [g⁻¹] | matches | none |
| δ_ω types | E=P(R)^op | ν_E: K(P(R))→K(P(R)^op); K(D_ω): K(P(R)^op)→K(P(R)) | composable | none |
| telescope and lim¹ | full turn, class c | (−k·cι_k)↦−k·cι_k+(k+1)·cι_{k+1}∘Σi_k=cι_k | zero in lim¹ | none |
| δ_R on K₁ | R=ℚ, u=2; g∈GL_n | Hom(u⁻¹,R)=u⁻¹: [1/2]=−[2]; dual basis gives (gᵗ)⁻¹ | true | none |
| π_mδ_R=ψ^{−1} | m=0, [P]; m=1, u | [P^∨]=ψ^{−1}[P]; −[u]=ψ^{−1}[u]; m≥1 by §6.4 uniqueness and §6.8 "ψ^{−1} the duality" | agree | none |
| Hom_B(P,ω_{B/A})≅Hom_A(P,A) | φ B-linear | φ(yp)(1)=(yφ(p))(1)=φ(p)(y): the stated inverse | true | none |
| f_*∘δ_ω=δ_A∘f_* | general | K(res)K(D_ω)ν=K(D_A)K(res^op)ν=K(D_A)ν_{P(A)^op}K(res) | true | none |
| inverse different, Check 1 | ℤ⊂ℤ[i]; A a field | Tr(a+bi)=2a, Tr((a+bi)i)=−2b: ½ℤ[i], 𝔡=(2); field case trivial | true | none |
| §6.14 Check 3 | 𝔽_p[t]⊂𝔽_p[t^{1/p}] | Tr=0; (s^jτ)(s^i)=1 iff i+j=p−1 (2p−1 unreachable): τ a free generator | true | none |
| §6.14 Check 4 | Dedekind B, class of 𝔡 nontrivial | (1,cl 𝔡⁻¹)≠(1,0) in ℤ⊕Cl(B) | true | none |
| Needs line of §6.14 ¶1 | GeneralAlgebraicKTheory §§2.1, 2.6 against §5.9 | §§2.1/2.6 are Q- and group-level; ν_E on S-models (§5.11); S/Q is §5.9 | mismatch | C01 |
| Suggested.lean (unchanged) | elaboration | three `declaration uses sorry` warnings, no error | builds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.14 ¶1 | GeneralAlgebraicKTheory §1.7 | yes | yes: sequential representatives `ΣE_r→E_{r+1}` | — |
| §6.14 ¶1 | GeneralAlgebraicKTheory §2.1 | yes | states `Q(E^op)≅Q(E)`; not used by ν_E | C01 |
| §6.14 ¶1 | GeneralAlgebraicKTheory §2.6 | yes | group-level only; not used by ν_E | C01 |
| §6.14 ¶1 | GeneralAlgebraicKTheory §3.2 | yes | yes: `P(R)`, the dual `P↦Hom_R(P,R)` | — |
| §6.14 ¶1, ¶3 | GeneralAlgebraicKTheory §5.3 | yes | yes: exact natural isomorphism gives a homotopy on S | — |
| §6.14 ¶1 | GeneralAlgebraicKTheory §5.11 | yes | yes: iterated-S spectrum and structure maps | — |
| §6.14 ¶1 | GeneralizedCohomology G3.2 | yes | yes: `E≃hocolim_n Σ^(−n)Σ∞E_n` | — |
| §6.14 ¶1 | GeneralizedCohomology G3.4 | yes | yes: spectral telescope, 1−shift | — |
| §6.14 ¶1 | GeneralizedCohomology G3.6 | yes | yes: Milnor sequence for `[hocolim P_i,E]` | — |
| §6.14 ¶2 | GeneralAlgebraicKTheory §§3.12–3.14 | yes | yes: `BGL(R)⁺≃K(R)₀`, inverse transpose; S/Q also needs §5.9 | C01 |
| §6.14 ¶3 | StableHomotopyKTheory §5.10 | yes | yes: derived smash product | — |

§5.17 cites no other roadmap.

- Source locators checked against the text: amm-perfectoid Proposition 5.1 and its proof (arXiv v1 p. 13; lines 558–569) and its convention that K is nonconnective (line 81). The other fourteen seeded targets lie in untouched text the change neither cites nor alters, except §2.3, §6.3.4, §6.4 and §6.8, which were read as the statements §6.14 rests on.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti.FiniteProjectiveModules.dualFunctor`, `evalNatIso` in `TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Monoidal.lean`; `Submodule.traceDual`, `FractionalIdeal.dual`, `differentIdeal` in `Mathlib/RingTheory/DedekindDomain/Different.lean`; `traceForm_nondegenerate` in `Mathlib/RingTheory/Trace/Basic.lean`; `LinearMap.BilinForm.dualSubmoduleToDual_injective` in `Mathlib/LinearAlgebra/BilinearForm/DualLattice.lean`; `Module.free_of_finite_type_torsion_free'` in `Mathlib/LinearAlgebra/FreeModule/PID.lean`; `Module.projective_of_localization_maximal` in `Mathlib/RingTheory/LocalProperties/Projective.lean`.
- Cross-roadmap citations resolved on main: 11 (table). Added list lines: the consumer sentence (line 3176) names RefinedTraceMethodsPartII §§4.3 and 6.2, which cite §5.17 at this head, and ArithmeticKTheoryPartII §0.4, whose contract on main is the statement of §6.14; the Dependencies, contract, table and reference lines hold no gap, statement, proof, instruction or hidden text (C01 and C04 apart).
- Record: no heading, layer or item of the README at `8671a3a` is removed, retitled or renumbered; both units end their layers (§5.17 after §5.9, §6.14 after §6.12).
- Pull request text against the head: 7 units in 5 suppliers, 8 READMEs, 5 gap tokens removed in 3 consumers (3 in CohomologyOfGroups, 1 in RefinedTraceMethodsPartII, 1 in SymplecticReidemeisterTorsionModSquares), §5.17 and §6.14 with their consumers: all agree. The previous review's remark on the description is repaired.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`. Nothing changes outside the pull request's own eight folders.
- Elaboration of `TauCetiRoadmap/SchemeKTheoryOperations/Suggested.lean`: three `declaration uses sorry` warnings, no error. The change adds no declaration; nothing of §5.17 or §6.14 is statable at the pins (no K-theory spectrum of a ring or scheme).
- Downstream use: RefinedTraceMethodsPartII §4.3, "NK_n(k)=0 for every n" for a perfect 𝔽_p-algebra k, 2 clauses: perfect 𝔽_p-algebra → §5.17's hypothesis; NK_n of the ring → §5.6 with §2.5 → §5.17's conclusion. Downstream use: the duality–transfer contract of ArithmeticKTheoryPartII, 5 clauses: Dedekind A⊂B, separable → §6.14 ¶4; involution from `Hom_B(−,𝔡⁻¹)` → `δ_ω` (¶1); `ψ⁻¹` on K(A) → ¶2; trace isomorphism → ¶3–¶4; principal different, smash with M → ¶3–¶4.

Overlap check: read GeneralAlgebraicKTheory, KTheoryFiniteLocalFields, MotivicEtaleKTheory and, for the duality involution, GeometryOfNumbersAndQuadraticArithmetic. The group-level dualities `K_n(E^op)≅K_n(E)` and of opposite rings are GeneralAlgebraicKTheory §§2.6 and 3.2, cited by §6.14. The coherent C₂-action on K-theory of a category with duality is GeometryOfNumbersAndQuadraticArithmetic Layer 6, later in the merge order and a more structured object, not restated here. Homotopy invariance over perfect 𝔽_p-algebras and the inverse-different transfer comparison are stated in no other roadmap on main or at the open heads searched. The nine open pull requests that also change this roadmap merge cleanly with this head.

Source independence: changed passages only; 9 passages compared (§5.17's statement and three Checks, §6.14's four paragraphs, the reference entry) with 1 source, amm-perfectoid Proposition 5.1 and its proof; none shared beyond "perfect 𝔽_p-algebra". Largest share of the README's locators: Weibel, in untouched text. No layer added, removed or reordered, so contents were not compared.

Research link: §5.17 is A¹-invariance of K-theory of perfect 𝔽_p-algebras, from Antieau–Mathew–Morrow (2022), used for K-theory of cusps (RefinedTraceMethodsPartII §§4.3, 6.2). §6.14 gives the duality–transfer compatibility used in cyclotomic transfer descent (ArithmeticKTheoryPartII §0.4). Rests on the README and amm-perfectoid.

## Not verifiable

- none for the change. The seeded targets in untouched, unaffected text were not re-read in this review of the change.

## Source issues

- none

## For the human reviewers

- none
