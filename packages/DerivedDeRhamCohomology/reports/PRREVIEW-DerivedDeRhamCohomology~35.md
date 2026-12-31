# Review of DerivedDeRhamCohomology (pull request #9181 at 078d2a2)
**Verdict:** accepted

**Summary.** An incremental re-review of the two lines deleted since `9dfa4a8`: the merge-conflict marker left after the Checks of §0.28, and the blank line after it, are gone, and nothing else in the folder changed. The previous review had no finding and none arises now, so the folder is accepted. One small correction (on a line of STATUS.md that is not this pull request's) and one format note remain, neither blocking; the title and the description were read against this head and hold for this folder. Nothing is left for a human to decide.

## C01 — Untouched text: STATUS.md line 20 needs the finiteness qualification in the degree formula

For a separate pull request; the line is identical at the merge base and at this head. The p-basis entry of `TauCetiRoadmap/DerivedDeRhamCohomology/STATUS.md`, line 20, says "[k : kᵖ] = p^(dim Ω¹)" with no finiteness condition. For `k = F_p(t₁, t₂, …)` the degree is `ℵ₀` and the differentials have dimension `ℵ₀`, while `p^ℵ₀ > ℵ₀`. README §0.23 restricts the formula to the finite case. The entry would read "… when either side is finite".

## N01 — §0.28 cites §0.27 by its title; the section has its id

The opening of §0.28, clause (g) and the *Needs:* line (line 594) cite "the section *p-bases of local rings and regularity over a perfect field* of this layer". That section is §0.27 on main and at this head; `§0.27` on the *Needs:* line would let a reader and the scheduling follow the edge by id, and the title may stay beside it.

## Previous findings

- The previous review (of `9dfa4a8`) had no finding (no R01).
- Its C01, the conflict marker — repaired: line 615 is the last Check of §0.28, line 616 blank, line 617 `### Examples`; no `<<<<<<<`, `|||||||`, `=======` or `>>>>>>>` line is left in the five folders of the pull request or its fingerprint record.
- Its C02, STATUS.md line 20 — not repaired, and not this pull request's text: written again as C01.
- Its N01, the citation of §0.27 by title — not repaired: written again as N01.
- The repair introduced no new problem: against `9dfa4a8` the folder's change is exactly those two deletions; against main it is 143 insertions and no deletion, all of them §0.28.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Last Check of §0.28 (the text the deleted lines followed): `k[t², t³]` at the origin, `k` perfect | `𝔪 = (t², t³)`, `κ = k` | `𝔪² = (t⁴, t⁵, t⁶)`, `dim 𝔪/𝔪² = 2`; derivations into `κ` = `Hom(𝔪/𝔪², k)`, dim 2; `trdeg = 1 = dim R`; `2 ≠ 1`, not regular; a p-basis would give formal smoothness over `k`, hence regular | Check true; agrees with §0.27 and clause (g) | none |

The rows for the other statements of §0.28 stand as in the previous review, of `9dfa4a8`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.28 | DerivedDeRhamCohomology §0.23 | yes, at this head and on main | yes: p-bases of fields, differential bases | own roadmap |
| 0.28 | DerivedDeRhamCohomology, *p-bases of local rings and regularity over a perfect field* | yes, §0.27 at this head (line 409) and on main | yes: definition, Cartier coefficients, formal smoothness, regularity | cited by title (N01) |
| 0.28 (b), (d), (f) | DerivedDeRhamCohomology, *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* | at the head of the pull request of ResolutionInPositiveCharacteristicPartIII, as §0.29 | yes, as in the previous review | pointers in the statements, not on the *Needs:* line; that pull request merges first, as the description says |

- Filed text: none found.
- Sources: the diff adds or changes no locator; none of the fifteen seeded targets lies in the changed text (the two deleted lines carry no mathematics).
- Library at the pins: no declaration name is added or changed; none reopened.
- Cross-roadmap: the three rows above; the consumer ResolutionInPositiveCharacteristicPartII cites `DerivedDeRhamCohomology §0.28` at this head (its README lines 33, 205, 243, 245, 301). Layer 0 at the open heads: §0.29 in the pull request of Part III; that of Part VII still carries a §0.27 of its own and renumbers, as the description says.
- Record: 143 insertions and no deletion against the merge base, one heading added (`### 0.28 p-bases of rings`), no layer or item removed, retitled or renumbered; `Suggested.lean` is main's; no fingerprint of an existing unit of this folder moves; `metadata.toml` has `core = true`.
- Automatic checks, run again: `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`; `sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; the diff outside the pull request's five folders and its fingerprint record is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` gives 11 `sorry` warnings and nothing else; the pull request changes no declaration.
- The pull request's text, for this folder: "the section added here is §0.28 since the merge of main", "§0.27 is the section of #7897 (merged)", "the section of Part III (#9170) is §0.29", "it cites that section by title", "the `Suggested.lean` files of DefectOfValuedFields and DerivedDeRhamCohomology do not change" and "new sections at the end of a layer" all hold at this head; the title names the roadmap the pull request adds, and the description states the addition to this folder. The deletion of the marker needs no mention.

Overlap check: read the scopes of CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII on main (as in the previous review; the diff adds no object); nothing shared. The open additions to Layer 0 (Part III's §0.29, Part VII's section) have other subjects and a stated order; where two take one id, the second to merge renumbers its addition and its citations.

Source independence: changed passages only. The diff deletes two lines and adds no prose, so no passage was due for comparison (0 passages, 0 sources); the README's largest share of locators is Bhatt12; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap's headline comparisons are the derived de Rham results of Bhatt (2012) and Bhatt–Morrow–Scholze (2019) in integral p-adic Hodge theory; the added §0.28 supplies p-bases of rings to ResolutionInPositiveCharacteristicPartII's graded affine route to resolution in positive characteristic. Rests on the README's Summary and references and on the consumer's Needs lines.

Scope: mainstream mathematics — derived de Rham cohomology rests on Bhatt–Morrow–Scholze (Publ. Math. IHÉS 129, 2019), Avramov (Ann. of Math. 150, 1999) and Illusie (Springer LNM 239, 1971). The added p-bases of rings are classical: Matsumura, Commutative Ring Theory (Cambridge UP, 2nd ed., 1989), §26, cited in §0.23. Venues are from the reference list and well-known; I did not reopen them.

## Filed text

Filed text: none found.

## Not verifiable

- Matsumura, *Commutative ring theory*, §26: no legal copy was available; no statement of §0.28 cites it, and the diff touches no wording to compare with it.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folder beyond supplier additions reported edits to existing lines of SaturationAndQuantifierElimination (its README line 207 and its `Suggested.lean`); that folder is this pull request's own, has a review of its own, and its edits are stated in the description; nothing of it touches this folder.

## Source issues

- none

## For the human reviewers

- none
