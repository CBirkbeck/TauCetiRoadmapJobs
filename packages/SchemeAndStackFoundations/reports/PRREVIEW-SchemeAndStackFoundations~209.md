# Review of SchemeAndStackFoundations (pull request #7685 at 73c59de)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 56 lines changed since `5e30586`, of which the pull request's own are the example in *etaleGodement_groups* (§2.28) and a new paragraph of `## Downstream consumers`; the rest came in with a merge of `main`. Both format notes of the previous review are repaired, its small correction on the description is repaired, and its one finding is settled: the head no longer changes any file outside the pull request's roadmap folders and its fingerprint record, and it merges into `main` without conflict. No finding, no small correction and no format note remain; nothing is left for a human to decide.

## Deferred findings

- D01 — resolved: at this head `goals/GRH-items.md` and `goals/LMFDB-items.md` equal their text on `main`; the diff outside the pull request's folders is empty and a trial merge is clean.

## Previous findings

- R01 — repaired: deferred (D01), now resolved; the head differs from `main` only in the four roadmap folders and the fingerprint record, and a trial merge into `main` reports no conflict.
- C01 — repaired: the description now reads "Seven other open pull requests append differently titled sections at the end of the same layers" and names ResolutionInPositiveCharacteristicPartVI (#9165) with its §0.32.
- N01 — repaired: `## Downstream consumers` ends with "RankGapsOnThickCrosses uses the direct images along affine and finite locally free morphisms of §0.33 in its §§2.5, 6.2 and 6.3, …", covering all seven sections.
- N02 — repaired: "for a sheaf of groups `𝒢` (for instance `GL_r(O_X)` or `𝔾_m`)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.28 *etaleGodement_groups*, with the example `GL_r(O_X)` | `r = 1` (`𝔾_m`, abelian), `g = d⁰h·(d¹h)⁻¹`; `r = 0` | `d⁰g·d²g = d⁰d⁰h·(d²d¹h)⁻¹ = d¹d⁰h·(d¹d¹h)⁻¹ = d¹g`; trivial group, every cocycle trivial | holds; the example is a sheaf of groups for every `r ≥ 0` | none |
| `## Downstream consumers`, new paragraph: seven sections against the sections of RankGapsOnThickCrosses that cite them | every `SchemeAndStackFoundations §` citation in that README at this head, by enclosing section | §0.33: 2.5, 6.2, 6.3; §0.34: 3.2; §0.35: 1.3, 1.4, 4.1, 4.2, 6.2, 6.3; §2.27: Conventions, 2.5, 2.8; §2.28: 2.1–2.3, 2.7, 2.10; §2.29: 1.2, 3.2, 5.1, 5.2, 6.3, 7.2; §2.30: 7.2 | agrees with the paragraph item for item | none |
| description, paragraph on colliding pull requests | heads of #9165, #7915, #8589 against this head and `main` | #9165 adds §0.32 at the end of Layer 0 (listed); #7915 and #8589 add only Layer 4 sections, which collide with `main`'s §4.26, not with this pull request's text | seven is right | none |

The rows for the untouched statements of §§0.33–0.35 and 2.27–2.30 stand as in the previous review, of `5e30586`.

The diff changes no `*Needs:*` clause and no section that cites another roadmap, so the table of supplier citations has no row to add:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.28 (example changed only) | own §§0.12, 2.1, 2.5, 2.15, 2.27 | yes | yes | unchanged since the previous review; no other roadmap cited |

- Changed passages: 2 of the pull request's own in this folder (one word of §2.28; one paragraph of 9 lines in `## Downstream consumers`); the changes to `PROGRESS.md` and `STATUS.md` came with the merge of `main` and are identical to `main`.
- Cross-roadmap citations resolved: 22 section references of RankGapsOnThickCrosses in the new paragraph, each found as a section (or the Conventions) of that README at this head that cites the named section.
- Seeded sample: none of the 15 sampled targets lies in a changed passage; no source locator is added or changed.
- Record: against the merge base `8c4420f` the folder gains 350 lines and loses none; no layer or item removed or retitled; `Suggested.lean` untouched.
- Outside the folder: the diff of the head against `main`, leaving out the pull request's four roadmap folders and its fingerprint record, is empty.
- Automatic checks, rerun: `depcheck: 162 roadmaps, 1103 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`. `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with exit 0 and `sorry` warnings only. Every automatic check of the worker passed at this head.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the lists by vocabulary; the list by results is empty); nothing shared by the changed passages. The ids §§0.33, 0.34, 2.27 and 2.28 are also taken by other open pull requests on other subjects: the second to merge renumbers its addition and its citations, as the description says.

Source independence: 2 passages compared with 1 source (the changed sentence of §2.28 and the new paragraph beside Stacks chapter 59 at tags 03PO and 03QP), changed passages only, none shared; largest share stacks-project, 5 of 5 locators of the pull request's sections; arrangement not compared, no layer added, removed or reordered.

Research link: the sections are scheme and étale foundations (integral direct images, Godement resolutions, Frobenius on thickenings) that RankGapsOnThickCrosses uses for its cochain model of twisted bundles, which through a proposed continuation serves Tate's conjecture for divisors on surfaces over finite fields; rests on the consumer's README and this README's Summary.

Scope: mainstream mathematics — standard scheme theory and étale cohomology; Stacks tags 03PO, 04HX, 04C2, 04FZ, 03QP read in the Stacks project book, which follows EGA and SGA 4 (Springer LNM 269, 270, 305, 1972–73); no statement is the pull request author's own.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given by the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so the kinds were not checked. The record has no entry for a unit of SchemeAndStackFoundations, as the description says the new paragraph changes no section's fingerprint; that claim was not checked either.
- The sections of this README added by #4629 and by the pull request of TannakaDualityForStacks: their heads were not available to read; the description's entry for #4629 is taken as written.

## Source issues

- none

## For the human reviewers

- none
