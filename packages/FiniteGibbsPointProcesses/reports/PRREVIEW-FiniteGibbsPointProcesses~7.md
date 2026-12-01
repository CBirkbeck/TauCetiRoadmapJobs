# Review of FiniteGibbsPointProcesses (pull request #3229 at d8cbbf5)

**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review is repaired in the description, and the nine changed lines of the README only turn three mentions of SpatialPointProcessFoundations into links to that roadmap, which is on main with every cited section under the same number. No finding, no small correction and no format note. The choice of owner against the PointProcesses roadmap, a licence and the unread monograph remain with the human reviewers.

## Previous findings

- C01 (previous review; it had no finding R01, R02, …) — repaired: the description now lists "SpatialPointProcessFoundations: §1.1 … §5.4" under "Suppliers, on main" and has "Suppliers, open PRs: none."; the README links the roadmap (lines 41, 919, 965).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `map_toFinset_of_isPoissonPointProcess` (1.2), whose route cites SpatialPointProcessFoundations §§4.3, 5.3, 5.4 through the changed supplier passages | `μ(W) = 0`; `μ(W) = 2`, `n = 0,1,2,3`; factor `1/n!` against `n!` orderings | Supplier §5.3: `J_n = e^{-Λ(W)}/n!·(Λ|_W)ⁿ`. Masses: `1` at `n=0`; `0.1353, 0.2707, 0.2707, 0.1804`, series sums to `1`; §4.3 sums images, matching `poissonConfigLaw` | the cited sections state what the route uses, with the same normalisation as `poissonConfigLaw` | none |

The rows for the untouched statements stand as in the previous review, of `1fb67a8`.

- The change since `1fb67a8` is nine lines of the README (lines 41, 918–920, 965): the name SpatialPointProcessFoundations becomes a relative link and the words "spatial statistics family" leave those three places. No statement, layer, name, section number or locator changed; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved on main: SpatialPointProcessFoundations §§1.1, 1.2, 2.1, 4.3, 5.1, 5.2, 5.3, 5.4 (README headings at lines 75, 104, 154, 348, 375, 408, 429, 460), and its Downstream consumers (lines 783–785) list exactly these sections for this roadmap; the link target `TauCetiRoadmap/SpatialPointProcessFoundations/README.md` exists on main; LangevinAndHamiltonianMonteCarlo is on main.
- Local copies compared again with the supplier's `Suggested.lean` on main: `expNeg`, `IsIntegerValued`, `LocallyFiniteMeasure`, `PointMeasure` agree in body (4 of 4 opened).
- Elaboration of `Suggested.lean` at this head: exit 0, 53 `sorry` warnings, no error and no other warning.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Source locators read against the text: 0. The changed lines carry no locator; the seeded sample falls in untouched passages.
- The one-tactic probe has nothing new to test: no declaration changed.
- The pull request's title and description agree with this head (new roadmap, both suppliers on main, 53 `sorry`, three proved supporting steps, the scoped instance, the repositories).

Overlap check: read MarkovRandomFieldsAndAutoModels, SpatialPointProcessFoundations, PointProcesses, DeterminantalPointProcesses, SimulatedAnnealing, LangevinAndHamiltonianMonteCarlo as in the previous review; the change adds no object. Owners unchanged: carriers, Poisson process, Janossy measures, Mecke: SpatialPointProcessFoundations (cited, on main); `mhKernel`: LangevinAndHamiltonianMonteCarlo (cited); densities, Papangelou intensity, Georgii–Nguyen–Zessin, hard core: this roadmap in the finite-set form, PointProcesses in the point-measure form (for the human reviewers).

Source independence: changed passages only: 3 passages (the three supplier mentions, which are a roadmap name with a link and section numbers) compared with 0 sources, since they carry no source content; largest share Møller and Waagepetersen (2004), 51 of 112 locators as counted by an earlier review; contents not compared with it (text and table of contents not readable), and the arrangement was not compared again since no layer changed.

Research link: Layers 1–4 and 8 state the finite Gibbs and Markov point process theory of Ripley (1977) and Møller and Waagepetersen (2004, 2007); Layer 5 is Dereudre (2019), the finite-volume input to infinite-volume Gibbs point processes; Layer 7 is the Harris theorem as in Hairer and Mattingly (2008). Rests on the README's sources and on the texts of Dereudre and Hairer–Mattingly.

## Not verifiable

- Møller and Waagepetersen (2004): the publisher's page only; no locator into it could be read, as in the previous reviews.
- Møller and Waagepetersen (2007), Ripley (1977), van Lieshout (2000, 2019), Gaetan and Guyon (2010): not readable legally.
- Dereudre (2019): read by an earlier review in the arXiv version, numbered 1–5 where the README has 5.1–5.5; the printed page 189 was not confirmed.

Automatic checks set aside as false positives: the five mentions of the PointProcesses roadmap name it as a boundary and say it is not consumed, so it is not cited as a supplier; the section comment "Upstream names used in the README" at the end of `Suggested.lean` has no declaration under it, but heads a list of `#check` lines that pin library names, which the form allows.

## Source issues

- none

## For the human reviewers

- Ownership: the PointProcesses roadmap (#417, Layer 5) states densities, Papangelou intensity, Georgii–Nguyen–Zessin and hard core on `PointMeasure S`; this one on `Finset S` (README, Scope and ownership). Which form is the library's is yours to decide.
- Licence: the README's Prior formalization says `Suggested.lean` shares names and statements with `MSSS/GibbsPointProcesses/` of github.com/bjbraams/lean-MSSS at commit 6826ba2 (the author's own repository); its licence was not read.
- Licence: the README also cites or4nge19/MCMC and or4nge19/GibbsMeasure (both Apache-2.0 on their pages) as related proofs of 7.2, 7.3 and the combinatorics of 3.1; it does not say the Lean is adapted from them.
- Not tested: Møller and Waagepetersen (2004), the source with the largest share of locators (51 of 112), could not be read, nor its table of contents; wording and arrangement were not compared with it.
