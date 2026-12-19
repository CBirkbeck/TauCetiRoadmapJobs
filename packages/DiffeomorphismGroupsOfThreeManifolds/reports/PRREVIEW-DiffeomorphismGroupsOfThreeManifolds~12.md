# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at 3f064ef)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of one changed line since `848ae0b`: `metadata.toml` gains `core = true`, which is right for a roadmap in geometric topology. The README and `Suggested.lean` are unchanged, the previous review had no finding to carry, and the title and description still describe the head. No small correction, no format note, and nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous report (at `848ae0b`) had no finding (no R-numbered remark), no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `metadata.toml`: `core = true` after `topic = "math.GT"` (the changed line) | the roadmap's subject against the repository README's list of core areas | Headline targets are homotopy types of `Diff(M)` for three-manifolds: topology, a core area; key follows the topic line; no `core = false` | correct | none |
| §1.3 and `isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff`: `O(n+1) → Diff(Sⁿ)` is an equivalence iff `Diff(Dⁿ, ∂)` is contractible (a statement of the folder the core classification rests on) | `n = 1, 2, 3, 4` | `n = 1`: `Diff(D¹, ∂)` convex, contractible; `Diff(S¹) ≃ O(2)`. `n = 2`: Smale, both hold. `n = 3`: Hatcher, both hold. `n = 4`: Watanabe, both fail, as the file's negative statement says | agrees | none |

The rows of the previous reviews stand for every other statement of the folder, as in the previous review, of `848ae0b`: the README and `Suggested.lean` are unchanged.

- Source locators checked against the text in this round: 0; the diff changes no passage of the README or of a docstring, so no target of the seeded sample falls in a changed passage.
- Venues verified for the scope check, from the publishers' records (Crossref) and the arXiv listing pages: 5 (Hatcher 1983; McCullough–Soma 2013; Bamler–Kleiner, J. Amer. Math. Soc. 36; Bamler–Kleiner, J. reine angew. Math.; arXiv:1909.08710, which has no journal record).
- Library declarations opened at the pin: none new; the file is unchanged and the declarations opened in the earlier reviews stand.
- Cross-roadmap citations resolved: the suppliers the README names are checked for presence on main: GeometricTopology, CerfTheory, SingularRicciFlows, AlgebraicTopology, PositiveScalarCurvature and Poincare3D are on main; GeometricTopologyPartII is a new roadmap in an open pull request, cited by section.
- Elaboration: `Suggested.lean` gives fifteen `sorry` warnings and nothing else; no `set_option`.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. The section check is unavailable in this checkout and was not run. No change outside the roadmap folder against the base.
- Title and description read against the head: the title says the pull request adds the roadmap, which it does (51 headings and 18 declarations added, none removed); the change of this round, a metadata key, alters nothing the description states.

Overlap check: read SingularRicciFlows, CerfTheory, GeometricTopology; singular Ricci flows and their long-time theorems are SingularRicciFlows' and are cited by section; nothing else shared. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; the diff changes no prose (one metadata key), so 0 passages compared with 0 sources; largest share Bamler–Kleiner 2019, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023, on Kleiner–Lott's and Bamler–Kleiner's singular Ricci flows. Rests on the README's overview and the introductions of those papers.

Scope: mainstream mathematics — Hatcher, Ann. of Math. 117 (1983); McCullough–Soma, J. Differential Geom. 93 (2013); Bamler–Kleiner, J. Amer. Math. Soc. 36 (2023) and J. reine angew. Math. (2023), all verified in Crossref. Bamler–Kleiner arXiv:1909.08710 is an unpublished preprint, counted with these. No cited author is the pull request's author.

The scope check was made in full, since the previous report has no `Scope:` line. The field: geometric topology and geometric analysis; every headline target is a theorem on the homotopy type of a diffeomorphism group or of a space of metrics. Published mathematics: the venues above; the preprint arXiv:1909.08710 carries the contractibility of the spaces of positive scalar curvature and of constant curvature metrics and the generalized Smale conjecture in full, and its notions (the generalized Smale conjecture, the spaces of metrics) are stated in the refereed J. Amer. Math. Soc. paper, which proves the conjecture for the hyperbolic case and for the spherical space forms other than `S³` and `RP³`. Personal mathematics: the authors of the cited works are Hatcher, Ivanov, Gabai, Hong, Kalliongis, McCullough, Rubinstein, Soma, Bamler, Kleiner, Lott and the authors of the classical background; none is the pull request's author, and the roadmap cites no manuscript or repository of theirs. Importance and fit: the targets are the Smale conjecture and its generalization, which GeometricTopology on main consumes; the lowest rung stands on the pinned Tau Ceti's diffeomorphism groups, isometry groups and geometric structures.

## Not verifiable

- The description's sentence on how the text was drafted and that no human has reviewed it: a statement about the pull request's history, not checkable against the head.
- The venues of Hatcher 1976, Ivanov 1979 and 1984 and Gabai 2001: taken from the README's reference list, not checked against a publisher's record in this round.
- Hanner 1951 itself: recorded as uncertified; untouched.
- Hatcher 1983 and Hatcher 2003 (§§1.3, 3.1–3.4, 8.1): no legal copy read, as in the previous reviews; untouched.
- Dugundji 1951, Hirsch, Palais 1966, Freedman–Hass–Scott 1983, Soma 2006, Weil 1964, Raghunathan, Grove–Karcher 1973, Ivanov 1979 and 1984: not readable from a legal place or not read, as in the previous reviews; untouched.
- The section check: unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- none
