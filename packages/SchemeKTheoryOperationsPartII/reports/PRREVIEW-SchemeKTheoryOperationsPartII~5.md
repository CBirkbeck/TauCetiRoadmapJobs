# Review of SchemeKTheoryOperationsPartII (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `88b1f7a`. The change replaces the declared gap for proper formal direct images by citations of AdicSpacesPartIII §F0.10, in the proof route and *Needs:* line of §4.7, in Layer 4's Dependencies and in the AdicSpacesPartIII supplier contracts. I read §F0.10 again at this head (since the previous review only its suggested names changed from code font to italics): it states coherence of the higher direct images, the inverse-limit comparison and the Mittag-Leffler clause for a proper morphism of locally noetherian formal schemes, which covers the noetherian case §4.7 uses, and its locators EGA III₁ (3.4.2)–(3.4.4), pp. 119–120, are right. There is no finding. Two small corrections and three format notes remain from the previous review, none blocking; four of the five concern untouched text. Two points about ZHANG21 are left for the human reviewers.

## C01 — Untouched text: README §§0.2, 0.3 and 4.1 — the pinned Tau Ceti proves much of these items, and the README does not name the declarations

A reader who uses the README as a record cannot tell that these items are largely done, and an implementer may start them again. At the pin, under `TauCeti/AlgebraicGeometry/FormalScheme/`:

- `Dimension.lean`: `TauCeti.FormalScheme.dim`, `TauCeti.FormalScheme.dim_ofSpf`, `TauCeti.FormalScheme.HasPureDim`;
- `Codimension.lean`: `TauCeti.FormalScheme.localCodim`, `TauCeti.FormalScheme.codim`;
- `Regular.lean`: `TauCeti.FormalScheme.IsRegular`, `TauCeti.FormalScheme.IsCohenMacaulay`, `TauCeti.FormalScheme.isRegular_ofSpf_iff`, `TauCeti.FormalScheme.isCohenMacaulay_ofSpf_iff`;
- `SchemeOverSpf/Basic.lean` and `SchemeOverSpf/Cohomology.lean`: `TauCeti.FormalScheme.exists_ofScheme_map_comp_specQuotientι_pow_eq`, `TauCeti.FormalScheme.isProper_toSpec_ofScheme_map_comp_specQuotientι_iff`, `TauCeti.FormalScheme.isFiniteLength_cohomology_of_isProper`.

A separate pull request could add an `*In Tau Ceti:*` line naming these after each of the three statements, keeping the statements.

## C02 — Untouched text: the module docstring of Suggested.lean says the pins lack non-affine formal schemes and formal morphisms, but the pinned Tau Ceti has both

The Layer 0 bullet says the codimension comparison "lacks non-affine formal schemes and closed immersions of formal schemes", and the last bullet lists "formal morphisms" among what the Layer 4 pushforward lacks. A reader is given the wrong reason. At the pin `TauCeti.FormalScheme` is a category of glued formal schemes, with the dimension, codimension, regular and Cohen–Macaulay notions of C01. Closed immersions of formal schemes and coherent higher direct images are still absent (the only `IsClosedImmersion` in that directory is the scheme one). A separate pull request could name only the carriers that are still missing, and decide whether the Layer 0 comparison is now statable.

## N01 — The new contract sentence on §F0.10 (line 793) keeps "EGA-III1 lines 4471–4507" beside the printed locator

A reader holding EGA III₁ cannot use a line number of a text extraction; "(EGA-III1 (3.4.2)–(3.4.4), pp. 119–120)" alone is enough.

## N02 — Scope and ownership (line 763) names AdicSpacesPartIII §§F0.1–F0.8 as what that roadmap owns and omits §F0.10

§F0.10 now owns the higher direct images that §4.7 uses; one clause would bring the paragraph in line with the supplier contracts.

## N03 — Untouched text: the README carries extraction-line locators throughout (about a hundred, for example in the Conventions and in the References)

The printed theorem, tag or page beside each is enough.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AdicSpacesPartIII §F0.10 (i)–(iii), cited by §4.7 | p-adic completion of P¹ over Spf ℤ_p, F = O(−2) | H⁰ = 0; H¹ = lim ℤ/p^{k+1} = ℤ_p, finite; Euler class 0 − 1 = −1 = deg + 1 = −2 + 1 | agrees | none |
| Properness in §F0.10 and §4.7 | Spf ℤ_p⟨T⟩ → Spf ℤ_p; Spf k⟦t⟧ → Spec k | H⁰ = ℤ_p⟨T⟩, resp. k⟦t⟧, not finite; first not proper, second not adic: both excluded | hypothesis needed and present | none |
| §F0.10 (ii), degree 0 | identity of Spf ℤ_p⟦t⟧, F = O | R⁰ = ℤ_p⟦t⟧ = lim ℤ_p⟦t⟧/(p,t)^{k+1}; transitions surjective, ML holds | agrees | none |
| Contract sentence (line 793) against §F0.10 | reductions, ML clause, hypotheses | F/(I𝒪_{X′})ⁿ⁺¹F = F/𝒥^{k+1}F with 𝒥 = f^*(𝒦)O_X; ML on noetherian target opens = last clause of (ii) | identical | none |
| §4.7 Čech bound (proof route) | p-adic P¹, two affine formal opens | overlap Spf ℤ_p⟨T,T⁻¹⟩ affine; vanishing in degrees ≥ 2; H¹(O(−2)) = ℤ_p ≠ 0, H² = 0 | bound 2 sharp | none |
| §4.7 finite flat degree Check | Spf ℤ_p⟦s⟧ → Spf ℤ_p⟦t⟧, t ↦ s², a = [𝔽_p] | p_*O free of rank 2; Lp*a = 𝔽_p[s]/(s²), length 2 = d·deg a = 2·1 | agrees | none |
| §4.7 degenerate cases | X′ = ∅; p = identity | K′₀(∅) = 0, p_* = 0; identity: R⁰ = F, Rᵠ = 0 for q > 0, p_* = id | agrees | none |
| Affine acyclicity (line 791, changed) | B = k⟦t⟧, M = B/(t²) | H⁰ = M, length 2; H¹ = completion of 0 = 0; uses F0.6 only, not F0.10, as the sentence says | agrees | none |
| §§0.2, 0.3, 4.1 against the pin (C01) | Spf ℤ_p⟦t⟧; V(t); Spec ℤ/p³ → Spf ℤ_p | dim 2 both sides; codim 2 − 1 = 1; regular both sides; factors at n = 3 | agrees | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.7 | AdicSpacesPartIII §F0.10 | yes, at this head (added by this pull request) | yes: (i) coherence; (ii) limit comparison, ML over noetherian opens | locally noetherian, proper: covers §4.7 |
| §4.7 | AdicSpacesPartIII §F0.4 | yes | yes: finite type with proper reduction | unchanged entry |
| §4.7 | AdicSpacesPartIII §§F0.1–F0.8 | yes | yes: formal schemes, coherent modules, coherent pullback | unchanged entry |
| §4.7 | AdicSpacesPartIII §F0.6 (*formal-direct-image-comparison*, *associated-formal-module*, *affine-coherent-equivalence*) | yes | yes: completion comparison at the identity of Spec B | unchanged entry |
| §4.7 | SchemeAndStackFoundations §§2.2, 2.6 | yes | yes: Leray acyclic covers; affine acyclicity | unchanged entry |
| §4.7 | SchemeKTheoryOperations §§2.2, 6.1 | yes | yes: pullback on G₀; support products | unchanged entry |
| §4.7 | EnhancedDerivedSheaves §§0.4, E1.4 | yes, at this head (headings unchanged; this pull request's edits there lie elsewhere) | yes: projection transformation; derived tensor, pullback, pushforward | unchanged entry |
| Layer 4 Dependencies | AdicSpacesPartIII §§F0.2–F0.4, F0.6, F0.10; SchemeAndStackFoundations §3.3; JacobianChallenge Layer C; SchemeKTheoryOperations §§2.3–2.4 | yes | yes, for §§4.1, 4.4, 4.6, 4.7 | only the F0.10 item is new |

- Source locators checked against the text: 3 (EGA-III1 (3.4.2) p. 119, (3.4.3) and (3.4.4) p. 120; EGA-III1 lines 4471–4507, printed heads 119 and 120 at lines 4440 and 4479). The 15 seeded targets lie in untouched text the change does not affect; §4.7's own source lines are unchanged.
- Library declarations opened at the pin: 12 Tau Ceti declarations in six files under `TauCeti/AlgebraicGeometry/FormalScheme/`; the pin is the merge base's.
- Cross-roadmap citations resolved: 14 (table above). Dependency check output: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing, so there is no signature to compare and nothing to probe with one tactic.
- Automatic checks: all passed. No gap token and no "must provide" remains in the folder.
- Record: the README at the merge base and at the head have the same 5 layers; no heading, item or Lean declaration removed.
- Previous review (at bcc3230): accepted, no finding to re-check; the folder is unchanged since, and its two small corrections and three format notes are repeated above. No open pull request's head conflicts with this one in this folder.
- Pull-request text: the title and the row "AdicSpacesPartIII … SchemeKTheoryOperationsPartII (§F0.10)" agree with the folder's change; nothing is removed or renumbered here.

Overlap check: read SchemeKTheoryOperations, AdicSpacesPartIII, DeformationAndDerivedPatchingAlgebra (the results list is empty); higher direct images of proper formal morphisms are owned by AdicSpacesPartIII §F0.10 and cited here; scheme K-theory by SchemeKTheoryOperations; nothing shared with the third.

Source independence: 2 passages compared with 1 source (changed passages only; EGA-III1 (3.4.2)–(3.4.4), French), none shared beyond notation; largest share ZHANG21, 34 of 95 locators, text not readable; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2–4 are the supported K-theory of formal schemes and the derived intersection numbers used by W. Zhang (2021, Appendix B) for the arithmetic fundamental lemma and by C. Li and W. Zhang (2022) for the Kudla–Rapoport conjecture; this rests on the README's Summary and References.

## Not verifiable

- None for the changed passages. ZHANG21 has no readable text (settled as uncertified); the changed passages do not cite it.

Automatic checks set aside as false positives: the step that prints the elaborated signatures of the Lean file took the words "structure sheaf" in the module docstring of `Suggested.lean` for a declaration named `sheaf` and reported an unknown identifier, although the file declares nothing and elaborates cleanly.

## Source issues

- none

## For the human reviewers

- **Licence.** The References entry for ZHANG21 (README line 817, untouched text) links an Annals PDF on archive.ymsc.tsinghua.edu.cn, a host I could not classify; the manifest records ZHANG21 as uncertified.
- **Not tested.** ZHANG21 has the largest share of the locators (34 of 95) and no readable text, so wording and arrangement were not compared with it; the changed passages do not cite it.
