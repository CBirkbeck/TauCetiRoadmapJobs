# Review of FatouComponentsOfRationalMaps (pull request #7280 at cc81feb)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `10d2611`, whose review accepted it with no findings, so this round read the pull request's title and description, which changed since, against the folder's change and this head. What they say of this folder holds: it came to `main` with #7223, it is revised and not added, and its change is two small corrections with no blocking one (the count `2d − 2` of critical points and two Tau Ceti names in §0.1, and the argument of one Check of §5.1), with no section, declaration or supplier roadmap added, removed or renumbered. Accepted, with no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `10d2611` had no finding, small correction or format note to repair.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1, `∑_z (e_f(z) − 1) = 2d − 2` for `d ≥ 1` (the statement the description's "2 small" rests on) | `z^d`; `z² + c`; `d = 1` | `0`, `∞` each `e = d`: `2(d − 1) = 2d − 2`; critical `0`, `∞`, `e = 2` each: `2 = 2·2 − 2`; Möbius: `0 = 0` | holds | none |
| §0.1, the two cited Tau Ceti declarations at the pin | grep of the pinned Tau Ceti | theorem in `Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`; `FiniteHolomorphicMap.ofMDifferentiable` in `RiemannSurface/Degree.lean`; `ramificationDegree f = ∑ᶠ x, (localMultiplicity f x − 1)` in `Ramification.lean` | present | none |
| Description: row of this roadmap (`#7223`, 0 blocking, 2 small) | diff against the merge base `a13636c` | 1 file, 11 insertions, 4 deletions, two passages (§0.1, a Check of §5.1); folder added on `main` by the commit of #7223 | agrees | none |
| Description: "(in 22 files)", "Six Lean files change" | diffstat of the pull request | 22 files under `TauCetiRoadmap/` and one fingerprint record; 6 `Suggested.lean` files, this folder's not among them | agrees | none |
| Description: "No section id and no `*Needs:*` id is renumbered" | headings and layers, merge base against head | 0 headings removed or added; 6 layers, none removed, retitled or added; 0 Lean declarations removed, added or restated | agrees for this folder | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `10d2611`: the folder has not changed since.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticDynamics §§0.18, 0.19, 0.21, 0.31, 0.33, 2.18 | yes | yes | headings present; the pull request does not change the supplier's folder |
| 0.1, 5.1 | ArithmeticDynamics §§2.23a, 2.28a | yes | yes | as above |

- Source locators checked against the text: none; no passage changed since `10d2611`, and the two passages changed against `main` carry no locator.
- Library declarations opened at the Tau Ceti pin: 3 (`ramificationDegree_eq_two_mul_degree_sub_two`, `ramificationDegree`, `FiniteHolomorphicMap.ofMDifferentiable`).
- Cross-roadmap citations resolved: 8 ArithmeticDynamics sections, by heading.
- Fingerprint record: §0.1 `strengthened` (a new claim and two declarations on its `*Needs:*` line) and §5.1 `editorial` (only the argument of a Check, same claim); both kinds are right, and the check reads them as recorded.
- Dependency check: `depcheck: 154 roadmaps, 796 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against a13636c29e86`.
- Elaboration: `Suggested.lean` elaborates with 14 `sorry` warnings, no other message and no error. Every automatic check passed; `metadata.toml` has `core = true`.
- Pull request text: the title, the opening paragraphs, this roadmap's row of the table, the paragraph on the Lean files and the closing sentences on ids were read against the diff; none names a change this folder lacks, and the folder has no change they leave unstated of the kinds a reader must know (no roadmap added, no section, declaration or supplier roadmap added or dropped). Another open pull request that touches this folder merges cleanly with this head.
- Filed text: none found.

Overlap check: read QuasiconformalDeformationsOfRationalMaps, PlanarQuasiconformalMaps, ConformalMapping and the listing for BlochLandauAndSchottky; nothing shared beyond what the earlier reviews recorded (the multiset of critical points is ArithmeticDynamics §0.31's, the count `2d − 2` is Tau Ceti's theorem, both cited; the rotation number of a Siegel disc is owned here).

Source independence: changed passages only — no passage changed since `10d2611`, so none was compared; largest share Milnor, *Dynamics in One Complex Variable*; contents not compared again, because no layer is added, removed or reordered.

Research link: Layers 3 and 5 supply the classification of periodic Fatou components and Baker's lemma that McMullen–Sullivan (1998) and Zakeri (2002) use for Sullivan's no-wandering-domains theorem, which QuasiconformalDeformationsOfRationalMaps consumes; this rests on the README and its references.

Scope: mainstream mathematics — Milnor, *Dynamics in One Complex Variable*, 3rd ed., Annals of Mathematics Studies 160, Princeton University Press, 2006, and McMullen–Sullivan, Adv. Math. 135 (1998), 351–395; both verified on the publisher's and journal records. The change adds no section, target or source, and no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's "repaired after review, not re-reviewed" for this roadmap's state when #7223 merged: the review history of #7223 was not read.
- The seeded sample of source locators: none falls in a changed passage, and no source text was opened this round.

## Source issues

- none

## For the human reviewers

- none
