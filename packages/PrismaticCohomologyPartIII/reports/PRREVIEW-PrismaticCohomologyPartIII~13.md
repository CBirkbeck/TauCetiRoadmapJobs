# Review of PrismaticCohomologyPartIII (pull request #5331 at 38d5852)

**Verdict:** accepted

**Summary.** An incremental re-review of the one paragraph of §6.39 changed since `5797591`, and of the pull request's title and description against this head. The new derivation of the case of a nonzero ideal in §6.39 is correct: each step was recomputed, on the degenerate ideals and on an explicit example, and the Mathlib lemma it names elaborates at the pin for an étale algebra. There is no finding, so the verdict is accepted, with two small corrections and three format notes, none blocking; one correction concerns the description, and one correction and two notes are carried from the previous review and concern text this change does not touch. Nothing is left for the human reviewers to decide.

## C01 — The description's note "Locators not read" still counts §6.39 among the units whose locators were copied without opening the sources, and nowhere says that §6.39 now derives its general case

A reader of the description learns, for §§6.40 and 6.41, which part is taken from the source and which is derived in the unit, and expects the same of §6.39; instead the sentence "The source locators of the 15 units other than PrismaticCohomologyPartIII §§6.40 and 6.41 … were copied, and the sources were not opened for them" covers it. At this head §6.39 (line 710) says what the source states (the case `J = 0`, CS Lemma 5.3.1 with Remark 5.3.2, p.58) and derives the case of a nonzero ideal from it and Stacks Lemma 10.143.10.

A sentence in the notes would do, for example: "§6.39 takes the case `J = 0` from the source (Lemma 5.3.1 and Remark 5.3.2, p.58) and derives the case of a nonzero ideal in the unit, from the lifting of étale algebras (Stacks Tag 04D1) and a localisation at an element of the ideal." If those two locators were read for it, the count "15" becomes 14 and §6.39 joins the list of units read.

## C02 — Untouched text: §6.0 (README lines 56 and 64) still constructs animated flat cohomology and the deformation fibre sequence inside its proof route, without citing §§6.35–6.37, which now state them

Carried from the previous review; the passage is unchanged. §6.37 says that the proof routes of §6.0 use it, but the second Needs line of §6.0 (line 56) lists none of §§6.35–6.37, and its proof route (line 64) still describes the same constructions, so an implementer meets one construction in two places. A separate pull request could add §§6.35–6.37 to that Needs line and shorten those sentences to the citation; no cycle arises, since §§6.35–6.37 do not need §6.0. A supplier addition may not edit those lines, so this is not asked of the present change.

## N01 — The Needs line of §6.39 (line 712) does not list the two inputs its new derivation uses

The derivation names Mathlib `PrimeSpectrum.isOpenMap_comap_of_hasGoingDown_of_finitePresentation` and the lifting of étale algebras along a quotient (Stacks Lemma 10.143.10); the Needs line still lists only `Algebra.Etale`, `Module.FaithfullyFlat` and `TauCeti.Algebra.IndEtale`. Adding the Mathlib name there, and the Stacks lemma as the input taken from the source, would complete it. At the pin Tau Ceti has the carrier of such a lift (`TauCeti.EtaleDeformation`) but no existence theorem for it, so the Stacks locator is the right reference for now.

## N02 — The added list lines record EnhancedDerivedSheaves §E5:cotangent-export.1 for §6.37 only, although §6.40 uses it too

Carried; unchanged. This concerns the sentence appended to Layer 6's Dependencies (line 850) and the EnhancedDerivedSheaves row of the supplier contracts (line 1637). §6.40 lists that section in its Needs line; naming §6.40 in both lines would complete the record.

## N03 — The downstream sentence at line 1579 names only FlatCohomologyOfHenselianAndCompleteRings

Carried; unchanged. In the same pull request PurityForFlatCohomology cites §6.34 in its §3.8 and §6.35 in its §§3.8–3.9. One more sentence would record that.

## Previous findings

The previous report had no finding (no R-numbered point); its four remarks are accounted for here.

- C01 — repaired: "The case `J = 0` is that of the source (CS, Lemma 5.3.1 and Remark 5.3.2, p.58), and the general case follows from it. Lift `E` to an étale `B̃`-algebra `S` …"; the derivation is correct (table below). The repair leaves N01.
- C02 — not repaired (untouched text, not asked of this change): §6.0's second Needs line still lists none of §§6.35–6.37. Written again as C02.
- N01 — not repaired: line 1637 still ends "… (*squareZeroExtension*, *derivedDerivations*), for §6.37." Written again as N02.
- N02 — not repaired: line 1579 still names only FlatCohomologyOfHenselianAndCompleteRings. Written again as N03.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.39, the lift `S` and its image | `S` étale over `B̃`, `S/JS ≅ E` | étale gives flat and finitely presented, so going down holds and `Spec S → Spec B̃` is open (Mathlib lemma elaborates for `[Algebra.Etale R S]`); image ⊇ `V(J)` since `Spec E → Spec B̃/J` is onto | holds | none |
| §6.39, `K + J = B̃` and `V(K) ⊂ D(j)` | complement `V(K)`, `1 = k + j` | `V(K) ∩ V(J) = ∅` gives `K + J = B̃`; a prime containing `K` and `j` contains `1`, so `V(K) ⊂ D(j)` | holds | none |
| §6.39, `S × B̃_j` | general; `J = 0`; `J = B̃` | image `(Spec B̃ ∖ V(K)) ∪ D(j) = Spec B̃`: flat and surjective, so faithfully flat; modulo `J`: `E × 0`. `J = 0`: `K = B̃`, `k = 1`, `j = 0`, `S × 0 = S = E`. `J = B̃`: `E = 0`, `j = 1`, both reductions `0` | holds | none |
| §6.39, the step on an explicit ring | `ℤ`, `J = (2)`, `E = 𝔽₂[x]/(x² + x + 1)` | `S = ℤ[x]/(x² + x + 1)[1/3]`, image `D(3)`, `K = (3)`, `1 = 3 + (−2)`, `V(3) ⊂ D(2)`; `S × ℤ[1/2]` faithfully flat over `ℤ`, reduction `𝔽₄ × 0` | holds | none |
| §6.39, the section | section `σ : S × B̃_j → B̃` from the case `J = 0` | `σ ⊗ B̃/J : E × 0 = E → B̃/J` is a `B̃/J`-algebra map | holds | none |
| §6.39, what the source states | CS Lemma 5.3.1, Remark 5.3.2, p.58 | the lemma gives an ind-fppf algebra with no nonsplit fppf covers, the remark the ind-étale/étale form: the case `J = 0` (CS lines 2408–2420); the quotient case is drawn in one line in the proof of Theorem 5.6.6 (CS line 3159) | agrees | none |

Every other statement stands as in the previous review, of `5797591`. The changed section cites no other roadmap, so there is no table of supplier citations this round.

- Source locators read against the text: 3 (CS Lemma 5.3.1 and Remark 5.3.2, p.58, CS lines 2408–2420; CS proof of Theorem 5.6.6, p.75, line 3159; Stacks Lemma 10.143.10, Tag 04D1, as the determinant-inversion lifting). All agree with the changed paragraph.
- Library declarations opened at the pin: Mathlib `PrimeSpectrum.isOpenMap_comap_of_hasGoingDown_of_finitePresentation` (`Mathlib/RingTheory/Spectrum/Prime/Chevalley.lean`), instance `Algebra.HasGoingDown.of_flat` (`Mathlib/RingTheory/Ideal/GoingDown.lean`); a scratch `example` applying the lemma under `[Algebra.Etale R S]` elaborates with no message. Tau Ceti `TauCeti.EtaleDeformation` (`TauCeti/RingTheory/Etale/Deformation/Basic.lean`): a structure, with no existence theorem at the pin.
- Ownership of the étale lifting: stated as targets by HabiroRings §0.2 and NeronModelsAndSemistableAbelianVarietiesPartII, both later in the merge order, so neither can be cited from here; the Stacks locator stands.
- Seeded sample: §6.39 lies in the change and was read at its locators. §§6.36 and 6.37 were read in the previous review; the other sampled targets (§§6.0b, 6.9, 6.18–6.20, 6.28, 7.2, 7.5, 7.8, 7.21–7.23) lie in untouched text and were not re-read. The README flags no locator as unverified.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and no other message; it is not changed. The automatic checks all passed at this head.
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: title and description read against the head. Confirmed: five README files changed and nothing outside the five folders; 21 new units (7, 8, 4, 2) with the ids the table gives; no `gap:` token left in FlatCohomologyOfHenselianAndCompleteRings; one left in PurityForFlatCohomology (`prismatic-dieudonne-perfectoid`); for this folder, 8 headings added, none removed, no Lean declaration changed. One sentence is out of date (C01).
- Record against the merge base: no layer or id removed or retitled; 182 insertions and one old line (Layer 6 Dependencies) grown at its end.

Overlap check: read PrismaticCohomology, PrismaticCohomologyPartII and PrismaticCohomologyPartIV; nothing shared. The eight open pull requests that also change this folder merge cleanly with this head; no cited id is dropped by an open pull request and none is defined only by an open revision.

Source independence: 1 passage compared with 2 sources (changed passages only), none shared: the derivation is not in either source; largest share CS, 2 of 3 locators in the changed passage; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 6 states Bhatt–Scholze's étale comparison (Prisms and prismatic cohomology, 2022) and the syntomic complexes of Bhatt–Morrow–Scholze (2019) and Bhatt–Lurie; §§6.34–6.41 are the animated flat-cohomology inputs of Česnavičius–Scholze, Purity for flat cohomology, §§5.1–5.7. Rests on the README's summary and references and on CS as read.

## Not verifiable

- none: the texts the changed paragraph cites were read (CS arXiv v3, the Stacks project).

## Source issues

- **Gap** in CS at the proof of Theorem 5.6.6, p.75: the source says that Stacks Lemma 04D1 gives that each derived quotient has no nonsplit étale covers; it should add a localisation at an element of the ideal, since the lifted étale algebra need not be faithfully flat; affects nothing.

## For the human reviewers

- none
