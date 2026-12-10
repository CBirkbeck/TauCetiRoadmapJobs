# Review of SchemeKTheoryOperationsPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `88b1f7a`. In the README, the change replaces the declared gap for proper formal direct images with citations of the new AdicSpacesPartIII §F0.10. The citations sit in the proof route and *Needs:* line of §4.7, in Layer 4's Dependencies and in the AdicSpacesPartIII supplier contracts. §F0.10 exists at this head. Its hypothesis, a proper morphism of locally noetherian formal schemes, covers the noetherian case of §4.7. It states the coherence, inverse-limit and Mittag-Leffler clauses that §4.7 and the contract use, and I confirmed its source, EGA III₁ (3.4.2)–(3.4.4), pp. 119–120, in the text. There is no finding. There are two small corrections, both about untouched text: the Tau Ceti pin, bumped after this roadmap merged, now proves parts of §§0.2, 0.3 and 4.1, and some reasons in the Lean docstring are out of date. There are also three format notes. Two questions about ZHANG21, carried over from earlier reviews, are left for the human reviewers.

## C01 — Untouched text: README §§0.2, 0.3 and 4.1 — the pinned Tau Ceti now proves much of these items, and the README does not name the declarations

Someone reading the README as a record cannot tell that these items are done, and an implementer may start them again. The pin, bumped after this roadmap merged, has the following declarations:

- In `TauCeti/AlgebraicGeometry/FormalScheme/Dimension.lean`: `TauCeti.FormalScheme.dim`, `TauCeti.FormalScheme.dim_ofSpf` (dim Spf A = dim A) and `TauCeti.FormalScheme.HasPureDim`.
- In `Codimension.lean`: `TauCeti.FormalScheme.localCodim` (the difference of stalk dimensions, for any morphism, with truncated subtraction) and `TauCeti.FormalScheme.codim` (the infimum, ⊤ when empty).
- In `Regular.lean`: `TauCeti.FormalScheme.IsRegular`, `TauCeti.FormalScheme.IsCohenMacaulay`, `TauCeti.FormalScheme.isRegular_ofSpf_iff` and `TauCeti.FormalScheme.isCohenMacaulay_ofSpf_iff`.
- In `SchemeOverSpf/Basic.lean` and `SchemeOverSpf/Cohomology.lean`: `TauCeti.FormalScheme.exists_ofScheme_map_comp_specQuotientι_pow_eq` (a quasi-compact scheme over Spf A factors through Spec(A/Iⁿ) for some n ≥ 1), `TauCeti.FormalScheme.isProper_toSpec_ofScheme_map_comp_specQuotientι_iff` (properness does not depend on the thickening) and `TauCeti.FormalScheme.isFiniteLength_cohomology_of_isProper` (finite length when A/I is Artinian).

A separate pull request could add an `*In Tau Ceti:*` line naming these declarations after each of the three statements, and keep the statements.

## C02 — Untouched text: the module docstring of Suggested.lean says the pins lack non-affine formal schemes and formal morphisms, but the pinned Tau Ceti now has both

Line 13 says that the Layer 0 codimension comparison "lacks non-affine formal schemes and closed immersions of formal schemes". Lines 39–40 list "formal morphisms" among the carriers that the Layer 4 pushforward lacks. A reader is told the wrong reason why these results are not stated. At the pin, `TauCeti.FormalScheme` in `TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean` is a locally ringed space covered by open formal spectra, with gluing in `Gluing.lean`. Its category of morphisms exists, and so do the formal dimension, codimension and Cohen–Macaulay notions of C01. Closed immersions of formal schemes and coherent higher direct images are still missing: neither Tau Ceti nor Mathlib has a formal `IsClosedImmersion`. A separate pull request could name only the carriers that are still missing, and decide whether the Layer 0 comparison can now be stated.

## N01 — The new contract sentence on §F0.10 (line 793) keeps a locator into a text extraction, "EGA-III1 lines 4471–4507", beside the printed one

A reader holding EGA III₁ cannot use the extraction locator. "(EGA-III1 (3.4.2)–(3.4.4), pp. 119–120)" alone is enough.

## N02 — Scope and ownership (line 763) gives AdicSpacesPartIII §§F0.1–F0.8 as what that roadmap owns, and does not mention §F0.10

§F0.10 now owns the higher direct images of proper formal morphisms that §4.7 uses. One clause would bring this paragraph in line with the supplier contracts.

## N03 — Untouched text: the README uses extraction-line locators throughout (95 of them, for example in the Conventions, line 19, and in the References, lines 817–821)

The printed theorem, tag or page given beside each one is enough.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AdicSpacesPartIII §F0.10 (i)–(iii), cited by §4.7 and line 793 | p-adic completion of P¹_{ℤ_p} → Spf ℤ_p, F = O(−2) | H⁰ = 0; H¹ = lim ℤ/p^{k+1} = ℤ_p, finite; Euler class 0 − 1 = −1 = χ(P¹, O(−2)) = −2 + 1 | agrees | none |
| Properness hypothesis of §F0.10 and §4.7 | Spf ℤ_p⟨T⟩ → Spf ℤ_p; Spf k⟦t⟧ → Spec k | H⁰ = ℤ_p⟨T⟩, resp. k⟦t⟧: not finite; the first is not proper, the second not adic; both excluded | hypothesis needed and present | none |
| §F0.10 (ii) in degree 0 | identity of Spf ℤ_p⟦t⟧, F = O | R⁰ = ℤ_p⟦t⟧; lim ℤ_p⟦t⟧/(p,t)^{k+1} = ℤ_p⟦t⟧; transitions surjective, so ML holds | agrees | none |
| Line 793 contract against §F0.10 | reductions, ML clause, hypotheses | F/(I𝒪_{X′})ⁿ⁺¹F equals F/𝒥^{k+1}F with 𝒥 = f^*(𝒦)O_X; ML over noetherian target opens is the last clause of (ii); "adic proper finite type" is §F0.4 properness | identical | none |
| §4.7 Čech bound (proof route) | p-adic P¹ over Spf ℤ_p, two affine formal opens | intersection Spf ℤ_p⟨T,T⁻¹⟩ is affine; Čech zero in degrees ≥ 2; H¹(O(−2)) = ℤ_p ≠ 0, H² = 0 | bound 2 attained | none |
| §4.7 finite flat degree Check | Spf ℤ_p⟦s⟧ → Spf ℤ_p⟦t⟧, t ↦ s², a = [𝔽_p] | p_*O = ℤ_p⟦t⟧ ⊕ sℤ_p⟦t⟧, rank 2; Lp*a = 𝔽_p[s]/(s²), length 2; d·deg a = 2·1 = 2 | agrees | none |
| §4.7 degenerate cases | X′ = ∅; p = identity | K′₀(∅) = 0 so p_* = 0; identity: R⁰ = F, Rᵠ = 0 for q > 0, p_* = id = Lp* | agrees | none |
| Affine acyclicity (line 791, changed) | B = k⟦t⟧, M = B/(t²), identity of Spec B along V(t) | M is already t-adically complete: H⁰ = M, length 2; H¹ = completion of 0 = 0 | agrees | none |
| §0.2 against `dim_ofSpf`, `localCodim` (C01) | Spf ℤ_p⟦t⟧; V(t) → Spf ℤ_p⟦t⟧ | dim 2 on both sides; codimension 2 − 1 = 1 (README) = height 2 − height 1 (Tau Ceti) | agrees | C01 |
| §0.3 against `isRegular_ofSpf_iff` (C01) | Spf ℤ_p⟦t⟧; Spf k⟦x,y⟧/(xy) | regular on both sides; node not regular on both sides | agrees | C01 |
| §4.1 against the factorisation and finite-length theorems (C01) | Spec ℤ/p³ → Spf ℤ_p; P¹_{𝔽_p} → Spf ℤ_p | factors at n = 3 on both sides; H⁰(P¹_{𝔽_p}, O) = 𝔽_p, length 1, finite on both sides | agrees | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.7 | AdicSpacesPartIII §F0.10 | yes, at this head (README line 3040, added by this pull request) | yes: (i) coherence of Rᵠf_*F; (ii) limit comparison, ML over noetherian opens | "proper, locally noetherian" covers §4.7's noetherian X, X′ |
| §4.7 | AdicSpacesPartIII §F0.4 | yes (line 1353; *proper-formal-morphism* at line 1543) | yes: finite type with proper reduction | unchanged entry |
| §4.7 | AdicSpacesPartIII §§F0.1–F0.8 | yes (lines 231–2936) | yes: formal schemes, coherent modules, coherent pullback | unchanged entry |
| §4.7 | AdicSpacesPartIII §F0.6 (*formal-direct-image-comparison*, *associated-formal-module*, *affine-coherent-equivalence*) | yes (lines 2289, 2008, 2066) | yes: the identity of Spec B along V(J) gives H^q(Spf B, M^Δ) as the completion of H^q(Spec B, M~) | unchanged entry |
| §4.7 | SchemeAndStackFoundations §2.2 | yes (line 4473) | yes: Leray's acyclicity theorem for a covering | unchanged entry |
| §4.7 | SchemeAndStackFoundations §2.6 | yes (line 4646) | yes: affine acyclicity of quasi-coherent cohomology | unchanged entry |
| §4.7 | SchemeKTheoryOperations §2.2 | yes (line 464) | yes: derived and flat pullback on G₀ | unchanged entry |
| §4.7 | SchemeKTheoryOperations §6.1 | yes (line 1992) | yes: support products, pullback compatibility | unchanged entry |
| §4.7 | EnhancedDerivedSheaves §0.4 | yes (line 450; this pull request only appends to that README) | yes: projection transformation from unit and counit | unchanged entry |
| §4.7 | EnhancedDerivedSheaves §E1.4 | yes (line 550) | yes: derived tensor, pullback, pushforward | unchanged entry |
| Layer 4 Dependencies | SchemeAndStackFoundations §3.3; JacobianChallenge Layer C; SchemeKTheoryOperations §§2.3–2.4 | yes (lines 6281; 425; 526, 586) | yes, for §§4.1, 4.4, 4.6 | unchanged entries of the changed line |

- Source locators checked against the text: 3 (EGA-III1 (3.4.2) p. 119, (3.4.3) p. 120, (3.4.4) p. 120; EGA-III1 lines 4471–4507, printed heads 119 and 120 at lines 4440 and 4479). The 15 seeded sample targets all lie in untouched text that the change does not affect, so they were not checked again.
- Library declarations opened at the pin: 12 Tau Ceti declarations in six files under `TauCeti/AlgebraicGeometry/FormalScheme/`, plus `TauCeti.FormalScheme` itself. No formal `IsClosedImmersion` exists. This pull request does not change the pin: `lake-manifest.json` is identical to the merge base.
- Cross-roadmap citations resolved: 13 (table above). Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file has zero declarations, so the `#check` signature comparison and the one-tactic probes have nothing to test.
- Automatic checks: every check passed in the worker's run. My rerun of the full gate flagged only other folders that belong to this pull request; the AdicSpacesPartIII addition was not flagged.
- Record: the merge-base README and the head have the same 5 layers, with no heading removed or retitled and no item removed. No gap token remains in the folder.
- Previous review (of the pull request that added this roadmap): accepted, with no open findings, so there was nothing to re-check. #4172 edits lines 68, 138, 149, 539, 616 and 789 of this README, none of them lines this change touches, and the description states the order between the two.
- Pull-request text: the title, the prose and the merge-order paragraph agree with the folder change: §F0.10 closes this roadmap's gap, nothing is removed, and §F0.10 belongs to an existing supplier.

Overlap check: read SchemeKTheoryOperations, AdicSpacesPartIII and DeformationAndDerivedPatchingAlgebra (the results-based list is empty). Coherence of the higher direct images of proper formal morphisms is owned by AdicSpacesPartIII §F0.10 and cited here. Ordinary scheme K-theory is owned by SchemeKTheoryOperations. Nothing is shared with DeformationAndDerivedPatchingAlgebra. AInfCohomology's finiteness theorem for proper formal schemes over O_C is non-noetherian and a different statement.

Source independence: 2 changed passages compared with 1 source (EGA-III1 (3.4.2)–(3.4.4), French original); no wording shared beyond notation (changed passages only). Largest share: ZHANG21, 34 of 95 locators. Contents not compared, because no layer was added, removed or reordered.

Research link: Layers 2–4 are the supported K-theory of formal schemes and the derived intersection numbers that W. Zhang uses for the arithmetic fundamental lemma (Annals 2021, Appendix B) and that C. Li and W. Zhang use for the Kudla–Rapoport conjecture (JAMS 2022, §1.8). This rests on the README's Summary and References.

## Not verifiable

- None for the changed passages. ZHANG21 has no readable text (its manifest entry is settled as uncertified), but the changed passages do not cite it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder other than supplier additions flagged ten other roadmap folders of this pull request; this pull request adds or revises those roadmaps in their own right, each has a review of its own, so they are not stray edits made on behalf of this roadmap. Separately, the step that prints the elaborated signatures of the Lean file took the words "structure sheaf" in the module docstring of `Suggested.lean` (line 15) for a declaration named `sheaf`, and reported an unknown identifier, although the file declares nothing and elaborates cleanly.

## Source issues

- none

## For the human reviewers

- **Licence.** README line 817, untouched text, links ZHANG21 to an Annals PDF on archive.ymsc.tsinghua.edu.cn. The manifest now records ZHANG21 as uncertified. Whether that link may stay is a human decision.
- **Not tested.** ZHANG21 has the largest share of locators (34 of 95) and no readable text here, so no wording or arrangement comparison against it was made. The changed passages do not cite it.
