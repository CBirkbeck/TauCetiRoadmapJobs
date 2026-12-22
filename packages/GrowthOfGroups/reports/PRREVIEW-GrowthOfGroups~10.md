# Review of GrowthOfGroups (pull request #6804 at 2c88366)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 15 lines changed in §3.4 and the references finds no finding. The new locators for the finiteness of cones and the regularity of least geodesic words (Calegari, Lemma 3.2.1 and Theorem 3.2.2) were read in the arXiv text and support the statements as written; the earlier format note on the Cannon citation is repaired. No small correction and no format note; the source-access and formalization-licence questions remain for the human reviewers.

## Previous findings

- N01 — repaired: §3.4, lines 382–383 and 398–399, now cites “calegari13, Lemma 3.2.1, after cannon84, Lemma 7.1”; the reference entry gives “Lemma 7.1, p. 139, a locator taken from calegari13”.

## Verified sound

| statement | instances tried | left-hand values | right-hand values | result | change |
|---|---|---|---|---|---|
| §3.4 `finite_range_cone_of_fourPoint`, route through `k`-tails (calegari13, Lemma 3.2.1) | `ℤ`, family `(1)`, `δ = 0`, `k = 1`; free group on 2 letters, `k = 1` | `ℤ`: 1-tails `∅`, `{−1}`, `{+1}`: 3. Free group: `∅` and 4 singletons: 5 | `ℤ`: cones `ℤ`, `ℕ`, `−ℕ`: 3. Free group: whole group and 4 “does not start with s⁻¹” sets: 5 | tail determines cone in both; counts agree | none |
| §3.4 least geodesic words are regular (calegari13, Theorem 3.2.2), with a non-injective alphabet `ι × Bool` | `ℤ`, family `(1, 1)` on `Fin 2`, order `a₀ < a₁ < A₀ < A₁` | least geodesic words: `a₀ⁿ`, `A₀ⁿ`; language `a₀* ∪ A₀*`, counts `1, 2, 2, 2` | spheres of `ℤ`: `1, 2, 2, 2` | regular, bijects with the group; repeated letters never occur in a least word | none |
| §3.1 cone against the source's cone type | `g`, `h` arbitrary | README: `‖gh‖ = ‖g‖ + ‖h‖` | calegari13 §3.2: some geodesic from the identity to `gh` passes through `g`, i.e. `‖gh‖ = ‖g‖ + ‖h‖` | same set | none |

The rows for untouched statements stand as in the previous review, of `78d08c8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | CoarseGeometryOfGroupsDictionary §3.1 | on main, “3.1 Gromov hyperbolic spaces” | yes: the four-point (Gromov product) inequality | needs line unchanged |
| §3.4 | CoarseGeometryOfGroupsDictionary §3.3 | on main, “3.3 Slim triangles and Gromov products” | yes: four-point inequality to slim triangles, used for fellow travelling | needs line unchanged |
| §3.4 | CoarseGeometryOfGroupsDictionary §4.1 | on main, “4.1 Hyperbolic groups” | yes: definition by one finite generating set | needs line unchanged |
| §3.4 | HyperbolicGroups §4.1 | open pull request head, “4.1 The definition” | yes: independence of the generating family (`Group.isHyperbolic_iff`) | named in the description as a dependency |

- Change checked: 15 lines of `TauCetiRoadmap/GrowthOfGroups/README.md` (§3.4, two reference entries); `Suggested.lean` unchanged; nothing changed outside the folder; no line over 100 characters.
- Source locators read: 3 in calegari13 (arXiv:1111.0029v2): §3.2 definition of the `n`-level (calegari13 line 828), Lemma 3.2.1 (line 832), Theorem 3.2.2 (line 856); the attribution “Cannon, Lem. 7.1 p. 139” is at line 832; the journal reference Contemp. Math. 597 (2013), 15–52 is the one arXiv records for the paper.
- Seeded sample: §3.4 falls in the change and was checked as above; the other ten sections are untouched and stand as before.
- Cross-roadmap citations resolved: 4 for §3.4 (table above), plus the headings of CoarseGeometryOfGroupsDictionary §§1.2, 1.4, EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 on main and QuasiIsometries §5.2 at its open head.
- Pull request text: title and description read against this head; the change adds a source and locators only, and no sentence of the description is made wrong by it.
- Automatic checks: targeted build, dependency check and supplier-gap check passed; the section check's nine lines are reproduced below and resolved against main.
- Elaboration rerun: `lake env lean` on `TauCetiRoadmap/GrowthOfGroups/Suggested.lean` exits 0 with 27 `sorry` warnings and nothing else.
- Filed text: none found.

```text
depcheck: 83 roadmaps, 327 edges, 0 problem(s)
```

```text
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:107: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:151: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:151: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:191: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:192: EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:224: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:406: CoarseGeometryOfGroupsDictionary §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:406: CoarseGeometryOfGroupsDictionary §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:406: CoarseGeometryOfGroupsDictionary §4.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: QuasiIsometries (#6800 at 667d896); HyperbolicGroups (#6802 at b1012cc)
sections: 9 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: carried from the earlier reviews, which read EntropySpeedAndLiouvillePropertyOfRandomWalks, CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF, HyperbolicGroups, RightAngledArtinGroups, EndsOfGroups, DehnFunctions, QuasiIsometries and LamplighterGroups. Ownership is unchanged: the volume growth exponent and its limit belong to EntropySpeedAndLiouvillePropertyOfRandomWalks; the exponential growth rate and comparison belong here. The change adds no object, so no new audit was needed.

Source independence: changed passages only; 3 passages compared with 1 source (calegari13 §3.2), none shared beyond what the statement forces (the README names the `k`-tail, the source the level, and the README's automaton sketch is not the source's). Largest share remains clayMargalit17, 9 of 19 locators; its text and contents remain unread. No layer added, removed or reordered.

Research link: Cannon (1984) proved that hyperbolic groups have finitely many cone types and rational growth, as presented in Calegari (2013), §3.2; Neumann–Shapiro (1995) extend regular geodesics and rational growth to geometrically finite hyperbolic groups; growth type is the invariant of Gromov's polynomial growth theorem. From the README's references and the arXiv texts of Calegari and Neumann–Shapiro.

Scope: mainstream mathematics — geometric group theory. Headline sources: Clay–Margalit (eds.), Princeton University Press 2017; Cannon, Geom. Dedicata 16 (1984); Calegari, Contemp. Math. 597 (2013); Neumann–Shapiro, Invent. Math. 120 (1995). Verified: the Calegari and Neumann–Shapiro arXiv texts read, Calegari's venue from its arXiv record; the others as their DOIs give them.

## Not verifiable

- cannon84, Lemma 7.1, p. 139: the article could not be read; the locator is the one calegari13 gives in the heading of its Lemma 3.2.1, and the README says so.
- clayMargalit17, Office Hour 12; bridsonHaefliger99, Chapter III.Γ, Theorem 2.18; epsteinEtAl92: source-access limitations carried from the earlier reviews; this change touches none of their locators.

Automatic checks set aside as false positives: the section check's nine unresolved citations of CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 3.1, 3.3, 4.1 and EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2; each section was opened on main and its heading is there, and the lines arise only because these roadmaps reached main after the branch's merge base.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators, clayMargalit17 (9 of 19), could not be read, nor its table of contents; wording and arrangement were not compared with Office Hour 12.
- Licence: EntropySpeedAndLiouvillePropertyOfRandomWalks/README.md on main reports `Group.Generators.growth` (facebookresearch/atlas-lean) and `Group.growthRate` (google-deepmind/formal-papers) as the same functions as `growth` and `growthRate` here; those repositories were not opened.
