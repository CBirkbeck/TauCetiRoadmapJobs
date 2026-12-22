# Review of RankOneConverse (pull request #7284 at b41d2ab)

**Verdict:** accepted

**Summary.** No finding remains. Since the previous review the roadmap's README and `Suggested.lean` are unchanged; the folder differs only in its generated status and progress files, which arrived from main, and the cited supplier sections still state what §4.1 uses. One small correction, inherited from main and not blocking, is carried forward; there are no format notes. A licence question remains for the human reviewers.

## C01 — Seven inherited supplier requests still lack section citations

The supplier contracts in `TauCetiRoadmap/RankOneConverse/README.md`, lines 498–580, still request seven statements that no cited section supplies, so an implementer of the sections that use them has no owner to build on. They are the rational Kummer comparison, ordinary parity, strict anticyclotomic control, the unramified augmentation divisor, Wan's period comparison, the full forward theorem and the analytic products.

These requests were already on main and this pull request does not change them. Each could be stated as a new section at the end of the relevant supplier layer and cited, or stated here when it is special to this roadmap.

## Previous findings

- The previous report had no R finding.
- C01 — not repaired: the seven inherited requests remain at lines 498, 502, 504, 528, 551, 568 and 580; carried as C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Rank-one functional equation, AL.1.3.2 (its general-ν Check was rewritten on main) | χ=1, q=3, f=1_O; ν=0,1,2; s=0.3, 1, 2 | At s=1: q^(−ν/2)q^(ν(1−s)) = 1, 0.57735, 0.33333; q^((1/2−s)ν) = 1, 0.57735, 0.33333 | equal in all nine cases | none |
| AL.3.9.7 normalization, cited by §4.1 and the contract | conductor N=275; s=0, 1 | N^(s/2)N^(1/2−s) = 16.583, 1; N^((1−s)/2) = 16.583, 1 | equal | none |
| Coinvariant criterion described in the status and progress files | M=R/(X), R/(p,X), R, with R=O⟦X⟧, O a DVR | O-rank of M/XM = 1, 0, 1; characteristic ideal in (X) or positive rank: yes, no, yes | agrees both ways, and with the README's witnesses | none |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes, main and head | yes: local character factors and functional equation | One Check changed since the previous review; recomputed above |
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes, main and head | yes: standard continuation and functional equation | Text unchanged |
| Supplier contract, line 578; §4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, main and head | yes: local pair factor; second rank one gives the character twist | Text unchanged |
| Supplier contract, line 578; §4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes, main and head | yes: local functional equation and epsilon factor | Text unchanged |
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes, main and head | yes: global pair functional equation | Text unchanged |
| Supplier contract, line 578; §4.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 | yes, main and head | yes: continuation, functional equation, root number | Text unchanged; GL₂×GL₁ lies outside the pole case |

- Change: the status and progress files are identical to those on main; against main this pull request changes two README lines, with no layer, item or Lean declaration removed, added or retitled.
- Suppliers: of the roadmaps with a supplier-contract heading, four changed their README since the previous review; those changes were read and leave the uses here supported. SelmerIwasawaCohomology §4.9 now takes the rational finite condition from another roadmap and still supplies it.
- Sources: skinner-2020 Lemmas 2.3.2 and 2.8.1 opened against the status file's descriptions, which agree; no README locator changed.
- Automatic checks at this head: all passed; seven supplier gaps are inherited from main. Dependency check rerun: `depcheck: 74 roadmaps, 276 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `TauCetiRoadmap/RankOneConverse/Suggested.lean`: exit 0; only two `sorry` warnings, at lines 69 and 84. The three elaborated signatures lose no binder.
- Open pull request #3403 conflicts with this README in four places; a three-way merge gives the same number against main, and none is at the two lines changed here.
- Pull request title and description agree with this folder's change. Every changed path outside the folder is one of the pull request's own. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Filed text: none found.

Overlap check: the previous assessment of RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems and RationalTwoTorsionTwoConverse stands. RankZeroOneBSDPartII and RationalTwoTorsionTwoConverse cite §4.1 here for the prescribed-twist nonvanishing theorem, so RankOneConverse remains its owner; the change adds no object and no second owner.

Source independence: changed passages only; the two result descriptions in the status file that name Skinner's lemmas compared with 1 source (skinner-2020, Lemmas 2.3.2 and 2.8.1), none shared. The largest locator share remains skinner-2020. No layer was added, removed or reordered, so the earlier arrangement assessment stands; bfh-1990 remains unread.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); the changed citations supply the functional equation and root number of the quadratic twists in the nonvanishing theorem of §4.1. Rests on skinner-2020 and the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are carried by Skinner, Annals of Mathematics 191 (2020), 329–354 (verified from the article's title page) and Bump–Friedberg–Hoffstein, Inventiones Mathematicae 102 (1990), 543–618 (venue from its DOI as the README gives it; text not read).

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time); the kinds in the pull request's record were not inferred.
- bfh-1990 is settled as uncertified; its theorem, unchanged here, was not read.
- The seeded targets lie outside the changed passages and were not reopened in this incremental review.
- The library declarations that the status and progress files describe for the twist predicate and the coinvariant criterion are absent from the pinned Tau Ceti, so their Lean statements were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** bsw-2026 (arXiv preprint, 2026) is unpublished; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.
