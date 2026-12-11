# Review of EllipticCohomology (pull request #5314 at 963e02f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 314 changed lines since `8671a3a`. I checked the six new units (E2 item 6, E3 item 1, E5 items 1–3, E6 item 1), the new supplier paragraphs with every section they cite, the Goerss and Lurie locators of E2 item 6 at their texts, the E4.U sample and the unchanged `Suggested.lean`. Both findings of the previous review are repaired: E5 item 3 is now stated over any ∞-operad with one colour and no longer cites StableHomotopyKTheory, and the mapping-space and functoriality clauses of E2 item 6 now rest on Lurie's Theorem 5.0.2 and Remarks 5.0.6–5.0.7, which state them. The new mathematics recomputes throughout; accepted, with no small correction, no format note and nothing left for a human to decide.

## Verified sound

Previous findings, at this head:

- R01 (mutual supply with StableHomotopyKTheory): repaired. E5 item 3 reads "O^⊗ an ∞-operad with one colour, in the sense of EnhancedDerivedSheaves §E5:abstract.1 … the little-cubes ∞-operads E_n, n≥1, are the instances its consumers use"; its *Needs:* line, the E5 Dependencies and the supplier contracts no longer name StableHomotopyKTheory (no occurrence of that name remains in the README).
- R02 (Goerss Theorem 3.6 cited for the mapping-space clause): repaired. Existence is cited to Goerss Theorem 3.6, the contractible space of marked equivalences to Theorem 3.6(1) (goerss-tmf lines 656–661), the functor and its π₀ description to Lurie Theorem 5.0.2 and Remarks 5.0.6–5.0.7, and the mapping-space equivalence to Theorem 5.0.2(ii) and Remark 5.0.6 (lurie-elliptic-ii lines 7437–7452, 7543–7559). The added sentence on Lurie's inverse convention agrees with his definition of morphisms (line 7430–7432: an isomorphism from the target group to the base change of the source).
- N01 (commit hash in the Tau Ceti contract): repaired; the paragraph opens "Consume the supersingularity criteria".
- Question on E5 item 1 and GeneralizedCohomology §2.11: settled by reading G2.11. It localizes the operator category of the full monoidal model over N(Fin_*) and proves "the full-model functor lax and the unit-adjoined restriction monoidal"; a strict commutative ring spectrum is a section of that operator category over Fin_*, and a lax symmetric monoidal functor carries it to a commutative algebra of Sp∞. Only this direction is used, not a rectification.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| E2.6 existence, marking | h=1, k=𝔽_p, Γ₀=Ĝ_m | A=ℤ_p, 𝔾=ℤ_p^×; Goerss 3.6: 2-periodic, π₀=Lubin–Tate ring, universal deformation | holds | none |
| E2.6 functor on FG_p | heights 1 vs 2; Lurie Rem. 5.0.7 | isomorphisms preserve height, so FG_p is a disjoint union over h; fully faithful functor per height | holds | none |
| E2.6 mapping spaces | Lurie Thm 5.0.2(ii), Rem. 5.0.6 | Map(E,E′)≃Hom_FG((κ,G₀),(κ′,G₀′)), same height, discrete | matches source | none |
| E2.6 marked uniqueness | Lurie Prop. 5.0.4 | marked E satisfies (ii); compatible maps = fibre of a discrete set over the identity = one point | holds | none |
| E2.6 Checks | [−1] on Ĝ_m; Honda h=2 over 𝔽_(p²) | −1 on π₂, trivial on π₀; ζ^p≠ζ as p²−1∤p−1 | true | none |
| E3.1 K(2)-local sections | K(1)-local vertex | K(2)∧L_K(1)X=0, so only O_ss survives | holds | none |
| E3.1 point counts, p=3 | #C(𝔽₃), #C(𝔽₉) | 4, trace 0, π²=−3; 10−(−6)=16; π²−1=−4 so C₉(𝔽₉)=C₉[4] | true | none |
| E3.1 Aut(C₉), orbits | u⁴=1, r³=r; GL₂(ℤ/4) | 4·3=12; 96/12=8 geometric points; deg(π−α)=4−Tr∈[1,7], 16∤; 4 closed points; stabilizer 96/4=24 | true | none |
| E3.1 G₂₄ product | (σ,α)(τ,β)(ρ,γ) | both bracketings (στρ, α∘σ(β)∘στ(γ)) | group law | none |
| E5.1 lines | R=Hℤ; R=0 | π₁=ℤ^×, higher 0: Bℤ/2; ΣHℤ in another component; all points for 0 | true | none |
| E5.1 commutative model | G2.11 full-model localization | lax symmetric monoidal over N(Fin_*); strict commutative monoid ↦ commutative algebra of Sp∞ | supplied | none |
| E5.2 Thom modules | X=S¹, a=−1, R=S; a=1; X=∅ | cofib(2)=S/2, π₀=ℤ/2; cofib(0)=R⊕ΣR; 0 | true | none |
| E5.3 over one-colour O | O=Ass, X nonabelian discrete; O=Comm, X=ℤ; O(0)=∅ | ℤ[X] with gh≠hg; R[t^{±1}]; no unit claimed (text conditions on O(0) a point) | true | none |
| E5.3 underlying object | slice (O^⊗_act)_/c | identity is terminal in a slice; fibre inclusion is a right adjoint (coCartesian transport), hence final; colim_X L_f | holds | none |
| E5.3 mapping property | operadic left Kan extension p_!⊣p^* | Map(Mf,A)≃Map(L_f,A∘p), A∘p the constant lax functor | holds | none |
| E6.1 C: y²+y=x³ | #C(𝔽₂), #C(𝔽₄) | 3, trace 0, π²=−2; 5+4=9; π²−1=−3 so C₄(𝔽₄)=C₄[3] | true | none |
| E6.1 Aut(C₄) | u³=1, r=s², s⁴=s, t²+t=s⁶=s³ on 𝔽₄ | 3·4·2=24 | true | none |
| E6.1 level-3 locus | 48 bases/24; det π=deg π=2≡−1 | two orbits swapped by Frobenius; one closed point, residue 𝔽₄; image order 48 | true | none |
| E6.1 Check (1,1,1,ω) | substitution | y′²+y′+x′²+x′+ω²+ω = x′³+x′²+x′+1, ω²+ω=1 | preserved | none |
| E4.U sample | CDvN Props 5.4, 5.9; Lemma 5.7; Notation 5.10; Cor. 5.11 | vanishing (21,1),(21,2),(20,2),(20,3); τ² iso π_(20,4)→π_(20,2); ℤ/8 generator; 4κ̄=ν²κ; 4κ̄_S=τ²ν²κ | all match | none |
| Deligne relation (Lean) | y²=x³−x over ℤ | c₄=48, c₆=0, Δ=64: 48³=110592=1728·64 | relation holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| E2.6 | BordismFormalGroups §1.5 | yes | yes | height, Lazard's classification |
| E2.6 | BordismFormalGroups §5.4 | yes | yes | Landweber exact functor theorem |
| E2.6 | BordismFormalGroups §5.5 | yes | yes | Lubin–Tate deformations; leaves the E∞ realization to EllipticCohomology |
| E2.6 | GeneralizedCohomology §2.11 | yes | yes | coherent nerves, Sp∞ |
| E3.1 | BordismFormalGroups §6.4 | yes | yes | fracture, acyclic fibres |
| E3.1, E6.1 | BordismFormalGroups §6.5 | yes | yes | Borel finite-group actions, induced objects |
| E3.1, E6.1 | ModularCurves §2.6 | yes | yes | α²−[tr α]α+[deg α]=0, (tr α)²≤4 deg α |
| E3.1, E6.1 | ModularCurves §5.2 | yes | yes | Y_full(N) affine for N≥3, rigidity, adjugate action |
| E3.1, E6.1 | ModularCurves §7.3 | yes | yes | supersingular formal group of height 2 |
| E5.1 | GeneralizedCohomology §2.11 | yes | yes | lax symmetric monoidal full-model localization |
| E5.1–E5.3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | Alg_O(C), CAlg, modules |
| E5.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | presentable categories, spectra |
| E5.2, E5.3 | EnhancedDerivedSheaves §E3.1 | yes | yes | Kan extensions; finality of a terminal fibre |
| E5.3 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | O-monoidal ∞-categories over any ∞-operad |

- Downstream use: GeneralAlgebraicKTheoryPartII §8.6, 4 clauses: E₂ over 𝔽₉ and 𝔽₄ → E2.6; G₂₄ action and L_K(2)TMF≃E₂^hG₂₄ → E3.1; equivariant L_K(2)TMF(3)≃E₂ → E6.1; K(2)-localization → BordismFormalGroups F6.
- Downstream use: GeneralAlgebraicKTheoryPartII §4.31's E_n Thom algebra, 4 clauses: R-lines → E5.1; Thom colimit → E5.2; O-algebra structure and mapping property → E5.3; the instance O=E_n → StableHomotopyKTheory Layers 3–7, cited by §4.31 itself.
- Source locators checked against the text: Goerss Theorem 3.6 with parts (1), (2); Lurie Theorem 5.0.2, Proposition 5.0.4, Remarks 5.0.5–5.0.8 and the definition of FG before it; CDvN Propositions 5.4, 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11 (cdvn text lines 1792–1871).
- Library declarations opened at the pins: Tau Ceti `WeierstrassCurve.isSupersingular_iff_j_eq_zero_of_char_two` and `…_of_char_three` (TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular.lean); Mathlib `WeierstrassCurve.variableChange_def` (Mathlib/AlgebraicGeometry/EllipticCurve/VariableChange.lean).
- Cross-roadmap citations resolved: the 14 rows above, plus GeneralAlgebraicKTheoryPartII §§4.31, 4.32, 8.6 and ChromaticHomotopyTheory §4.2 for the downstream sentences.
- Record: 314 insertions, 0 deletions; no layer or item of the README at the merge base removed, renumbered or retitled; no gap token or contract wording in the folder.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`. StableHomotopyKTheory §7.31 still needs EllipticCohomology E4.A, and EllipticCohomology no longer names StableHomotopyKTheory, so the edge runs one way; EnhancedDerivedSheaves does not name EllipticCohomology.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52, 63) and nothing else; the file is unchanged by this pull request, so the one-tactic probe was not rerun.
- Pull request text: the sentences about this folder (the six units and their consumers, the two sources of E2 item 6, E5 item 3 over a one-colour ∞-operad, the new EnhancedDerivedSheaves supplier subsection, no citation of StableHomotopyKTheory §5.13) agree with the head.
- Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII, ChromaticHomotopyTheory, StableHomotopyKTheory and StableHomotopyKTheoryPartII. Lubin–Tate deformations belong to BordismFormalGroups F5.5 (cited), which hands the E∞ realization to EllipticCohomology; R-lines and Thom R-modules are stated nowhere else on main (the two K-theory roadmaps consume them); E_n belongs to StableHomotopyKTheory §5.13 and is not restated here; the faithful Galois extension TMF[1/N]→TMF(N) belongs to ChromaticHomotopyTheory §5.1 and E6.1 does not restate it.

Source independence: 7 passages compared (changed passages only) with 3 sources (goerss-tmf, lurie-elliptic-ii, the Carrick–Davies–van Nigtevecht text), none shared beyond forced terms; largest share Carrick–Davies–van Nigtevecht, about 27 of about 115 source mentions; contents not compared (no layer added, removed or reordered).

Research link: E2.6 is the Goerss–Hopkins–Miller theorem (Goerss 2009, Theorem 3.6; Lurie 2018, Elliptic Cohomology II, Theorem 5.0.2); E3.1 and E6.1 are the K(2)-local descriptions of TMF at 3 and 2; the roadmap's goals are the Carrick–Davies–van Nigtevecht Gap Theorem (2024) and the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- Ando–Blumberg–Gepner–Hopkins–Rezk was not opened: the new E5 items cite no source, and were checked against their supplier sections and by the computations above.

## Source issues

- none

## For the human reviewers

- none
