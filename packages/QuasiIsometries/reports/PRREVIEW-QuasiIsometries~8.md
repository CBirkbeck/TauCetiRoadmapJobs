# Review of QuasiIsometries (pull request #6800 at e954f57)
**Verdict:** needs changes

**Summary.** Changes remain necessary because the duplicated ownership with CoarseGeometryOfGroupsDictionary on main is unchanged. The citation repairs introduce no new mathematical problem; the previous small correction and one format note are repaired. There are no small corrections and one remaining format note. The three human-review questions below are carried forward.

## R01 (P2) — The roadmap still owns material already owned by CoarseGeometryOfGroupsDictionary on main

Implementers would build competing versions of quasi-isometries, word metrics and action predicates. In `TauCetiRoadmap/QuasiIsometries/README.md`, line 712, “**Owned here.** Coarse Lipschitz and anti-Lipschitz maps, finite distance of maps” still opens the ownership claim, and the file never cites CoarseGeometryOfGroupsDictionary. On main, `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/README.md`, lines 1264–1273, identifies the overlap explicitly: §§1.1–1.5 here correspond to its §§1.1–1.2; §2.3 to its §1.3; §§3.1–3.3, the homomorphism clause of §3.4 and §5.1 to its §1.4; §4.1 to its §§2.1–2.2. These sections actually state the objects. Its `Suggested.lean`, lines 70 and 77, states the Cayley-distance identity and finite change-of-generators bound also requested here at lines 151 and 163. AsymptoticDimension on main already cites this roadmap's word-metric sections (`TauCetiRoadmap/AsymptoticDimension/README.md`, line 305), so removing their ids would break consumers.

Keep the ids, cite the Dictionary for the shared definitions and facts, and retain targets only for the additional generality and results it does not supply. Explain the differing constants and quasi-dense-range convention through comparison with its §1.2. Add those supplier citations to the relevant needs and supplier contracts, and correct the ownership paragraph. Remove the duplicated Cayley-distance and finite change-of-generators acceptance targets; retain simple definitions needed to state this roadmap's headlines. The unrestricted, uniformly bounded-generator comparison may stay if its distinction from the Dictionary's finite-family statement is made explicit. The new source citations do not resolve this ownership issue.

## N01 — Two sections still have no source locator

In `TauCetiRoadmap/QuasiIsometries/README.md`, §§2.2 and 5.3 (lines 305 and 655) still give no literature locator. Adding locators would complete the remaining part of the previous note.

## Previous findings

- R01 — not repaired: the ownership paragraph at line 712 is unchanged and the README still never names CoarseGeometryOfGroupsDictionary; retained as R01.
- C01 — repaired: §4.3, lines 557–559, distinguishes the pulled-back pseudometric in Theorem 4.C.5(1) from the word-metric comparison using Proposition 3.B.9(2).
- N01 — repaired: §2.1 now says “compare” and explains that Proposition 3.B.9(1) assumes a bound at every scale.
- N02 — partly repaired: §§3.4, 4.2 and 5.1 gained locators; §§2.2 and 5.3 still have none, retained as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 coarse bounds (R01) | `f(x)=2x` on `ℝ` | Image distance `2d`; upper bound `2d`; inverse bound `½(2d)=d` | Same coarse notions, convertible constants | R01 |
| §1.2 finite distance (R01) | Translation by 1; dilation by 2 | Translation displacement `1`; dilation displacement at `n` is `n`, unbounded | Same closeness relation | R01 |
| §1.3 embeddings (R01) | Dilation by 2, `c=2,b=0` | Image distance `2d`; bounds `d/2 ≤ 2d ≤ 2d` | Shared object | R01 |
| §1.4 quasi-inverses (R01) | `ℤ ↪ ℝ`, floor map back | Floor after inclusion error `0`; inclusion after floor error `<1`; image density radius `½` | Both definitions apply | R01 |
| §1.5 quasi-isometric spaces (R01) | Two-point unit metric and point | Collapsed distance `0`; source distance `≤1`; inverse errors `≤1` | Both relations hold | R01 |
| §2.1 criterion | `ℤ`, `r=L=1,C=0`, `f(n)=3n,K=3` | Chain length `|m−n|`; image distance `3|m−n|`; bound `KLd+KC=3|m−n|` | Single-scale bound suffices | Citation clarified |
| §2.3 quasi-geodesics (R01) | `γ(t)=2t` | Image distance `2|s−t|`; bounds `|s−t|/2 ≤ 2|s−t| ≤ 2|s−t|` | Shared notion | R01 |
| §3.1 word metric (R01) | `ℤ`, generators `2,3` | `|1|=2` from `3−2`; `d(0,1)=2` | Same metric | R01 |
| §3.2 Cayley distance (R01) | `S₃`, generators `(12),(23)`, vertices `1,(123)` | A two-edge path; no one-edge path; word length `2` | Both distances `2` | R01 |
| §3.3 generator comparison (R01) | `ℤ`, `P=(1)`, `Q=(2,3)`, element `3` | `Q`-length `1`; `K=2`; bound `K·P`-length `6` | Same finite comparison | R01 |
| §3.4 homomorphism | `ℤ → ℤ`, `n ↦ 3n`, standard generators | Image distance `3|m−n|`; Lipschitz bound `3|m−n|`; zero homomorphism gives `0=0` | Stronger Lipschitz form follows from generators | Comparison locator valid |
| §4.1 action predicates (R01) | `ℤ` translating `ℝ`, `B=[0,1]` | Intersecting translates `{-1,0,1}`; translates cover `ℝ`; point stabiliser `{0}` | Same properness and coboundedness | R01 |
| §4.2 generation | `ℤ` translating `ℝ`, `s=[0,1],r=1` | `B=[−1,2]`; `S={−3,…,3}` has 7 elements and contains generator `1` | Finite generation; discrete compact sets are finite | Locator valid |
| §4.3 orbit/word comparison | Same action, basepoint 0, generators `2,3` | Orbit distance from `0` to `1` is `1`; word distance `2`; bounds `d/3 ≤ d_P ≤ 2d` | Metrics differ but are quasi-isometric | C01 repaired |
| §5.1 independence of generators (R01) | `ℤ`, `P=(1),Q=(2,3)`, element `6` | `d_P(0,6)=6`, `d_Q(0,6)=2`; bounds `6/3 ≤ 2 ≤ 2·6` | Corollary 4.B.11 supports independence | R01 remains |

The rows for untouched statements stand as in the previous review, of `d4a2c11`.

- Source checks: five changed passages against four locators in cornulierHarpe16, arXiv v4: Proposition 3.B.9(1–2), Proposition 4.B.10(1), Corollary 4.B.11 and Theorem 4.C.5(1); Definition 4.C.1 and Proposition 4.B.8 read for their hypotheses and comparison.
- Pinned library declarations checked for the nine-name scanner result: `Mathlib/Geometry/Group/WordMetric.lean`, lines 78, 95, 126; `Mathlib/Geometry/Group/WordProd.lean`, line 68; `Mathlib/GroupTheory/Generators.lean`, line 159; `TauCeti/GroupTheory/FreeGroup/Schreier.lean`, line 93. The other three names are explicitly proposed.
- No Lean declaration changed. The two flagged action-class signatures intentionally use only `SMul` and `Bornology`; no metric or group hypothesis is needed to state their fields.
- No changed section adds or changes a cross-roadmap supplier citation; the ownership passages and corresponding Dictionary declarations on main were reread for R01.
- Automatic checks: the only reported failure is the nine-name form check set aside below; no supplier-gap failure. Dependency rerun: `depcheck: 68 roadmaps, 246 edges, 0 problem(s)`. Section rerun: `sections: 0 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Targeted build and direct Lean elaboration both passed, with 21 `sorry` warnings and no other warnings. No changes outside the folder; the reviewed worktree remains unchanged.
- Pull request title and description checked against this head: still accurately describe the new folder, declarations and unresolved overlap; these citation repairs make no descriptive claim obsolete.
- Filed text: none found.

Overlap check: reread CoarseGeometryOfGroupsDictionary and AsymptoticDimension on main, and ThompsonGroupF's scope of results; the open HyperbolicGroups, EndsOfGroups, GrowthOfGroups, DehnFunctions, GromovHyperbolicGroups and LamplighterGroups stand as read previously, with no affected ownership change. Shared coarse maps, quasi-geodesics, word metrics and action predicates belong to CoarseGeometryOfGroupsDictionary (R01); AsymptoticDimension and ThompsonGroupF introduce no competing owner of the changed results.

Source independence: changed passages only; five passages compared with one source, cornulierHarpe16; no copied expression or reused source material found. The previous largest-share source, clayMargalit17 (13 locators in that review), remains unread. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: the Švarc–Milnor lemma (Švarc 1955; Milnor 1968) is the entry point of quasi-isometry invariants of groups; the README names Dehn functions, hyperbolicity, ends, growth and asymptotic dimension as consumers, and AsymptoticDimension on main cites it. Rests on the README and on main.

Scope: mainstream mathematics — geometric group theory; headline targets in Clay–Margalit (eds.), Princeton University Press 2017, Bridson–Haefliger and Löh, Springer 1999 and 2017 (Springer DOI prefix), Cornulier–de la Harpe, EMS 2016 (arXiv text read, Theorem 4.C.5), Milnor, J. Differential Geom. 2 (1968) (Project Euclid record). No cited manuscript is the pull request author's.

## Not verifiable

- Agreement of arXiv:1403.3796v4 numbering with the EMS printing remains unverified; the README explicitly cites the arXiv numbering.
- clayMargalit17, bridsonHaefliger99, loeh17, milnor68 and svarc55 remain unread as in the previous review; none of their locators changed.

Automatic checks set aside as false positives: the nine claimed-declaration hits are six named Mathlib or Tau Ceti declarations and three explicitly proposed names, not nine missing declarations promised by this file.

## Source issues

- none

## For the human reviewers

- The description says the overlap with CoarseGeometryOfGroupsDictionary (main) is "not resolved" and the author's to decide. R01 applies the rule that the open roadmap cites the one on main; whether both may keep these objects is a maintainer's call.
- Two open pull requests state the Švarc–Milnor lemma for coarsely geodesic spaces with its consequences: this one (§§2.1, 4.2–4.4, 5.2–5.4) and GromovHyperbolicGroups (#7168, its §§1.1, 1.2, 1.4), which says it restates this roadmap's.
- The README (Conventions, *Names*; References) takes names from D. Kaysin's `lean-coarse-geometry` and two open Mathlib pull requests; I did not open that repository or its licence. The Clay–Margalit volume, the most cited source, could not be read: wording and arrangement are untested against it.
