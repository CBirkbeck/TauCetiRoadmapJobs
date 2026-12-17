# Review of SmoothRepresentationsOfLocalGroupsPartII (pull request #5317 at 3c6d6ec)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of 50 changed lines since `685601b`. All of them come from merging `main`, which renamed the section ids in 25 *Needs:* lines; this pull request's own change to the folder is what the previous review read (§4.10 and its three list entries, 27 insertions and 2 deletions against `main`). Every renamed citation resolves to the section it named before, the description still agrees with the head in what it says about this folder, and the dependency check and the elaboration are clean. There is no finding and no small correction; one format note is carried from the previous review, and nothing is left for a human to decide.

## N01 — Untouched text: README.md §5.17, line 1207

The line "Numbering of Conventions." is a fragment that says nothing. Complete the sentence or delete it, in a separate pull request.

## Previous findings

The previous report (of `685601b`) had no finding and no small correction. Its format note:

- N01 — not repaired: line 1207 still reads "Numbering of Conventions." alone; untouched text, carried as N01 above.

## Verified sound

The diff changes no statement, only section ids inside 25 *Needs:* lines; the rows are for statements the changed lines cite.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| LieHighestWeightPartII §5.2, half-integrality test (cited by the changed *Needs:* of 5.17, line 1213) | sl₂, ν(α) = ½, so ν(ω) = ¼; λ = ω and λ = 2ω | λ = ω: weights ±ω, ν = ±¼, not in ½ℤ, and ν(λ) = ¼ not in ½ℤ. λ = 2ω: weights 2ω, 0, −2ω, ν = ½, 0, −½, and ν(λ) = ½ | both sides agree in each case | — |
| 5.17, PGL₂ example beside that line | ⟨ω₁^∨, ½ω₁⟩ for the standard representation of SL₂(ℂ) | ½ · ½ = ¼, the "classical" value the route names | true | — |
| LieHighestWeightPartII §5.4, positive real part (cited by the changed *Needs:* of 5.1, line 967) | T = ℂ^×, s = −2; s = i | s = −2: r = 2, u = −1, χ(r) = 2 = abs(χ(s)). s = i: r = 1, u = i | unique factorisation in each case | — |
| 4.10(ii), last Check (the pull request's own unit, unchanged) | GL₂(ℚ_p), N = U ≅ ℚ_p, χ trivial on ℤ_p and nontrivial on p⁻¹ℤ_p | Λ(1_(p⁻¹ℤ_p)) = integral of a nontrivial character over a compact group = 0; Λ(1_(ℤ_p)) = vol(ℤ_p) > 0 | true | — |
| Renaming of ids, all 25 lines | old id against the heading at the supplier on `main` | M0 = "Layer 3: M0", M0a = "Layer 2: M0a" (NoncompactQuantumSymmetry); C2 = "Layer 2", units 2.1–2.10 tagged C2.x (CStarAlgebras); N5 = Layer 5, N2 = Layer 2 (LieHighestWeightPartII, former-numbering table); SRU.4.9, 5.20, 6.2, 4.4 = this README's §4.9, §5.20, §6.2, §4.4 | same targets as before | — |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `685601b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.7 | NoncompactQuantumSymmetry Layer 3 | yes, "Layer 3: M0 — Smooth vectors, compact types and semisimple representation bridges" | yes: the bounded unitary Schur lemma and compact isotypic spaces are in that layer | renamed, formerly M0 |
| 1.6 | OperatorAlgebraDynamics D1–D2, integrated-L¹ GNS contract | yes, headings "D1. Covariant representations and full crossed products" and "D2. Regular representations, reduced products, and amenability" | the layers, yes (integrated forms, the full group C*-algebra); the contract is this README's own contract paragraph on `main` | citation not changed; contract text not touched by this pull request |
| 1.6 | NoncompactQuantumSymmetry Layer 3 | yes, as for 0.7 | yes | renamed, formerly M0 |
| 1.10 | NoncompactQuantumSymmetry Layer 2 and the finite-product Fell-dual contract | yes, "Layer 2: M0a — Separable GCR and factor-type-I comparison" | the layer, yes; the contract is the README's own contract paragraph on `main` | renamed, formerly M0a; contract text not touched |
| 2.6 | SmoothRepresentationsOfLocalGroups SR.3a / uniform-admissibility; SR.1 / hecke-module-equivalence | yes: the labelled units *uniform-admissibility* in SR.3a.2 and *hecke-module-equivalence* in SR.1.3 | yes: the constant c(G, K) bounding K-invariants, and smooth representations as nondegenerate Hecke modules | citations not changed |
| 2.6 | CStarAlgebras Layer 2, polynomial-identity contract | yes, "Layer 2: irreducible representations, primitive ideals and the bidual" | the layer, yes; the contract is the README's own contract paragraph on `main` | renamed, formerly C2; contract text not touched |
| 3.3 | SmoothRepresentationsOfLocalGroups SR.3a / uniform-admissibility | yes, as for 2.6 | yes | citation not changed |
| 3.3 | CStarAlgebras Layer 2, bounded-trace contract | yes, as for 2.6 | the layer, yes; the contract is the README's own contract paragraph on `main` | renamed, formerly C2 |
| 3.4 | SmoothRepresentationsOfLocalGroups SR.3; SR.3 / cuspidal-support, unramified-characters, bernstein-components, finite-type-corners; SR.3.3, tempered-local-topology contract | yes: "Layer SR.3: admissible complex representations"; the four labelled units in SR.3.1 and SR.3.2; heading "SR.3.3 Tempered representations and the conditional Langlands classification" | the four units, yes; the tempered-local-topology contract is the README's own contract paragraph on `main` | citations not changed |
| 3.4 | CStarAlgebras Layer 2, bounded-trace contract | yes, as for 2.6 | as for 3.3 | renamed, formerly C2 |
| 4.1 | ReductiveGroups / Layer 7-structure-theory | yes, "Layer 7: structure theory" (7.1 Borel subgroups and tori, 7.2 root datum and Weyl group, 7.3 parabolics, 7.4 Bruhat decomposition) | yes | citation not changed |
| 4.1 | SmoothRepresentationsOfLocalGroups SR.1 / iwahori-matsumoto | yes, the labelled unit *iwahori-matsumoto* in SR.1.5 | yes: the presentation of the Iwahori–Hecke algebra | citation not changed |
| 4.1 | ReductiveGroupsPartII RG2.3 / reductive-quotient-of-special-fibre; RG2.3 / hyperspecial-vertices | yes, both labelled units in RG2.3.3 | yes | citations not changed |
| 4.4 | SmoothRepresentationsOfLocalGroups SR.2 / principal-series-jacquet, parabolic-induction, first-adjointness; SR.3 / steinberg, finite-length | yes: the three labelled units in SR.2.2, *steinberg* in SR.3.4, *finite-length* in SR.3.1 | yes | citations not changed; the changed item is the self-citation §4.9 |
| 4.5 | ReductiveGroupsPartII RG2.4 / cartan-decomposition | yes, the labelled unit *cartan-decomposition* in RG2.4.4 | yes: G = K·(translations)·K for K the parahoric of a special point | citation not changed |
| 4.5 | ReductiveGroups / Layer 7-structure-theory | yes, as for 4.1 | yes | citation not changed |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.4 / spherical-parameter, satake-isomorphism, torus-character-dictionary; SR.2 / parabolic-induction, induced-invariants | yes: the three labelled units in SR.4.1 and SR.4.2, *parabolic-induction* in SR.2.2, *induced-invariants* in SR.2.1 | yes | citations not changed |
| 5.1 | ReductiveGroupsPartII RG2.5 / langlands-dual-group; RG2.4 / iwasawa-decomposition | yes: *langlands-dual-group* in RG2.5.1, *iwasawa-decomposition* in RG2.4.4 | yes | citations not changed |
| 5.1 | LieHighestWeightPartII §5.4 positive-real-part | yes, "5.4 Positive real part" | yes: the factorisation s = r(s)u(s) on a complex torus | renamed, formerly N5 |
| 5.4 | SmoothRepresentationsOfLocalGroups SR.2 / principal-series-jacquet; SR.1 / iwahori-matsumoto | yes, as for 4.4 and 4.1 | yes | citations not changed; the changed item is the self-citation §5.20 |
| 5.4 | ReductiveGroupsPartII RG2.5 / langlands-dual-group | yes, as for 5.1 | yes | citation not changed |
| 5.9 | SmoothRepresentationsOfLocalGroups SR.2 / principal-series-jacquet; SR.2 / casselman-pairing | yes: *principal-series-jacquet* in SR.2.2, *casselman-pairing* in SR.2.3 | yes | citations not changed |
| 5.10 | SmoothRepresentationsOfLocalGroups SR.3 / borel-casselman-block; SR.1 / iwahori-matsumoto, bernstein-presentation | yes: *borel-casselman-block* in SR.3.4, the other two in SR.1.5 | yes | citations not changed |
| 5.11 | AutomorphicSpectralTheory §7.0b | yes, "7.0b Local matching and twisted character transfer", which holds the unit "Unitary induction classification" | yes: the GLₙ unitary induction classification at finite places with the blocks u(δ,k); that unit is stated for characteristic zero, as this README's contract paragraph says | citation not changed |
| 5.17 | LieHighestWeightPartII §5.2 (highest-weight half-integrality) | yes, "5.2 The highest-weight half-integrality test" | yes: ν(μ) ∈ ½ℤ for all weights iff ν(λ) ∈ ½ℤ, no dominance of ν | renamed, formerly N5 |
| 5.17 | RepresentationTheory/LieHighestWeight (LieHighestWeight) / Layer 4-the-classification-of-finite-dimensional-irreducibles | resolved by that README's table of former layer numbering: row "Layer 4: classification of finite-dimensional irreducibles" | yes: the row names Tau Ceti's existence and uniqueness of the dominant integral highest weight | citation not changed |
| 5.20 | SmoothRepresentationsOfLocalGroups SR.1.5 and SR.3.4; SR.1 / iwahori-matsumoto; Layer SR.1 / bernstein-presentation; Layer SR.2 / whittaker-functionals, compact-induction, geometric-lemma; §SR.3.4 / borel-casselman-block, iwahori-components | yes: headings "SR.1.5 Presentations of the Iwahori–Hecke algebra" and "SR.3.4 The split Iwahori block and nonsplit components", and all seven labelled units in the layers named | yes, as before | the roadmap's name was added before ids that already stood there |
| 5.20 | ReductiveGroupsPartII RG2.5; RG2.3 / hyperspecial-vertices; Layer RG2.3 / reductive-quotient-of-special-fibre; Layer RG2.4 / iwasawa-decomposition | yes: "Layer RG2.5: integral dual data" and the three labelled units; RG2.4.4 is "Cartan and Iwasawa decompositions" | yes, as before | name added before existing ids |
| 5.20 | ReductiveGroups Layer 7 | yes, as for 4.1 | yes | citation not changed |
| 5.20 | RepresentationTheory/LieHighestWeight (LieHighestWeight) weight spaces | resolved by the former-numbering row "Layer 2: weights and integrality" | yes: the row names Mathlib's weight spaces and their decomposition | citation not changed; it names no section |
| 5.21 | RepresentationTheory/LieHighestWeight (LieHighestWeight) Layers 1–2 for the fixed root pairing | resolved by the former-numbering rows "Layer 1: Cartan subalgebras and roots" and "Layer 2: weights and integrality" | yes: the root system of a Killing Lie algebra and the integral weight lattice | citation not changed; the changed item is the self-citation §5.20 |
| 6.2 | SmoothRepresentationsOfLocalGroups SR.3 | yes, "Layer SR.3: admissible complex representations" | yes, as before | citation not changed; the changed item is the self-citation §5.20 |
| 7.1 | SmoothRepresentationsOfLocalGroups SR.2 / parabolic-induction, jacquet-module, jacquet-lemma, jacquet-invariants, geometric-lemma; SR.3 / finite-length, cuspidal-support, steinberg; SR.5 / highest-derivative-adapter | yes: the five labelled units in SR.2.2 and SR.2.3, the three in SR.3.1 and SR.3.4, and *highest-derivative-adapter* in SR.5.3 | yes | citations not changed; the changed item is the self-citation §4.4 |
| 7.10 | RepresentationTheory/LieHighestWeight (LieHighestWeight) / Layer 0-sl₂-representation-theory-the-engine | resolved by the former-numbering row "Layer 0: `sl₂` representation theory" | yes: integer spectrum, classification and weight strings of sl₂-modules, by Tau Ceti declarations | citation not changed |
| 7.10 | LieHighestWeightPartII Layer 2; N0, triple-centralizer contract | yes: "Layer 2: classical types"; N0 is Layer 0 by that README's former-numbering table | Layer 2, yes; the triple-centralizer contract is this README's own contract paragraph on `main` | Layer 2 renamed, formerly N2; N0 not changed |
| 7.13 | LieHighestWeightPartII N0–N3, graded-open-orbit contract | yes: N0–N3 are Layers 0–3 by the former-numbering table | the layers, yes; the graded-open-orbit contract is this README's own contract paragraph on `main` | citation not changed; the changed item is the self-citation §5.20 |
| 4.10 (unchanged) | SmoothRepresentationsOfLocalGroups §SR.3.4, §SR.0.1, §SR.1.1 | yes, all three headings on `main` and at this head | yes, as in the earlier reviews | — |
| 4.10 (unchanged) | ReductiveGroups Layers 7, 7C, 3A | yes, all three headings on `main` and at this head | yes, as in the earlier reviews | — |

- Folder diff since `685601b`: 25 lines of README.md, each a *Needs:* line, each changing only section ids; `Suggested.lean` unchanged. Diff against `main`: 27 insertions, 2 deletions, one heading added (4.10), no layer or item removed or retitled, no Lean declaration changed.
- Source locators checked this round: 0 changed; the seeded sample meets the diff only in the *Needs:* line of 5.21, whose one changed item is the citation of this README's §5.20, which exists.
- Cross-roadmap citations resolved on `main`: every one in the 25 changed lines, renamed or not (the 36 rows above, one per section and supplier), 14 of them renamed; self-citations resolved: 4 (§4.4, §4.9, §5.20, §6.2).
- Library declarations opened: 1 (`TauCeti.TitsSystem.generalizedSteinberg`, in `TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean` at the pin).
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 39 roadmaps, 146 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- `lake env lean` on `Suggested.lean`: eight `sorry` warnings, nothing else.
- No file is changed outside the pull request's own folders (the three-dot diff against `main` outside them is empty).
- Overlaps: #5417 also changes this roadmap and merges cleanly with this head; no cited id is dropped by an open pull request, and none is dropped here.

Overlap check: read SmoothRepresentationsOfLocalGroups (main), GlobalShtukasAndFunctionFieldLanglandsPartII (main) and ExceptionalThetaCorrespondencesForG2 (main); none states the restriction of the Steinberg representation to U or its twisted coinvariants (the last cites it as a need, its §9.5); nothing shared.

Source independence: changed passages only; the changed lines hold section ids and no prose, so 0 passages compared this round (the review of §4.10 compared 5 passages with CS20 and GS23, longest shared run 3 words); largest share BHV, 63 of about 265 source-key mentions; no layer added, removed or reordered, so contents were not compared.

Research link: §4.10 is the Steinberg restriction of Chan–Savin (2020) behind Gan–Savin's Lemma 10.3 in the local Langlands correspondence for G₂ (GS23, 2023); SRU.5–7 state the generic temperedness tests of Ciubotaru–Harris on the Ramanujan and Arthur conjectures over function fields (CH26, 2023). Rests on the README summary, CS20 §5 and GS23 §10.

## Not verifiable

- The published pagination of CS20 (Proceedings of the AMS 148, 1487–1497): only the arXiv version was read; the README says it uses the arXiv numbering.
- BM89, KL87, HM07, CS18, Rodier73 (uncertified) and BM94, KS71, Mi73, Rodier81, Steinberg68, Borel79, Ber74 (waived): settled; none lies in a changed passage.
- The description's sentences about the other six folders of the pull request were not checked here: each folder has a review of its own. One of them, the list of pull requests said to add a LieGroups §5.5, names #4628, which has merged since; whether the sentence still holds is for the review of LieGroups.

## Source issues

- none

## For the human reviewers

- none
