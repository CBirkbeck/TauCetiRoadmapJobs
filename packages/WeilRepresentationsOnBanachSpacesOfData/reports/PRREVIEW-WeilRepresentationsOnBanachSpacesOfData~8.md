# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3298 at ec29acc)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `b61272b`, with the pull request's title and description read against this head. Accepted with no finding: the two rewritten sentences (the *In standard terms* paragraph of 7.2 and 10.9 (a)) now say exactly what 7.3 (a) and 6.4 (c) state, and the description now names the suppliers this roadmap gains and agrees with the head. No small correction; one format note carried over, not blocking. One fact about the family's main source is left to the human reviewers.

## N01 — In 10.8 (b), line 3044, `m(a)` and `n(0, z)` are 5.1's `m(a, g₀)` and `n(c, b)` with empty core and `c = 0`; saying so once would help a reader coming from 5.1. (Carried from the previous review; the line is unchanged.)

## Previous findings

The previous review, of `b61272b`, had no finding (no R-numbered point). Its small corrections and format note:

- C01 — repaired: 10.9 (a) now reads "the transposed lifts carry forms of type `conj e′` to forms of type `conj e`, and … the descents (6.4 (c)) carry forms of type `e′` to forms of type `e`"; 7.2 reads "the transposed lift carries the conjugate types back".
- C02 — repaired: the description's *What changes* now says this roadmap "gains three suppliers, all on main: MetaplecticAutomorphicForms …; AnalyticNumberTheoryPartII (§§5.3g, 5.3h) …; and SmoothRepresentationsOfLocalGroups (§SR.4.3)", and names the sections 10.9 cites.
- N01 — not repaired: 10.8 (b), line 3044, still writes `ω_V(m(a))` and `ω_V(n(0, z))` without relating them to 5.1's `m(a, g₀)`, `n(c, b)`. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 10.9 (a), rewritten sentence (seeded 10.9 neighbour; cites 7.3 (a), 6.4 (c)) | `y` of type `e`; `y′` of type `conj e′`; `y′` of type `e′` | 7.3 (a): arrow `e → e′`, so `L y = 𝔠·θ_φ(conj y)` has type `e′`; exchanged-kernel arrow `conj e′ → conj e`: `L^t` as stated; `conj L^t(conj y′)` type `e` = descent of 6.4 (c) | holds |
| 7.2 *In standard terms*, rewritten sentence | edge of 7.2 (a), `e = e_l`, `e′ = e_{l′}` | edge = half-edge `e_l → e_{l′}` plus, groups exchanged, `conj e_{l′} → conj e_l`: the transposed lift, not the descent (which maps `e_{l′} → e_l`) | holds |
| 7.3 (seeded), unchanged, cited by both changed sentences | 6.4 (c) adjoint | `⟨y′, L y⟩_T = ⟨conj L^t(conj y′), y⟩_S`; with `y′` of type `e′`, `conj y′` has type `conj e′`, `L^t` gives `conj e`, conjugate gives `e`: consistent with (a) | holds |
| Lift convention behind "of the conjugates" | MetaplecticAutomorphicForms §5.6 on `main` | there `θ_φ(f)(g) = ∫θ(g,h;φ)·conj f(h) dh`, conjugate-linear; `L_φ y = ∫θ·y`, so `L_φ y ∝ θ_φ(conj y)` | holds |

The rows of the previous review for the untouched statements stand as in the previous review, of `b61272b`.

- Changed passages read in full: 2 (lines 1945–1947 of 7.2; lines 3069–3071 of 10.9 (a)), with the sections they cite: 6.4 (c) (line 1449), 7.2 (lines 1909–1922), 7.3 (a), (c) (lines 1975–1985), 10.7 (e).
- Uses of "descent" in the README checked after the repair: 6.4 (c), the overview, 7.3 *In standard terms* (adjointness of lift and descent, correct by 6.4 (c)), 8.10 (theta descents of a function, its own definition), 10.9 (a): each now agrees with the definition in 6.4 (c).
- Cross-roadmap citations resolved for the changed text: MetaplecticAutomorphicForms §5.6 on `main` (heading "5.6 Global theta lift" present). The description's list of supplier sections for this roadmap (MetaplecticAutomorphicForms §§0.15, 0.17, 0.18, 3.2a, 3.3, 4.5, 5.1, 5.6, 6.15; AnalyticNumberTheoryPartII §§5.3g, 5.3h; SmoothRepresentationsOfLocalGroups §SR.4.3; AdelicUnitaryGroupsAndAlgebraicModularForms §8.5 (b)–(d); HolomorphicDiscreteSeriesOfUnitaryGroups §§9.4, 9.9) was matched id by id against the README: every one is cited there.
- The pull request's text against this head: title ("a last layer … in 22 roadmaps": this folder plus the 21 others); the bullet on this roadmap in the summary (10.1–10.9, matching the ten added headings and what 10.2, 10.3, 10.4, 10.6, 10.7 state); the *What changes* sentence on its suppliers; the sentence on the corrected 6.15 (c); the statement that each roadmap gains a layer (0 headings removed, 9 layers kept, Layer 10 added; no Lean declaration changed). No sentence contradicted, no change of this folder left unstated.
- Layers: the diff since `b61272b` adds, removes and reorders none; the comparison with the merge base stands (9 layers kept with ids and titles, Layer 10 added).
- Library declarations opened: none; the change touches no Lean and `Suggested.lean` declares nothing (its docstring names the six headlines as not statable). No one-tactic probe applies.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, no UPWARD or CYCLE line. Nothing changed outside the pull request's own folders.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.

Overlap check: read ThetaKernelsForUnitaryDualPairs, MetaplecticAutomorphicForms and DeterminantsOfThetaLiftChains on `main`, and ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and HolomorphicDiscreteSeriesOfUnitaryGroups at this head, as in the previous review; the change touches no shared object. Owners unchanged: the global Weil representation of a unitary pair, its Siegel-parabolic formulas, the unramified correspondence and the Fock model belong to ThetaKernelsForUnitaryDualPairs; the Schrödinger model, theta kernel and global theta lift to MetaplecticAutomorphicForms; this roadmap cites both and states only comparisons. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 2 passages of the change (the sentence of 7.2 and that of 10.9 (a)) compared with the one text they cite, MetaplecticAutomorphicForms §5.6: none shared. The change adds no locator into an external source and adds, removes or reorders no layer, so the arrangement was not compared again; the largest share of the README's locators is [ShortProof] (62 file lines, all in Layers 1–9), not opened this round.

Research link: Layer 10 identifies the route's space of data, Weil representation, theta kernels and lifts with the Schrödinger model, the global Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and global theta lifts (Weil 1964), and 9.3 with the split unramified correspondence (Rallis 1982; Mínguez 2008); rests on the README's overview and Origin lines.

## Not verifiable

- [ShortProof] and the external works on the Origin lines: not opened; the change adds no locator into them and alters no statement taken from them.
- Seeded targets in text the change does not touch or cite (1.1, 3.2, 3.5, 5.1, 5.2, 6.2, 6.9, 6.10, 8.2, 8.6, 8.8, 10.1, 10.6): outside an incremental re-review; 6.4 and 7.3 were read where the changed sentences cite them.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication; the family's scope was decided when it merged. Layer 10, added here, ties the route's objects to the published theory.
