# Review of PadicHodgeTheory (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 93 lines changed since `5ec944d`. The pull request's own change in that span is one clause: Sen's theorem in §4.4 no longer cites a paper the References do not list, which repairs the earlier small correction; the rest of the change (the maximal period rings and logarithms of §0.5, the Layer 0 Dependencies, the progress files) came in with a merge of `main` and is not the pull request's text. No finding; accepted with one small correction and one format note, both carried and neither blocking, and nothing left for a human to decide.

## C01 — The description does not say that this roadmap gains a supplier, AdelicAlgebraicGroups

Carried from the previous review (its C02); the description's entry for this roadmap is unchanged. It reads "A new §4.7 states Serre's open-image theorem (Serre 1979, Théorème 1) and the result on derived groups its route uses, for AdmissiblePairsAndPadicHodgeStructures and PadicHodgeTheoryPartII", and nowhere names AdelicAlgebraicGroups. At the merge base the README does not mention that roadmap; at the head §4.7's *Needs:* line cites AdelicAlgebraicGroups §4.2, the Layer 4 Dependencies repeat it, and the supplier contracts gain a subsection "From AdelicAlgebraicGroups". A new supplier edge changes the merge order a reader has in mind. A sentence at the end of the entry would do: "§4.7 adds AdelicAlgebraicGroups §4.2 as a supplier, and cites ReductiveGroups Layers 2–5, ReductiveGroupsPartII §RG2.0.2 and NoncommutativeAndEquivariantIwasawa §0.13a, which were suppliers already." The edge itself is sound: AdelicAlgebraicGroups is on main, earlier in the merge order, and its §4.2 states the item used.

## N01 — The equality Lie(DH) = [Lie H, Lie H] is a statement about algebraic groups that only §4.7 of this roadmap states

Unchanged from the previous two reviews (second paragraph of §4.7): true and sourced, but a later roadmap that needs it will look in ReductiveGroups, beside the pinned inclusion. A clause saying that it belongs with ReductiveGroups' derived subgroup would help. An offer, not a request.

## Previous findings

- The previous review, of `5ec944d`, accepted the folder with no finding (no R-numbered remark). Its small correction C01 (the unlisted "Ohkubo, Theorem 3.1") is repaired: the parenthesis in §4.4 now reads "(Fontaine `2004`, §4.4, remark after Lemma 4.4, p.78)" and the name occurs nowhere in the README. Its C02 is not repaired and is C01 above; its format note N01 stands.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.4 Sen's theorem (its source parenthesis changed) | V = ℚ_p ⊕ ℚ_p(1); V = ℚ_p(1); V unramified | inertia image {diag(1, χ(g))}, Lie algebra ℚ_p·diag(0,1), Θ = diag(0,1), smallest subspace that line; Lie = ℚ_p, Θ = 1; image trivial, Lie = 0, Θ = 0 | both sides agree in each; the remaining citation states the theorem (Fontaine04 lines 3122–3131, remark after Lemme 4.4: closed image of I_K, 𝔤 the smallest ℚ_p-subspace whose C-span contains the Sen endomorphism) | none |
| supplier contract sentence for NoncommutativeAndEquivariantIwasawa §0.13a, item 1 (merged with main's wording) | closed G ⊆ GL_n(ℤ_p); k ≥ 1, k ≥ 2 at p = 2; G = {diag(1, x) : x ∈ ℤ_p^×} | supplier item 1 at this head: L(G) is the ℚ_p-span of log(G ∩ (1 + p^k M_n(ℤ_p))), every k ≥ 1; for the instance, span of diag(0, log x) = ℚ_p·diag(0,1) | sentence agrees with the supplier and with §4.7's route ("logarithms of its elements near 1") | none |

The rows of the earlier reviews for the other statements (Serre's openness theorem and its three Checks in §4.7, the zero-Sen criterion, the route of §4.7, the derived-group result) stand as in the previous review, of `5ec944d`: the diff since then changes none of them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.13a | yes | yes | item 1, as in the row above |
| §4.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1, R07.P7.2, R07.P7.3, R07.3.13, R07.3.14, R07.3.15, R07.3.16, R07.3.17, R07.4.26 | yes | yes | headings exist under these ids: P7.1 period functors, P7.2 labelled Sen operators, P7.3 character criterion; 3.13–3.17 strongly divisible lattices and Fontaine–Laffaille; 4.26 proves `wachBreuilKisinComparison` for `p > 2` |
| §4.4 | PadicLocalLanglandsForGL2Qp §0.2 | yes | yes | heading "0.2 Filtered periods, differential modules and Weil–Deligne comparison": `D_dif`, the Sen module over `K_∞` and its operator |
| §4.4 | PhiGammaModulesAndIwasawaCohomology §§6.0, 6.1, 6.4a | yes | yes | 6.0 Wach modules `N(V)`, `N(T)=N(V)∩D(T)`; 6.1 unramified base and coefficient change; 6.4a the filtered reduction `D_cris(V) ≅ N(V)/πN(V)` |
| §4.7 | PadicHodgeTheory §§4.4, 4.6 | yes | yes | Sen's theorem is stated in §4.4 at this head |
| §4.7 | ReductiveGroups Layers 2–5 | yes | yes | Layers 2, 3, 4, 5 keep their ids; Layer 5 holds §5.1 (unipotent groups) |
| §4.7 | AdelicAlgebraicGroups §4.2 | yes | yes | item "Closed subgroups of p-adic Lie groups": Lie(C) a subalgebra, equality gives openness, zero gives discreteness |
| §4.7 | NoncommutativeAndEquivariantIwasawa §0.13a, item 1 | yes | yes | as above |
| §4.7 | ReductiveGroupsPartII §RG2.0.2 | yes | yes | heading "RG2.0.2 local fields: the topological group of points" |
| §0.5 (text of main) | PadicPeriodRings §§5.2, 5.4, 5.5, 5.7 | yes | yes | headings 5.2, 5.4, 5.5, 5.7 exist; §5.7 states the principal-unit logarithm for every such C, p = 2 included |

- Source locators checked against the text: 1 (Fontaine 2004, remark after Lemme 4.4). The seeded sample's targets 0.5 and 4.3–4.4 neighbours: §0.5's changed sentences are `main`'s text (they cite PadicPeriodRings §§5.2, 5.4, 5.7, resolved above; the BC locators in them are unchanged from the head the previous reviews read); no other sampled target lies in a changed passage.
- Cross-roadmap citations resolved at this head: 10 rows above. AdmissiblePairsAndPadicHodgeStructures §3.3 still cites §4.7 in its route and *Needs:* line.
- Record: against the merge base `47be388` the head removes or retitles no layer and no item (10 layers, 0 lacking, 0 retitled); the folder's change is 35 insertions and 3 deletions in the README; no Lean declaration removed, added or restated.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1187 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`. Elaboration: `lake env lean` on `Suggested.lean` gives one `sorry` warning (line 70) and nothing else.
- Pull request text: the entry for this roadmap agrees with the head (§4.4 states Sen's theorem and is marked `strengthened` in the record; §4.7 new, for AdmissiblePairsAndPadicHodgeStructures and PadicHodgeTheoryPartII). One omission: C01. The pull request changes nothing outside roadmap folders and its record file.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared. No id this README cites is dropped by an open pull request and this pull request drops no id of this roadmap; two other open pull requests change this README and the description states an order against them.
- Filed text: none found.

Source independence: changed passages only; 1 passage compared with 1 source (the Sen's-theorem sentence against Fontaine 2004, remark after Lemme 4.4), none shared; the README's largest share is BC (Brinon–Conrad); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: §4.7 is Serre's openness theorem (Serre 1979, Théorème 1, after Sen 1973), which AdmissiblePairsAndPadicHodgeStructures §3.3 and PadicHodgeTheoryPartII §§3.2, 3.5 use for open Galois images at period points; the roadmap's headlines are the p-adic comparison theorems of Scholze 2013. Rests on the README and on Serre 1979 and Fontaine 2004.

Scope: mainstream mathematics — p-adic Hodge theory (number theory). The changed targets are Sen's theorem, in Fontaine, Astérisque 295 (2004), and Serre's openness theorem, Astérisque 65 (1979), 155–188; both venues read from the texts' own headers. No cited work is the pull request author's; the roadmap is on main.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made; the kinds the pull request's record gives were not checked beyond reading that §4.4 is entered as `strengthened`.
- The description's counts of roadmaps and sections with altered fingerprints were not recomputed at this head.

## Source issues

- none

## For the human reviewers

- none
