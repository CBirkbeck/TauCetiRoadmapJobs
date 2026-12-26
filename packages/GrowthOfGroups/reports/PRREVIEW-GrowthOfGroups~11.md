# Review of GrowthOfGroups (pull request #6804 at 6836cf3)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 30 lines changed in §1.4, §3.4 and the references finds no finding. The new proof sketch of §3.4 (the constant `k = δ + 1`, fellow travelling within `δ`, the transition and the accepting condition of the automaton for least geodesic words) was recomputed from the four-point inequality as `Suggested.lean` writes it and tested against brute-force counts on six small groups; the new credit to google-deepmind/formal-papers was read in the named file. No small correction and no format note; the source-access and formalization-licence questions remain for the human reviewers.

## Previous findings

- none: the previous report, of `2c88366`, has no finding, small correction or format note to account for.

## Verified sound

| statement | instances tried | left-hand values | right-hand values | result | change |
|---|---|---|---|---|---|
| §3.4 sketch: exit point `p` on `[1, y]` at level `‖g‖ − 1` is within `δ + 1` of `g` | `‖g‖ = n ≥ 1`, cone word of length `m`, `‖y‖ = n + m − ε`, `ε ∈ {0, 1}` | `d(g,p) + d(1,y) = d(g,p) + n + m − ε` | `max(n + (m+1−ε), (m+1) + (n−1)) + δ = n + m + 1 − ε + δ` | `d(g,p) ≤ δ + 1 = k`; equal `k`-tails then give `‖g′w‖ ≤ n′ + m`, so equal cones | none |
| §3.4 sketch: two geodesic words with one product stay within `δ` | prefixes `u`, `v` of length `i`, product of length `N` | `d(u,v) + N` | `max(i + (N−i), (N−i) + i) + δ = N + δ` | `d(u,v) ≤ δ ≤ k` | none |
| §3.4 automaton: transition of `D l` and acceptance `1 ∉ D l` | `ℤ`, family `(1, 1)`, `δ = 0`, `k = 1`, order `a₀ < a₁ < A₀ < A₁`; by program: `S₃` (two families), `ℤ/7`, `ℤ/6` with a repeated generator, `S₄`, `ℤ/8` with `1, 3` | `ℤ`: `D(a₀) = ∅`, `D(a₁) = {0}`, `D(a₀a₁) = {0}`, `D(A₀) = ∅`, `D(A₁) = {0}`; accepted `1, 2, 2, 2`. `S₄`, `(12), (1234)`, `δ = 6`: accepted `1, 3, 5, 6, 5, 3, 1` | spheres of `ℤ`: `1, 2, 2, 2`; of `S₄`: `1, 3, 5, 6, 5, 3, 1`; acceptance equals brute-force leastness word by word in all six | agrees | none |
| §3.4 `finite_range_cone_of_fourPoint`: `k`-tail determines the cone, `k = δ + 1` | the six finite groups above, `δ` computed as the least four-point constant | tails ↦ cones is a function in each (`S₃`: 6 or 4 cones; `ℤ/7`: 6; `S₄`: 24) | — | holds | none |
| §1.4 Check, `k = 1` | `ℤ`, family `(1)`, `n = 0, 1, 2` | `sphereGrowth`: `1, 2, 2` | README: `2` for `n ≥ 1`; `growthRate = 2k − 1 = 1` | true; the bound `n ≥ 1` is needed at `n = 0` | none |

The rows for untouched statements stand as in the previous review, of `2c88366`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | CoarseGeometryOfGroupsDictionary §1.4 | on main, “1.4 Word metrics” | yes: the word metric of a generating family, finite closed balls for a finite family, and quasi-isometry of finitely generated groups by their word metrics, independent of the families | needs line unchanged; only a Check of §1.4 changed |
| §3.4 | CoarseGeometryOfGroupsDictionary §3.1 | on main, “3.1 Gromov hyperbolic spaces” | yes: `δ`-hyperbolicity by Gromov products, of which the four-point inequality with constant `δ` is the `δ/2` form (Conventions) | needs line unchanged |
| §3.4 | CoarseGeometryOfGroupsDictionary §3.3 | on main, “3.3 Slim triangles and Gromov products” | yes | needs line unchanged; the new sketch uses the four-point inequality directly |
| §3.4 | CoarseGeometryOfGroupsDictionary §4.1 | on main, “4.1 Hyperbolic groups” | yes: definition by one finite generating set | needs line unchanged |
| §3.4 | HyperbolicGroups §4.1 | open pull request head, “4.1 The definition” | yes: independence of the generating family | named in the description as a dependency |

- Change checked: 30 lines of `TauCetiRoadmap/GrowthOfGroups/README.md` (one Check of §1.4, the proof sketch of §3.4, one reference entry); `Suggested.lean` unchanged; nothing changed outside the folder; no line over 100 characters.
- Hypothesis read at the head: `Suggested.lean`, `finite_range_cone_of_fourPoint` and `isRational_growthSeries_of_fourPoint`, write the four-point inequality with `+ δ`, `δ : ℕ`, on `P.wordLength (w⁻¹ * x)`; the sketch's constants were computed in that form.
- Outside formalization read: google-deepmind/formal-papers at `6dd67a89b`, `PaperLib/GroupTheory/Growth/Basic.lean` (1006 lines): `Group.GrowthLe`, `Group.GrowthEquiv`, `Group.HasPolynomialGrowth`, `Group.HasExponentialGrowth`, `Group.one_lt_growthRate_iff_growthLe_two_pow`, all for `S : Finset G`; the README's description of the file is accurate.
- Seeded sample: §1.4 and §3.4 fall in the change and were checked as above; the other nine sections are untouched and stand as before. No source locator is added or changed.
- Cross-roadmap citations resolved: 1 for §1.4 and 4 for §3.4 (table above), plus the headings of CoarseGeometryOfGroupsDictionary §§1.2, 1.4 and EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 on main and QuasiIsometries §5.2 at its open head.
- Pull request text: title and description read against this head; the change adds no section, target or supplier, and no sentence of the description is made wrong by it.
- Automatic checks: targeted build, dependency check and supplier-gap check passed; the section check's nine lines are reproduced below and resolved against main. Elaboration rerun: `lake env lean` on `TauCetiRoadmap/GrowthOfGroups/Suggested.lean` gives 27 `sorry` warnings and nothing else.
- Filed text: none found.

```text
depcheck: 148 roadmaps, 757 edges, 0 problem(s)
```

```text
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:107: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:151: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:151: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:191: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:192: EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:224: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:415: CoarseGeometryOfGroupsDictionary §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:415: CoarseGeometryOfGroupsDictionary §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:415: CoarseGeometryOfGroupsDictionary §4.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: QuasiIsometries (#6800 at 8f33da8); HyperbolicGroups (#6802 at fcd0495)
sections: 9 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: carried from the earlier reviews, which read EntropySpeedAndLiouvillePropertyOfRandomWalks, CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF, HyperbolicGroups, RightAngledArtinGroups, EndsOfGroups, DehnFunctions, QuasiIsometries and LamplighterGroups. Ownership is unchanged: the volume growth exponent and its limit belong to EntropySpeedAndLiouvillePropertyOfRandomWalks; the exponential growth rate and comparison belong here. The change adds no object, so no new audit was needed.

Source independence: changed passages only; 2 passages compared with 2 texts (the `k`-tail argument with calegari13 §3.2, whose constant and wording differ from the README's; the new reference entry with the docstrings of the formal-papers file), none shared. Largest share remains clayMargalit17, 9 of 19 locators; its text and contents remain unread. No layer added, removed or reordered.

Research link: Cannon (1984) proved that hyperbolic groups have finitely many cone types and rational growth, as presented in Calegari (2013), §3.2; Neumann–Shapiro (1995) extend regular geodesics and rational growth to geometrically finite hyperbolic groups; growth type is the invariant of Gromov's polynomial growth theorem. From the README's references and the arXiv texts of Calegari and Neumann–Shapiro.

Scope: mainstream mathematics — geometric group theory. Headline sources: Clay–Margalit (eds.), Princeton University Press 2017; Cannon, Geom. Dedicata 16 (1984); Calegari, Contemp. Math. 597 (2013); Neumann–Shapiro, Invent. Math. 120 (1995). Verified: the Calegari and Neumann–Shapiro arXiv texts read, Calegari's venue from its arXiv record; the others as their DOIs give them.

## Filed text

Filed text: none found.

## Not verifiable

- epsteinEtAl92, Proposition 2.5.11 and Theorem 3.4.5: the book could not be read; the automaton the sketch now spells out was checked as mathematics (table above), not against the book.
- cannon84, Lemma 7.1, p. 139; clayMargalit17, Office Hour 12; bridsonHaefliger99, Chapter III.Γ, Theorem 2.18: source-access limitations carried from the earlier reviews; this change touches none of their locators.

Automatic checks set aside as false positives: the section check's nine unresolved citations of CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 3.1, 3.3, 4.1 and EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2; each section was opened on main and its heading is there, and the lines arise only because these roadmaps reached main after the branch's merge base.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators, clayMargalit17 (9 of 19), could not be read, nor its table of contents; wording and arrangement were not compared with Office Hour 12.
- Licence: the README now credits google-deepmind/formal-papers (`6dd67a89b`, Apache-2.0), `PaperLib/GroupTheory/Growth/Basic.lean`. `GrowthEquiv`, `HasExponentialGrowth` and `one_lt_growthRate_iff` in `Suggested.lean` share names with it; carriers and statements differ. facebookresearch/atlas-lean was not opened.
