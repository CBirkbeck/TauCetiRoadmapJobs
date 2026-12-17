# Review of AdicSpacesPartIII (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `77fcae4` (0 lines), and this round reads the pull request's title and description against the head. What they say of this roadmap is true at this head: the folder gains one section, R2.15, with no layer divided, nothing removed or renumbered and no Lean declaration changed, and the description's account of R2.15 matches its text clause by clause. There is no finding, no small correction and no format note; nothing is left for the human reviewers to decide.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report, of `77fcae4`, has no finding, small correction or format note; its accounting of the report before it (R01 and C01 repaired, C02 deferred as D01) stands, the folder being unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R2.15, as the description summarises it: `sp(x) = {a : |a(x)| < 1}`, section `ι` by trivial valuations, taken from the pinned Tau Ceti | `A = O_C`, points `η`, `s`; `A = 𝔽_p` | `sp(η) = sp(s) = 𝔪_C`, `ι(𝔪_C) = s`, `sp ∘ ι = id`; `𝔽_p`: one point each side, inverse bijections; retraction, membership lemma and continuity found at the pin | holds; description agrees | none |
| R2.15 (i), "each point specializes to the trivial valuation of its image" | `O_C`: `x = η`; `ℤ_p` | `ι(sp η) = s ∈ R(T/t)` forces `|t(η)| = 1 ≥ |T(η)|`, so `η ∈ R(T/t)`: `η ⤳ s`; `ℤ_p`: every open set containing `s` is the whole space | holds; description agrees | none |
| R2.15 (ii), "the rational localization at `{|g| = 1}` is the completed localization" | `ℤ_p⟨T⟩`, `g = T`; `ℤ_p⟦T⟧`, `g = T` | `ℤ_p⟨T, T⁻¹⟩` with plus ring the whole ring, `{|T| = 1} = sp⁻¹(D(T))`; `A_{T} = 0` and `{|T| = 1} = ∅` | holds; description agrees | none |
| Description: "it states no functor from formal schemes to adic spaces" | text of R2.15, clauses (i)–(iv) | four clauses, all about one adic ring `A` or one map `φ : B → A`; no gluing and no functor on formal schemes | description agrees | none |
| Description: "cited by D9.7 and D11.4" | DiamondsAndVStacksPartII at this head | R2.15 stands in the Needs lines of D9.7 and of D11.4, and in the Dependencies of Layers D9 and D11; this README's consumer sentence names the same two | description agrees | none |

The rows for the untouched statements stand as in the previous review, of `77fcae4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.15 | AdicSpacesPartIII §F0.1, §F0.2, §R2.3 | yes | yes | own roadmap; unchanged since `77fcae4`; no other roadmap is cited |

- Source locators checked against the text: 1. SW13 §2.2 with the proof of Proposition 2.2.1 (SW13 lines 551–577): the base `O_K`, the trivial points as `Spf A`, the continuous map to `Spf A` and the specialization of each point to its image, as the description's "(SW13 §2.2)" and the section's source sentence say. None of the seeded sample's targets lies in changed text, there being none.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 4, the retraction, its membership lemma and its continuity in `AlgebraicGeometry/AdicSpace/Spa/Trivial.lean` and the naturality of the specialization in `AlgebraicGeometry/AdicSpace/Spa/Specialization.lean`; all present, which is what "from the pinned Tau Ceti" in the description claims.
- The pull request's text against the head: the title speaks of dividing layers, and the description says of this roadmap only that it "gains R2.15"; the folder's change against the merge base is 83 insertions in the README and no deletion, one heading added (R2.15), no layer or section removed, renumbered or retitled, no Lean declaration added, removed or restated, no supplier roadmap added. Each clause of the description's sentence on R2.15 was matched to the section (rows above). The description also lists the other open pull request that changes this README, which merges cleanly with this one.
- Cross-roadmap passages resolved at this head: the five places DiamondsAndVStacksPartII names R2.15 in Needs and Dependencies lines, and the two passages of D01, unchanged since `77fcae4`.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, AdicEtaleGeometry; nothing shared.
- Supplier order: `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean`: `sorry` warnings only. The automatic checks all passed.
- Record: against the merge base no layer, section or item is removed or renumbered.

Source independence: changed passages only; the folder has no changed passage since `77fcae4`, so no new passage was compared (the previous review compared the 3 passages of R2.15 with SW13 §2.2, none shared). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: R2.15 is the specialization map in Scholze–Weinstein's comparison of formal schemes with adic spaces (Moduli of p-divisible groups, 2013, §2.2), the input for the kimberlites of formal schemes in DiamondsAndVStacksPartII. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud, Kiehl 1967, Köpf's GAGA). Rests on the README summary and References.

Scope: mainstream mathematics — the revision adds one section, R2.15, the specialization map of Scholze–Weinstein, Moduli of p-divisible groups, Cambridge Journal of Mathematics 1 (2013), §2.2 (statement read in the arXiv text; venue as the README's reference gives it, not opened at the publisher); the formal and rigid geometry it serves is EGA I and III, Kiehl 1967, Bosch–Lütkebohmert 1993; no cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
