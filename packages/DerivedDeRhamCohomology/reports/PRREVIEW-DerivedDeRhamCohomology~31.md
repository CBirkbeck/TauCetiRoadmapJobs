# Review of DerivedDeRhamCohomology (pull request #9181 at 2a39658)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7699a7e` (0 lines), so this round checked the previous small correction, the pull request's title and description against this head, the citations of §0.27 at the open heads it names, and the automatic checks. The previous correction is repaired and every sentence of the description about this folder holds. Accepted; one small correction (a validation sentence of the description that another folder of the pull request now contradicts), no format note, none blocking, and nothing is left for a human to decide.

## C01 — The description's validation sentence says nothing outside the roadmap folder changes beyond additions, but the head rewrites existing lines of SaturationAndQuantifierElimination

The description's validation paragraph ends by saying that the check for changes outside the roadmap folder reports no path, that is, that the pull request changes nothing outside its own folders beyond supplier additions. At this head the pull request's change to `TauCetiRoadmap/SaturationAndQuantifierElimination/README.md` against `main` is 60 insertions and 16 deletions: it rewrites existing lines (the §1.3 Check that names `elementarilyEquivalent_int_sumLex_int`, and the list of quantifier-elimination criteria in §2.2 and in the supplier contracts), which is more than a section appended at the end of a layer, so a check that admits only additions to a supplier reports that README and, with it, that folder. The description's prose already states these edits ("it also writes the two Tau Ceti declarations that its §1.3 Check cites under their full names…"), so only the validation sentence is out of date. It would read: "the only changes outside the roadmap folder are the supplier additions and the edits to existing lines of SaturationAndQuantifierElimination §§1.3 and 2.2 and its supplier contracts described above". Nothing in `TauCetiRoadmap/DerivedDeRhamCohomology/` is affected: its change is 143 insertions and no deletion.

## Previous findings

- C01 (previous report; it had no finding) — repaired: the description now reads "LocalFieldsRamificationPartII §5.7 is also added by #8690, and DerivedDeRhamCohomology §0.27 by #7897 and #9143"; #9165's head (`00fcf61`) still ends Layer 0 at §0.26.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.27 (f), last sentence, and Check on the imperfect base (cited by the description: "clause (f) points to clause (c) of Part III's section") | `k = F_p(s)`, `K = k(t)`; perfect `k`, `K = k(t)` | imperfect: `[K:K^p] = p²`, `K^p(t) = F_p(s^p, t) ≠ K`, so `t` is no p-basis, `(s, t)` is; perfect: `K^p = k(t^p)`, `[K:K^p] = p`, `t` is both | true; perfectness needed, as stated | none |

The rows for the untouched statements stand as in the previous review, of `7699a7e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | DerivedDeRhamCohomology §0.23 | yes, main | yes: p-bases of fields and their differentials | own section |
| 0.27 | DerivedDeRhamCohomology *p-bases of local rings and regularity over a perfect field* | at #7897's head (`7146d9a`), its §0.27 | yes, as in the previous review; head unchanged | named in the description |
| 0.27(b), (d), (f) | DerivedDeRhamCohomology *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* | at #9170's head (`3420867`), its §0.27 | yes: pointers only; its clause (c) is the identification with separating transcendence bases | named in the description |

- Filed text: none found.
- Changed passages: none in the folder since `7699a7e` (the diff of the folder between the two heads is empty); the seeded sample has no target in a changed passage, and no source locator was due.
- The description against this head, for this folder: one section added (§0.27 *p-bases of rings*, 143 insertions, 0 deletions, one heading); `Suggested.lean` unchanged (0 declarations added, removed or restated); §0.27's opening cites #7897's section by title for the definition, formal smoothness over perfect rings, members in the maximal ideal and the regularity criterion, as the description says; clause (f) points to clause (c) of #9170's section; #9143 (head `a24b44a`) cites clause (f) of *p-bases of rings* (its ResolutionInPositiveCharacteristicPartVII README, sections 1.2 and 2.1 routes and its supplier contract), including the identification with separating transcendence bases; adders of §0.27 at the open heads: #7897, #9170, #9143 and this pull request, as the description lists.
- Cross-roadmap citations resolved: the 3 above; ResolutionInPositiveCharacteristicPartII's README at this head cites DerivedDeRhamCohomology §0.27 in 12 places.
- Automatic checks at this head. Dependency check: `depcheck: 161 roadmaps, 930 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`. No supplier gap. No change outside the folders the pull request owns and its fingerprint record (the diff against `main` with those excluded is empty).
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` gives 8 `sorry` warnings and nothing else; the file is unchanged by the pull request, so no `#check @name` or padding probe was due.
- Record: no layer or item removed, renumbered or retitled; `metadata.toml` has `core = true`. No unit of the folder changes fingerprint against `main`'s records.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII on main (as in the previous review; the folder is unchanged); nothing shared. At the open heads, #7897 and #9170 add the two Layer 0 sections §0.27 cites by title and does not restate; #9143 adds a further Layer 0 section under the same id: the second to merge renumbers its addition and its citations, as the description states. #6810 also changes this folder and merges cleanly with this head.

Source independence: changed passages only. 0 passages compared (the folder has no changed passage since `7699a7e`); no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: the roadmap's headline comparisons are the derived de Rham results of Bhatt (2012) and Bhatt–Morrow–Scholze (2019) in integral p-adic Hodge theory; the added §0.27 supplies p-bases of rings to ResolutionInPositiveCharacteristicPartII's graded affine route to resolution in positive characteristic. Rests on the README's Summary and references and on the consumer's Needs lines.

Scope: mainstream mathematics — derived de Rham cohomology rests on Bhatt–Morrow–Scholze (Publ. Math. IHÉS 129, 2019), Avramov (Ann. of Math. 150, 1999) and Illusie (Springer LNM 239, 1971). The added p-bases of rings are classical: Matsumura, Commutative Ring Theory (Cambridge UP, 2nd ed., 1989), §26, cited in §0.23. Venues are from the reference list and well-known; I did not reopen them.

## Filed text

Filed text: none found.

## Not verifiable

- Matsumura, *Commutative ring theory*, §26: no legal copy was available; wording was not compared with it. No statement of §0.27 cites it.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder beyond supplier additions reported the README and Lean file of SaturationAndQuantifierElimination; this is no defect of the DerivedDeRhamCohomology folder, whose change is insertions only, and that folder is the pull request's own with a review of its own (the fact itself is real and is C01, for the description).

## Source issues

- none

## For the human reviewers

- none
