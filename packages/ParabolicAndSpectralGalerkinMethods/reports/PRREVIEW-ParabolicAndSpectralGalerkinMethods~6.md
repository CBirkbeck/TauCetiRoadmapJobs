# Review of ParabolicAndSpectralGalerkinMethods (pull request #3259 at 47da325)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The only change since the last review is the wording of two sentences that name FastAndNonequispacedFourierTransforms, which no longer call it "the open roadmap"; both sentences still describe that roadmap's §§5.2–5.3 correctly, and no statement, locator or supplier changed. Four of the five books still cannot be read legally, so their locators and the defects attributed to Shen–Tang–Wang remain for the human reviewers.

## Previous findings

- N01 — repaired: README 5.2 (line 465) now reads "FastAndNonequispacedFourierTransforms §5.3 states the estimate with an unspecified constant, in the full norms, for its band `−N ≤ k < N`", and Scope and ownership (lines 692–693) cites "FastAndNonequispacedFourierTransforms §§5.2–5.3".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 Sobolev-norm bullet, the cited FastAndNonequispacedFourierTransforms §5.3 | that roadmap's README at its open head, §5.3 truncation and interpolation bullet; termwise inequality at `N = 1`, `k = 2`, `l = 0`, `m = 1` | cited text: "there is C", full norms `‖·‖ₗ`, `1 ≤ m`, `l ≤ m`, band `−N ≤ k < N` (§5.2); here `|k|^{2l} = 1 ≤ N^{2(l−m)}|k|^{2m} = 4` | the sentence describes the cited section correctly; constant `1` holds termwise | none |
| Scope and ownership, "interpolant on the band −N ≤ k < N … integer order m ≥ 1 are … §§5.2–5.3" | §5.2 at `N = 1` | cited §5.2: nodes `0, π`, band `{−1, 0}`, 2 coefficients for 2 nodes; the symmetric band of Layer 5 has `2N + 1 = 3` frequencies with halved ends, a different object | the boundary is as stated; nothing consumed | none |

The rows for the untouched statements stand as in the previous review, of `d0d86da`.

- The diff changes two sentences of `README.md` and nothing in `Suggested.lean`; no source locator, statement, Check or `*Needs:*` line is touched.
- Cross-roadmap citations resolved: FastAndNonequispacedFourierTransforms §5.2 and §5.3 at its open head (a new roadmap, cited as a scope boundary, not a supplier; the description says so and names it as open).
- Seeded sample: of its targets the diff touches only 5.2, in the sentence about the neighbouring roadmap; the Shen–Tang–Wang and Canuto et al. locators in that bullet are unchanged and unreadable (below).
- Elaboration of `Suggested.lean` at the pins: no error, 35 `sorry` warnings, no other warning, as before.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No file outside the folder is changed.
- Title and description against this head: unchanged content (36 headlines with a Lean name, 35 `sorry`, suppliers all on main, FastAndNonequispacedFourierTransforms §§5.2–5.3 named as an open scope boundary); nothing to correct.
- Padding and headline coverage: no declaration added or removed; as in the previous review.

Overlap check: read ZerosOfOrthogonalPolynomials, GalerkinMethodsAndLagrangeFiniteElements, FastAndNonequispacedFourierTransforms (§§5.2–5.3 and scope); the Jacobi orthogonality and identification are owned by ZerosOfOrthogonalPolynomials §1.3 (on main) and cited; the truncation and interpolation errors on the band `−N ≤ k < N` are owned by FastAndNonequispacedFourierTransforms and not stated here; nothing else shared.

Source independence: changed passages only; the diff adds no source locator and no passage that restates a source (two sentences naming a neighbouring roadmap were reworded), so 0 passages were compared with sources; largest share Thomée, 43 of 83 mentions of a source by name; its text and table of contents could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–4 are the standard a priori theory of Thomée (2006) and Ern–Guermond (2021) for parabolic Galerkin methods; Layers 5–7 the spectral approximation theory of Shen–Tang–Wang (2011) and Canuto et al. (2006); the README names reduced-order models, parallel-in-time and Radau IIA methods as users. Rests on the README.

## Not verifiable

- Thomée, every locator: no legal copy found.
- Shen–Tang–Wang, Canuto et al. and Bartels, every locator, and the defects the README attributes to Shen–Tang–Wang: paywalled.
- Ern–Guermond III, printed page 153 of the Springer volume: the open text has other page numbers, as the References say.

## Source issues

- none

## For the human reviewers

- **Not tested.** Thomée (2006), the source with the largest share of locators, and Shen–Tang–Wang (2011) could not be read: wording and arrangement were not compared with either.
- **Licence.** README "Prior formalization" says `IsDGHeatStep` has the same definition as in `NASC/TimeDependentGalerkin.lean` of github.com/bjbraams/lean-NASC (the pull request author's repository); its licence was not read.
- **Source errata.** README Conventions and 5.2, and the description, assert four defects in Shen–Tang–Wang (the constant of Theorem 2.2; `m`-independence in Theorems 3.38, 3.44, 4.1); none could be checked against the book.
- **Neighbouring text.** `TauCetiRoadmap/ZerosOfOrthogonalPolynomials/README.md` on main (lines 156–160, 534, 559) says this roadmap states the two Jacobi facts in its 6.1 and gives this pull request's number; at this head they are cited, so those sentences are out of date.
