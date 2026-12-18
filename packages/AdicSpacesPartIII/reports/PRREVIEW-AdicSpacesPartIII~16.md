# Review of AdicSpacesPartIII (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6ad8f0` (0 lines), and this round reads the pull request's title and description against the head. What they say of this roadmap is true at this head: the folder gains one section, R2.15, nothing is removed or renumbered and no Lean declaration changes, and the description's account of R2.15 and of the sections that cite it matches the text. The deferred point about DiamondsAndVStacksPartII is settled by that folder's change since `d6ad8f0`. There is no finding, no small correction and no format note; nothing is left for the human reviewers to decide.

## Deferred findings

- D01 — resolved: DiamondsAndVStacksPartII D9.7 now takes `t(𝔛)` from AdicSpacesPartIV R4.10, and its contract for R2.15 lists exactly the clauses R2.15 states.

## Previous findings

- none: the previous report, of `d6ad8f0`, has no finding, small correction or format note; the folder is unchanged since.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R2.15 (iv), as the Check of DiamondsAndVStacksPartII on `Spf ℤ_p` (changed since `d6ad8f0`) cites it | `A = ℤ_p`, `I = (p)` | `Spa(ℤ_p, ℤ_p) = {η, s}` (trivial valuation of support 0 is not continuous); `sp(η) = sp(s) = (p)`, `ι((p)) = s`; noetherian, so these are R2.3's `π`, `ι` | holds; the citing Check agrees | none |
| R2.15 (ii), as the rewritten contract of DiamondsAndVStacksPartII states it | `ℤ_p`, `g = p`; `ℤ_p⟨T⟩`, `g = T` | `|p(η)| < 1`, `|p(s)| = 0`: `{|p| = 1} = ∅ = sp⁻¹(D(p))`, `A_{p} = 0`; `ℤ_p⟨T, T⁻¹⟩`, plus ring the whole ring | holds; contract agrees | none |
| Gluing locus: R2.15's `{|g| = 1}` against the `{|g| ≥ 1}` of the R4.10 contract in DiamondsAndVStacksPartII | any point of `Spa(A, A)` | `|g(x)| ≤ 1` for `g ∈ A`, so `{|g| ≥ 1} = {|g| = 1} = R(1/g)` | the two agree | none |
| Description: "AdicSpacesPartIII gains R2.15, cited by D9.7 and D11.4 … it states no functor from formal schemes to adic spaces" | README at head, clauses (i)–(iv); DiamondsAndVStacksPartII Needs lines | four clauses on one adic ring or one map `φ : B → A`; R2.15 on the Needs lines of D9.7 and D11.4 and in the Dependencies of Layers D9 and D11 | description agrees | none |
| Description: "D9.7 takes the pre-adic space `t(𝔛)` from AdicSpacesPartIV R4.10, a new supplier" | D9.7 at head | D9.7's text and Needs line name R4.10 for `t(𝔛)` and R2.15 only for `sp` and `ι` on a chart | description agrees | none |

The rows for the untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.15 | AdicSpacesPartIII §F0.1, §F0.2, §R2.3 | yes | yes | own roadmap; unchanged since `d6ad8f0`; no other roadmap is cited |

- Source locators checked against the text: 0 new; the folder has no changed passage, so none of the seeded sample's targets lies in changed text.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 6 of those R2.15 names, in `AlgebraicGeometry/AdicSpace/Spa/Trivial.lean`, `Spa/Specialization.lean` and `Spa/RationalSubset/Basic.lean` (the retraction, its membership lemma, its continuity, the naturality of the specialization, the trivial-section and the `{|g| = 1}` membership lemmas); all present.
- The pull request's text against the head: the folder's change against the merge base is 83 insertions in the README and no deletion, one heading added (R2.15), no layer or section removed, renumbered or retitled, no Lean declaration added, removed or restated, no supplier roadmap added; the description's sentence on R2.15 was matched clause by clause. Its counts of the section checker were recomputed at this head: 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG, and against `05dde72` one new CYCLE, one new UNRESOLVED (D9.7's citation of AdicSpacesPartIV §R4.10) and one new NO-NEEDS line, as the description says.
- Cross-roadmap passages resolved at this head: the seven places DiamondsAndVStacksPartII names R2.15 (the text and Needs line of D9.7, the Needs line of D11.4, the Dependencies of Layers D9 and D11, Scope and ownership, the supplier contract and its `Spf ℤ_p` Check); each says of R2.15 only what it states. This README's consumer sentence names D9.7 and D11.4.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, AdicEtaleGeometry; nothing shared (AdicSpacesPartIV R4.10 owns the glued `t(𝔛)`, R2.15 the affine specialization and its section). The other open pull request that changes this README merges cleanly with this one and the description names it; a merge of main into this head shows no conflict in this folder.
- Supplier order: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean`: `sorry` warnings only (22), no error. The automatic checks all passed.
- Record: against the merge base no layer, section or item is removed or renumbered.

Source independence: changed passages only; the folder has no changed passage since `d6ad8f0`, so no new passage was compared (an earlier review compared the 3 passages of R2.15 with SW13 §2.2, none shared). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: R2.15 is the specialization map in Scholze–Weinstein's comparison of formal schemes with adic spaces (Moduli of p-divisible groups, 2013, §2.2), the input for the kimberlites of formal schemes in DiamondsAndVStacksPartII. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud, Kiehl 1967, Köpf's GAGA). Rests on the README summary and References.

Scope: mainstream mathematics — the revision adds one section, R2.15, the specialization map of Scholze–Weinstein, Moduli of p-divisible groups, Cambridge Journal of Mathematics 1 (2013), §2.2 (statement read in the arXiv text; venue as the README's reference gives it, not opened at the publisher); the formal and rigid geometry it serves is EGA I and III, Kiehl 1967, Bosch–Lütkebohmert 1993; no cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
