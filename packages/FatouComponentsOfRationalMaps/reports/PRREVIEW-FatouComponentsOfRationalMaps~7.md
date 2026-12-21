# Review of FatouComponentsOfRationalMaps (pull request #7280 at 10d2611)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `dea87c1`, whose review accepted it with no findings, so this round read the pull request's title and description against the folder's change and this head. What they say of this folder holds: it came to `main` with #7223, it is revised and not added, and its change is two small corrections with no blocking one (a sentence and two names on the `*Needs:*` line of §0.1, and the argument of one Check of §5.1), with no section, declaration or supplier roadmap added, removed or renumbered. Accepted, with no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `dea87c1` had no finding, small correction or format note to repair.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1, `∑_z (e_f(z) − 1) = 2d − 2` for `d ≥ 1` (the statement the description's "2 small" rests on) | `z^d`, `d ≥ 1`; `z + 1/z`; `d = 1` | `0` and `∞` each `e = d`: `2(d − 1) = 2d − 2`; critical `±1`, `e = 2` each: `2 = 2·2 − 2`; Möbius: `0 = 0` | holds | none |
| §0.1, cited declarations at the pin | grep of the pinned Tau Ceti | theorem in `Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`; `ramificationDegree f = ∑ᶠ x, (localMultiplicity f x − 1)` in `Ramification.lean`; `ofMDifferentiable` used in `Polynomial.lean` | present | none |
| Description: row of this roadmap (`#7223`, 0 blocking, 2 small) | diff against the merge base `7bd4391` | 1 file, 11 insertions, 4 deletions, two passages (§0.1, a Check of §5.1); folder added on `main` by the commit of #7223 | agrees | none |
| Description: "(in 21 files)", "Lean files change in docstrings only, except four" | diffstat of the pull request | 21 roadmap files and one fingerprint record; this folder's `Suggested.lean` unchanged | agrees for this folder | none |
| Description: "No section id and no `*Needs:*` id is renumbered" | headings and layers, merge base against head | 0 headings removed or added; 6 layers, none removed, retitled or added | agrees | none |

The rows of the previous review for the statements of §§0.1 and 5.1 stand as in the previous review, of `dea87c1`: the folder has not changed since.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticDynamics §§0.18, 0.19, 0.21, 0.31, 0.33, 2.18 | yes | yes | headings present; the supplier's README at this head is that of `main` |
| 0.1, 5.1 | ArithmeticDynamics §§2.23a, 2.28a | yes | yes | as above |

- Source locators checked against the text: none; no passage changed since `dea87c1`, and the two passages changed against `main` carry no locator.
- Library declarations opened at the Tau Ceti pin: 3 (`ramificationDegree_eq_two_mul_degree_sub_two`, `ramificationDegree`, `FiniteHolomorphicMap.ofMDifferentiable`).
- Cross-roadmap citations resolved: 8 ArithmeticDynamics sections, by heading, on `main`.
- Fingerprint record: §0.1 `strengthened` (a new claim and two declarations on its `*Needs:*` line) and §5.1 `editorial` (only the argument of a Check); both kinds are right, and the check reads them as recorded.
- Dependency check: `depcheck: 64 roadmaps, 229 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7`. Sign check: 0 problems.
- Elaboration: `Suggested.lean` elaborates with 14 `sorry` warnings and no error. Every automatic check passed; `metadata.toml` has `core = true`.
- Pull request text: the title, the opening paragraphs, this roadmap's row of the table and the closing paragraph on Lean files and ids were read against the diff; none names a change this folder lacks, and the folder has no change they leave unstated of the kinds a reader must know (no roadmap added, no section, declaration or supplier roadmap added or dropped).

Overlap check: read QuasiconformalDeformationsOfRationalMaps, ArithmeticDynamics, PlanarQuasiconformalMaps and the listing for DiscSelfMapsAndDenjoyWolff, BlochLandauAndSchottky, ConformalMapping; nothing shared beyond what the previous review recorded (the multiset of critical points is ArithmeticDynamics §0.31's, the count `2d − 2` is Tau Ceti's theorem, both cited; the rotation number of a Siegel disc is owned here).

Source independence: changed passages only — no passage changed since `dea87c1`, so none was compared; largest share Milnor, *Dynamics in One Complex Variable*; contents not compared again, because no layer is added, removed or reordered.

Research link: Layers 3 and 5 supply the classification of periodic Fatou components and Baker's lemma that McMullen–Sullivan (1998) and Zakeri (2002) use for Sullivan's no-wandering-domains theorem, which QuasiconformalDeformationsOfRationalMaps consumes; this rests on the README and its references.

Scope: mainstream mathematics — Milnor, *Dynamics in One Complex Variable*, 3rd ed., Annals of Mathematics Studies 160, Princeton University Press, 2006, and McMullen–Sullivan, Adv. Math. 135 (1998), 351–395; both verified on the publisher's and journal records. The change adds no section, target or source, and no source author matches the pull request's author.

## Not verifiable

- The description's "repaired after review, not re-reviewed" for this roadmap's state when #7223 merged: the review history of #7223 was not read.
- The seeded sample of source locators: none falls in a changed passage, and no source text was opened this round.

## Source issues

- none

## For the human reviewers

- none
