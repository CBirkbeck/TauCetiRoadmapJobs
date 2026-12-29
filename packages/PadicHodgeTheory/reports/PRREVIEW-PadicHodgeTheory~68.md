# Review of PadicHodgeTheory (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2`, so this round reads the pull request's title and description against the head and re-resolves the citations that the pull request's other folders could have moved. The description's account of this roadmap (Sen's theorem stated in §4.4, the new §4.7 with Serre's openness theorem and the derived-group result) agrees with the head; it leaves out one fact a reader needs, that §4.7 makes AdelicAlgebraicGroups a new supplier of this roadmap. No finding; accepted with two small corrections and one format note, none blocking, and nothing left for a human to decide.

## C01 — Sen's theorem in §4.4 cites "Ohkubo, Theorem 3.1", and the References have no entry for Ohkubo

Carried from the previous review; the passage (line 842) is unchanged. A reader who wants the second source for the statement cannot tell which paper is meant: the name occurs once in the README, in that parenthesis, and neither the abbreviation list nor the reference list names a work by Ohkubo. Add the entry (authors, title, venue, the theorem number) to the References, or drop the clause: Fontaine's remark after Lemme 4.4 already carries the statement.

## C02 — The description does not say that this roadmap gains a supplier, AdelicAlgebraicGroups

The description's entry for this roadmap reads "A new §4.7 states Serre's open-image theorem (Serre 1979, Théorème 1) and the result on derived groups its route uses, for AdmissiblePairsAndPadicHodgeStructures and PadicHodgeTheoryPartII", and nowhere names AdelicAlgebraicGroups. At the merge base the README does not mention that roadmap; at the head §4.7's *Needs:* line cites AdelicAlgebraicGroups §4.2 (closed subgroups of p-adic Lie groups), the Layer 4 Dependencies repeat it, and the supplier contracts gain a subsection "From AdelicAlgebraicGroups" (line 1660). A new supplier edge changes the merge order a reader has in mind, so the description should state it. A sentence at the end of the entry would do: "§4.7 adds AdelicAlgebraicGroups §4.2 as a supplier, and cites ReductiveGroups Layers 2–5, ReductiveGroupsPartII §RG2.0.2 and NoncommutativeAndEquivariantIwasawa §0.13a, which were suppliers already." The edge itself is sound: AdelicAlgebraicGroups is on main, earlier in the merge order, and its §4.2 states the item used.

## N01 — The equality Lie(DH) = [Lie H, Lie H] is a statement about algebraic groups that only §4.7 of this roadmap states

Unchanged from the previous review (second paragraph of §4.7, line 937): true and sourced, but a later roadmap that needs it will look in ReductiveGroups, beside the pinned inclusion. A clause saying that it belongs with ReductiveGroups' derived subgroup would help. An offer, not a request.

## Previous findings

- The previous review, of `ff00df2`, accepted the folder with no finding (no R-numbered remark). Its small correction C01 is not repaired and its format note N01 stands; both are written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.7 Serre's openness theorem (the statement the description's entry names) | K = ℚ̆_p, V = ℚ_p(1); K = ℚ_p, V = χ_u ⊕ χ_(u^a) unramified, u = 1+p², a ∉ ℚ; quadratic character of K(√p)/K | image ℤ_p^×, closure 𝔾_m, open in ℚ_p^×; image {(x, x^a)} of dimension 1, closure 𝔾_m² of dimension 2, not open; image {±1} = μ₂(ℚ_p) | true with the hypothesis; false without it; Serre79 line 125 (Théorème 1, printed p.158) and line 44 (§1.1, k algebraically closed, p.156) | none |

The rows of the previous review for the other statements (Sen's theorem and its example in §4.4, the zero-Sen criterion, the route of §4.7, the derived-group result) stand as in the previous review, of `ff00df2`: the diff since then changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.13a | yes | yes | item 1 at this head: for closed G ⊆ GL_n(ℤ_p), L(G) is the ℚ_p-span of logarithms |
| §4.7 | PadicHodgeTheory §§4.4, 4.6 | yes | yes | headings at lines 838 and 920 |
| §4.7 | ReductiveGroups Layers 2–5 | yes | yes | this pull request divides Layer 5 into §§5.1–5.3; the layer citation reaches §5.1 (unipotent groups); Layers 2, 3, 4 keep their ids |
| §4.7 | AdelicAlgebraicGroups §4.2 | yes | yes | item "Closed subgroups of p-adic Lie groups": Lie(C) a subalgebra, equality gives openness, zero gives discreteness |
| §4.7 | NoncommutativeAndEquivariantIwasawa §0.13a, item 1 | yes | yes | as above |
| §4.7 | ReductiveGroupsPartII §RG2.0.2 | yes | yes | heading "RG2.0.2 local fields: the topological group of points" |

- Source locators checked against the text: 2 (Serre 1979, §1.1 and §1.3 Théorème 1; the printed pages 156 and 158 follow from the cover sheet before p.155). The seeded sample has no target in a changed passage: no passage changed.
- Cross-roadmap citations resolved at this head: 6 rows above. Citations of this roadmap by the pull request's other folders: AdmissiblePairsAndPadicHodgeStructures §3.3 cites §4.7 (route and *Needs:* line), as the description says; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §5.1 cites §3.5, which exists and states that unramified representations are the unit-root modules with trivial filtration.
- Record: against the merge base the head removes or retitles no layer and no item; the folder's change is 38 insertions and 2 deletions in the README, no Lean declaration removed, added or restated.
- Automatic checks: all passed. Dependency check: `depcheck: 167 roadmaps, 1168 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Elaboration: `lake env lean` on `Suggested.lean` exits with one `sorry` warning (line 70) and nothing else.
- Pull request text: the title names the pull request's main change and the description's "Supplier gaps closed" entry covers this folder; its statements about this roadmap agree with the head (§4.4 marked `strengthened` in the fingerprint record; §4.7 new; consumers AdmissiblePairsAndPadicHodgeStructures and PadicHodgeTheoryPartII as in the README's consumer paragraph). Counted against the head: 91 READMEs and 15 `Suggested.lean` files changed against main, 48 sections marked strengthened and 2421 editorial in the record, as stated. One omission: C02. The shared-folders paragraph states an order against #3027 and #6712, whose heads conflict with this one in this README.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared. No id this README cites is dropped by an open pull request and this pull request drops no id of this roadmap.
- Filed text: none found.

Source independence: changed passages only; no passage changed since `ff00df2`, so none was compared anew (the previous review compared 3 passages with Fontaine 2004, none shared); the README's largest share is BC (Brinon–Conrad); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: §4.7 is Serre's openness theorem (Serre 1979, Théorème 1, after Sen 1973), which AdmissiblePairsAndPadicHodgeStructures §3.3 and PadicHodgeTheoryPartII §§3.2, 3.5 use for open Galois images at period points; the roadmap's headlines are the p-adic comparison theorems of Scholze 2013. Rests on the README and on Serre 1979 and Fontaine 2004.

Scope: mainstream mathematics — p-adic Hodge theory (number theory). The changed targets are Sen's theorem, in Fontaine, Astérisque 295 (2004), and Serre's openness theorem, Astérisque 65 (1979), 155–188; both venues read from the texts' own headers. No cited work is the pull request author's; the roadmap is on main.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into, so there is no merge to check); the kinds the pull request's record gives were not checked beyond reading that §4.4 is marked `strengthened`.
- Ohkubo, Theorem 3.1: the README gives no reference for it, so it was not opened (C01).
- The description's count of 86 roadmaps with altered fingerprints was not recomputed.

## Source issues

- none

## For the human reviewers

- none
