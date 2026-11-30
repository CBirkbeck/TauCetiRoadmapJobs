# Review of FiniteGibbsPointProcesses (pull request #3229 at 1fb67a8)

**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review is repaired, the single changed sentence of 1.3 is now true in every case, and no finding remains. There is one small correction, to the pull request's description (its supplier SpatialPointProcessFoundations is now on main, not in an open pull request), and no format note; neither blocks. The choice of owner against the PointProcesses roadmap, a licence and the unread monograph remain with the human reviewers.

## C01 — The description still lists SpatialPointProcessFoundations as a supplier in an open pull request; it is on main

The description says "Suppliers, open PRs: - #3223 SpatialPointProcessFoundations", and its dependency block has "suppliers still open; they merge first". SpatialPointProcessFoundations is now a roadmap on main (`TauCetiRoadmap/SpatialPointProcessFoundations/README.md`), and the sections this roadmap cites are there under the same numbers: 1.1, 1.2, 2.1, 4.3, 5.1, 5.2, 5.3, 5.4. A reader of the description would wait for a merge that has happened. Moving the entry under "Suppliers, on main" (as "SpatialPointProcessFoundations §§1.1, 1.2, 4.3, 5.1–5.4", without the pull-request number) and leaving "Suppliers, open PRs" empty or out would be right; the README needs no change.

## Previous findings

- C01 (previous review; it had no finding R01, R02, …) — repaired: "either `f(∅) = 0`, or the factor that reaches the first prefix with `f = 0` is `0`" (README line 260); the repair changes nothing else.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `eq_mul_prod_papangelou` (1.3), the changed justification of the case `f({x₁,…,xₙ}) = 0` | `[a]`, `f(∅)=1`, `f({a})=0`; `[a,b]`, `f({a})=0`; `[a,b]`, `f(∅)=1`, `f({a})=2`, `f({a,b})=0`; `[a,a,b]` same `f`; `f(∅)=0` | factor 1 is `0/1=0`, product `0`; factor 1 `0`, `f({a,b})=0` by heredity; factors `2`, `0/2=0`; factors `2`, `2/2=1`, `0`; `f(∅)=0` and `f ≡ 0` by heredity | the sentence holds: the first zero prefix `k ≥ 1` has `f(prefix k−1) ≠ 0`, factor `k` is `0/f(prefix k−1) = 0` | none |

The rows for the untouched statements stand as in the previous review, of `0cd9a6a`.

- The change since `0cd9a6a` is one sentence of the README (line 260); `Suggested.lean` is unchanged, and `eq_mul_prod_papangelou` (lines 190–192) with `papangelou` (lines 185–186: `0` where `f x = 0`, else `f (insert ξ x) / f x`) was read against the sentence. A repeated entry cannot be the first zero prefix, since it leaves the set unchanged.
- Elaboration of `Suggested.lean` at this head: exit 0, 53 `sorry` warnings, no error and no other warning.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Cross-roadmap citations resolved again: SpatialPointProcessFoundations §§1.1, 1.2, 2.1, 4.3, 5.1–5.4 on main (README headings at lines 75, 104, 154, 348, 375, 408, 429, 460); LangevinAndHamiltonianMonteCarlo is on main.
- Source locators read against the text: 0. The changed sentence carries no locator of its own; the seeded sample falls in untouched passages.
- No statement, layer, name or supplier citation changed; the one-tactic probe has nothing new to test (`eq_mul_prod_papangelou` needs an induction with heredity, as before).
- The pull request's description agrees with this head except for C01 (53 `sorry`, three proved supporting steps, the scoped instance, the repositories: unchanged).

Overlap check: read MarkovRandomFieldsAndAutoModels, SpatialPointProcessFoundations, PointProcesses, DeterminantalPointProcesses, SimulatedAnnealing, LangevinAndHamiltonianMonteCarlo as in the previous review; the change adds no object. Owners unchanged: carriers, Poisson process, Janossy measures, Mecke: SpatialPointProcessFoundations (cited, now on main); `mhKernel`: LangevinAndHamiltonianMonteCarlo (cited); densities, Papangelou intensity, Georgii–Nguyen–Zessin, hard core: this roadmap in the finite-set form, PointProcesses in the point-measure form (for the human reviewers).

Source independence: changed passages only: 1 passage (the justification in 1.3, the roadmap's own argument about its convention `papangelou = 0` where `f = 0`) compared with 0 sources, since none of the sources that state the factorisation is readable; largest share Møller and Waagepetersen (2004), 51 of 112 locators as counted by an earlier review; contents not compared with it (text and table of contents not readable), and the arrangement was not compared again since no layer changed.

Research link: Layers 1–4 and 8 state the finite Gibbs and Markov point process theory of Ripley (1977) and Møller and Waagepetersen (2004, 2007); Layer 5 is Dereudre (2019), the finite-volume input to infinite-volume Gibbs point processes; Layer 7 is the Harris theorem as in Hairer and Mattingly (2008). Rests on the README's sources and on the texts of Dereudre and Hairer–Mattingly.

## Not verifiable

- Møller and Waagepetersen (2004): the publisher's page only; no locator into it could be read, as in the previous reviews.
- Møller and Waagepetersen (2007), Ripley (1977), van Lieshout (2000, 2019), Gaetan and Guyon (2010): not readable legally. The locators beside the changed sentence (van Lieshout (2019), Theorem 4.3, p. 109; Møller and Waagepetersen, remark after (6.9)) were not read.
- Dereudre (2019): read by the previous review in the arXiv version, numbered 1–5 where the README has 5.1–5.5; the printed page 189 was not confirmed.

Automatic checks set aside as false positives: the five mentions of the PointProcesses roadmap name it as a boundary and say it is not consumed, so it is not cited as a supplier; the section comment "Upstream names used in the README" at the end of `Suggested.lean` has no declaration under it, but heads a list of `#check` lines that pin library names, which the form allows.

## Source issues

- none

## For the human reviewers

- Ownership: the PointProcesses roadmap (#417, Layer 5) states densities, Papangelou intensity, Georgii–Nguyen–Zessin and hard core on `PointMeasure S`; this one on `Finset S` (README, Scope and ownership). Which form is the library's is yours to decide.
- Licence: the README's Prior formalization says `Suggested.lean` shares names and statements with `MSSS/GibbsPointProcesses/` of github.com/bjbraams/lean-MSSS at commit 6826ba2 (the author's own repository); its licence was not read.
- Licence: the README also cites or4nge19/MCMC and or4nge19/GibbsMeasure (both Apache-2.0 on their pages) as related proofs of 7.2, 7.3 and the combinatorics of 3.1; it does not say the Lean is adapted from them.
- Not tested: Møller and Waagepetersen (2004), the source with the largest share of locators (51 of 112), could not be read, nor its table of contents; wording and arrangement were not compared with it.
