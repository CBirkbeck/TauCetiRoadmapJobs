# Review of SymplecticReidemeisterTorsionModSquares (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `8671a3a`. The change replaces a gap token in §8.2 and in Layer 8's Dependencies with a citation of the new KTheoryFiniteLocalFields §1.11, and it rewrites the matching supplier contract. §1.11 states the Bockstein identity that §8.2 uses, with hypotheses that cover A = ℝ, i = 2, k = 3 and the standard representation of discrete Sp₂ᵣ(ℝ). Its cochain proof, its two Checks and three further instances were recomputed and agree, and so does AV-v1 at the locator of §8.2. There is no finding. There are two small corrections and one format note, none blocking: one covers the supplier gaps inherited from main, and the other two are about untouched text. Nothing new is left for a human to decide.

## C01 — Thirteen supplier requests inherited from main are still declared as gaps, and the real-chern-bockstein request now asks in part for what §1.11 supplies

While the tokens stand, the sections that need them are written as if their inputs were supplied. The thirteen are `gap:smooth-cell-comparison`, `gap:poincare-boundary-cone`, `gap:marked-surface-twists`, `gap:normal-torsor-gluing`, `gap:witt-sylow-lift`, `gap:real-chern-bockstein`, `gap:unstable-sl2-chern-lift`, `gap:dyadic-number-field-chern-rank`, `gap:dyadic-number-field-chern-reduction`, `gap:arithmetic-scheme-frobenius-detection`, `gap:arithmetic-scheme-nonsplit-weight`, `gap:arithmetic-scheme-residue-order-count` and `gap:symplectic-universal-cover-kernel`, with their contracts under Exact supplier contracts (lines 1192–1264). The description of the pull request explains why four of them were not closed here. One contract is now partly out of date. The real-chern-bockstein request (line 1230) still asks KTheoryFiniteLocalFields to "Provide the real c₂₂ and c₃₁ components". The new §1.11 defines both as slant components of the mod-two c₂(ρ), for every commutative ring with 2 invertible, every discrete group and every representation. What remains of that request is only the identification of c₂₂ with the pullback of the metaplectic double-cover class.

The repair is the usual one for each of the thirteen: state it in the named supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap if it is special to it. For real-chern-bockstein, the contract would also shrink to the metaplectic identification, with the two components cited from KTheoryFiniteLocalFields §1.11.

## C02 — Untouched text: README, throughout. Source locators end with line numbers that no published or arXiv copy carries

A reader who holds AV-v1, JRV or Thom cannot use "line 233" (§8.2, line 1116), "line 230" (§8.1), "JRV line 782" or "Thom line 2527" (References). About 69 lines of the README carry such numbers. The arXiv text of AV-v1 has no line numbering: (1.10) stands on printed page 6, and 233 is its line in a text extraction. The theorem, equation, section and page are already given beside each number, so the repair is to delete ", line N" and ", lines N, M" from each locator and leave the rest.

## N01 — Untouched text: three wordings from the previous review remain

"the corrected brutal-truncation exact sequence" (§1.5, line 269) does not say what was corrected. "the orthogonal circle regression family" (§3.5, line 578) uses a process word for the family of §3.4. The heading "The circle formula in odd characteristic" (§4.4, line 690) is narrower than its statement, which covers characteristic zero as well.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §8.2 c₃₁ = 0 on H₃(G;𝔽₂), G = Sp₂ᵣ(ℝ) discrete, now supplied by §1.11 | {±I} ⊂ SL₂(ℝ), ρ = χ ⊕ χ, Whitney formula | c = (1+x²+xt)²: c₃₁ = 0, c₂₂ = x²; z ∈ H₃: β_et(0) = 0, ⟨Sq¹x², z⟩ = 0 | agrees | none |
| §8.2, every r ≥ 1 | splitting principle on H*(G×C₂;𝔽₂): c₃₁ = Sq¹w₂ = w₁w₂+w₃, c₂₂ = w₂ | pulled back from BU(r): w₁ = w₃ = 0, so c₃₁ = 0; w₂ = c₁ mod 2, the metaplectic class | agrees with §§8.1–8.2 | none |
| §8.2, negative control | G = (ℤ/2)² by diagonal signs in GL₂(ℝ) | c₃₁ = w₁w₂ = a²b+ab² ≠ 0 on z dual to a²b | Sp is needed, as AV-v1 p. 6 notes | none |
| §1.11 as contracted, weight two, nonzero values | same G, ρ = χ_a ⊕ χ_b, z dual to a²b | LHS β_et(t) = t²; RHS ⟨ab, β_G z⟩t² = ⟨a²b+ab², z⟩t² = t² | agrees | none |
| §1.11, weight one (twisted μ₄) | G = ℤ/2, sign character over ℝ; c₁ = x²+xt by cocycle with root i | k=2: LHS β(1) = t, RHS ⟨x,β_G z⟩t = t; k=1: LHS t²+t² = 0, RHS 0 | agrees | none |
| §1.11 Check: the lift to μ₄ is needed | x⊗t on ℤ/2 × C₂, z ∈ H₂ | LHS β_et(0) = 0; RHS t; Sq¹(xt) = x²t+xt² ≠ 0 | Check true | none |
| §1.11 coefficient sequence | i = 2; factorwise inclusion μ₂⊗μ₂ → μ₄⊗μ₄ as wrong variant | ζ²⊗ζ² = 4(ζ⊗ζ) = 0; the ⊗ over ℤ/4 form sends the generator to 2(ζ⊗ζ) ≠ 0 | §1.11's form is right | none |
| Real Bockstein (§1.11 Check, §8.2 route) | i = 2 constant; i = 1 twisted | Sq¹t = t², bijective 𝔽₂ → 𝔽₂; i = 1: conj(i)/i = −1 ≠ 0 | agrees | none |
| T7 hypothesis in §1.11 (Kummer compatibility) | sequences with x ↦ x⁴ and x ↦ x² | middle-right: x⁴ both ways; left-middle: ζ ↦ ζ² both ways | squares commute | none |
| §1.11 cochain proof | Godement C₂ → C₄ → C₂, ∂z̃ = 2w̃ | D(x̃ₖ(z̃)) = ±x̃ₖ₋₁(2w̃) = incl(±xₖ₋₁(w̃)) | the connecting map gives the identity | none |
| Contract: μ₄^⊗2 constant over ℝ | conjugation on ζ⊗ζ | ζ⁻¹⊗ζ⁻¹ = (−1)²(ζ⊗ζ) | true | none |
| AV-v1 locator of §8.2 | §1.3.3, (1.10), p. 6 | running head 6; square c31, c22, β; "c31 is identically zero"; AV-v1 lines 218–248 | matches | none |
| real-chern-bockstein contract | line 1230 against §1.11 | asks for c₂₂, c₃₁; §1.11 defines both as slant components | half supplied | C01 |
| §8.2 locator form | arXiv v1 p. 6 | no printed line numbers; "line 233" is an extraction line | not resolvable by a reader | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.2 | KTheoryFiniteLocalFields §1.8 | yes, on main and at this head | yes: equivariant cᵢ(ρ) ∈ H²ⁱ_et(Spec A, G; μ_m^⊗i) for commutative A with m invertible, so m = 2, 4 over ℝ | citation kept |
| §8.2 | KTheoryFiniteLocalFields §1.11 | yes, added at this head | yes: A = ℝ, i = 2, k = 3, standard representation of discrete Sp₂ᵣ(ℝ) | replaces the gap |
| Layer 8 Dependencies | KTheoryFiniteLocalFields §§1.8, 1.11 | yes | yes, as above | |
| Layer 8 Dependencies | RepresentationTheory/LieGroups Layer 5 | yes, on main | universal covering groups; the symplectic kernel is the inherited contract | unchanged |
| Layer 8 Dependencies | MetaplecticAutomorphicForms §2.4b | yes, on main | the real metaplectic double cover | unchanged |
| KTheoryFiniteLocalFields §1.11 | SchemeKTheoryOperations §7.3a T2, T7 | yes, on main | T2 gives group hypercohomology classes over commutative A; T7 carries universal classes along morphisms of theories | |
| KTheoryFiniteLocalFields §1.11 | Mathlib `groupHomology.inhomogeneousChains` | yes, at the pin | chains (Fin n → G) →₀ A, trivial ℤ gives C•(G) | |

- Source locators read at the text: 1 of the seeded sample (§8.2, AV-v1 §1.3.3, (1.10), p. 6). The other 14 lie in passages the change neither touches nor affects. The README flags no locator as unverified.
- Library declarations opened at the pins: `groupHomology.inhomogeneousChains` (Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean), `Matrix.symplecticGroup` (Mathlib/LinearAlgebra/SymplecticGroup.lean) and Tau Ceti `IsQuotientCoveringMap.singularCohomologyBockstein_comp_singularCohomologyIsoGroupCohomology_hom` (TauCeti/AlgebraicTopology/Cohomology/GroupCohomology.lean), a group-cohomology Bockstein with no étale slant. No étale Chern class exists at either pin.
- Cross-roadmap citations resolved: 6, all found (table above). No other roadmap, on main or at an open head, states the slant–Bockstein compatibility.
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check. A rerun differs only in the point set aside below.
- Elaboration: one warning, `40:8: declaration uses 'sorry'`. `#check` of `zassenhaus_primary_formula` gives the signature with all binders present. The one-tactic probe (`simp`, `rfl`, `infer_instance`, intro then `simp`) closes nothing. Suggested.lean is unchanged, and its docstring line on real vanishing ("lack the real Chern components and their Bockstein comparison") is still true at the pins.
- Record: 0 headings removed, 9 layers kept under their titles, 0 Lean declarations changed, and no change outside the pull request's own folders. The text of the pull request was read against the folder's change, and no sentence is contradicted.
- Earlier remarks: the previous review's C01 is repaired on main (§4.8 and Layer 4 now cite "GeometricTopology Layer 1.7.2"). Its N01 is not repaired and is carried as N01 above. Its question on the parity in §§2.5, 2.6 and 2.8 lies in untouched text.

Downstream use: §8.2, real full mod-two vanishing (named under Downstream consumers), 5 clauses: discrete Sp₂ᵣ(ℝ), r ≥ 1 → Mathlib `Matrix.symplecticGroup`; H₃(G;𝔽₂) and β_G → Mathlib group homology and KTheoryFiniteLocalFields §1.11; c₃₁ and c₂₂ → KTheoryFiniteLocalFields §1.8 (the class) and §1.11 (the slant); Bockstein identity → KTheoryFiniteLocalFields §1.11; vanishing Bockstein of c₂₂ → §8.1, which rests on the inherited contracts of C01.

Overlap check: the three closest-roadmap lists are empty. Read KTheoryFiniteLocalFields (§§1.8, 1.11, downstream consumers) and SchemeKTheoryOperations (§7.3a, T2, T4, T7). The slant–Bockstein compatibility has one owner, KTheoryFiniteLocalFields §1.11: T4's Bockstein compatibility is about K-groups with coefficients, not group homology. This roadmap owns only the real application, §8.2. Two tree-wide open pull requests also change this roadmap. Both merge cleanly with this one, and the merge order puts this one first.

Source independence: changed passages only: 3 passages (the §1.11 paragraph of the supplier contracts, §8.2's Needs line and Layer 8's Dependencies) compared with AV-v1 at §1.3.3, (1.10), p. 6. None shares wording beyond notation (c₃₁, c₂₂, β). Largest share AV-v1, 67 of 70 locators. Arrangement not compared: the change adds, removes or reorders no layer.

Research link: §8.2 is the vanishing of the real degree-three Chern component by which Abdurrahman–Venkatesh (Inventiones 2025, arXiv v1 §1.3.3) read the positivity of central values of symplectic L-functions algebraically. The roadmap formalizes the topological half of that paper. This rests on the README and on AV-v1 p. 6.

## Not verifiable

- The source's own references for the Bockstein compatibility (its [53, IV.3.1] and [63, Prop. 2.8]) were not read. §1.11 proves the identity by its own cochain argument, and that argument was checked instead.
- The computed instances use H*_et of Spec ℝ with a trivial G-action as H*(G × Gal(ℂ/ℝ); 𝔽₂), as §1.11's own Check does. The supplier of that identification was not traced.

Automatic checks set aside as false positives: rerun on this head with the command given for reruns, the check for changes outside the folder reports the consumer citations added to CohomologyOfGroups and RefinedTraceMethodsPartII as changes that are not supplier additions. Both folders belong to this pull request and have reviews of their own.

## Source issues

- none

## For the human reviewers

- none
