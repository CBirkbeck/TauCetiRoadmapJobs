# Review of RankOneConverse (pull request #7284 at 26b4db1)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains; the folder is unchanged since `b41d2ab`, and the title and description accurately describe its two citation edits against main. One inherited small correction remains, with no format notes; the previous licence question remains for human review. The independent rerun checking that section prerequisites resolve and contain no cycles timed out; the worker’s check of those requirements at this head passed.

## C01 — Untouched text: README supplier contracts retain seven requests without supplying section citations

In `TauCetiRoadmap/RankOneConverse/README.md`, lines 498, 502, 504, 528, 551, 568 and 580, the contracts still request the rational Kummer comparison, ordinary parity, strict anticyclotomic control, unramified augmentation divisor, Wan period comparison, full forward theorem and analytic products. Their consumers still lack citations to sections supplying these requested extensions.

These passages are unchanged from the merge base and are outside this pull request's repair scope. A separate pull request could state each extension at the end of the relevant supplier layer and cite it, or state it here when specific to this roadmap.

## Previous findings

- The previous report had no R finding.
- C01 — not repaired: the seven requests remain at README lines 498, 502, 504, 528, 551, 568 and 580; carried above as a nonblocking correction to untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AL.3.2.3 character-twist local factor, cited by §4.1 | q=5, s=1, unramified Satake roots (2,3), quadratic value β=1 or −1 | Product: 25/6, 25/56; reciprocal polynomial 1/(1−5β/5+6β²/25): 25/6, 25/56 | Equal; all denominators nonzero | none |

The rows for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | main and head | yes: character factors and local functional equation | identical texts |
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | main and head | yes: standard continuation and functional equation | identical texts |
| §4.1; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | main and head | yes: local pair factors, including character twists | identical texts |
| §4.1; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | main and head | yes: local functional equation and epsilon factor | identical texts |
| Supplier contract, line 578 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | main and head | yes: global pair functional equation | identical texts |
| §4.1; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 | main and head | yes: analytic continuation, functional equation and root number | GL₂×GL₁ excludes the pole case; identical texts |

- Changes: 0 folder lines since `b41d2ab`; against the merge base, only README lines 269 and 578 change. No section, target, source, supplier or Lean declaration is added or removed.
- PR text: the title and the bullet beginning “Narrow prerequisite citations” accurately describe this folder; every changed path outside it belongs to the pull request's declared scope.
- Citations: 6 supplier sections reopened on main and at the head; the four other roadmap changes since `b41d2ab` touch no direct citation from this folder. No source locator or library declaration required a fresh audit.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; the seven gaps are inherited. Dependency rerun, exit 0: `depcheck: 169 roadmaps, 966 edges, 0 problem(s)`.
- Section rerun, exit 1: `sections: the check itself failed (.github/scripts/check_sections.py did not finish within 300 s); nothing was checked, and this is not a finding against the roadmap`.
- Direct Lean elaboration: exit 0, only two `sorry` warnings (lines 69 and 84); all 3 supplied elaborated signatures agree with §4.1 and retain their binders. No theorem changed, so the earlier padding assessment stands.
- Core metadata: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Overlap check: the previous assessment of RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems and RationalTwoTorsionTwoConverse stands. RankOneConverse owns §4.1's prescribed-twist nonvanishing, consumed by RankZeroOneBSDPartII and RationalTwoTorsionTwoConverse; no new object or ownership change occurs. The previously assessed overlap with #3403 is unchanged.

Source independence: changed passages only; 0 source passages compared with 0 sources because the folder has no changed passages. The largest locator share remains skinner-2020; no layer was added, removed or reordered, so the previous arrangement assessment stands. bfh-1990 remains unread.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); the changed citations supply the functional equation and root number of the quadratic twists in the nonvanishing theorem of §4.1. Rests on skinner-2020 and the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are carried by Skinner, Annals of Mathematics 191 (2020), 329–354 (verified from the article's title page) and Bump–Friedberg–Hoffstein, Inventiones Mathematicae 102 (1990), 543–618 (venue from its DOI as the README gives it; text not read).

## Not verifiable

- The independent rerun checking that section prerequisites resolve and contain no cycles timed out after 300 seconds and checked nothing; the worker’s successful check at this head remains the available evidence that the sections can be ordered for implementation.
- The fingerprint report could not be made (the check failed or ran out of time); the record's classifications were not inferred.
- bfh-1990 remains settled as uncertified; its unchanged theorem was not reopened.
- The seeded targets are outside the changed passages; their earlier review stands.

## Source issues

- none

## For the human reviewers

- **Licence.** bsw-2026 (arXiv preprint, 2026) is unpublished; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.
