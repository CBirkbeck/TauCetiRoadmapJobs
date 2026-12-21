# Review of GrowthOfGroups (pull request #6804 at 78d08c8)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental AI re-review of the unchanged folder. The title and description agree with the addition and its supplier contracts; elaboration succeeds with only `sorry` warnings. There are no small corrections and one carried, nonblocking format note. The earlier source-access and formalization-licence questions remain for human reviewers.

## N01 — cannon84 is still cited without a place in the paper

In `TauCetiRoadmap/GrowthOfGroups/README.md`, §3.4 cites “Cannon” at line 382 and “cannon84” at line 396; the reference at lines 507–508 gives the whole article. A theorem or section number would let a reader locate the finiteness-of-cones result.

## Previous findings

- R01 — repaired: §1.3, lines 171–192, imports the logarithmic limit from EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 and states `Real.log P.growthRate = v`; its needs, ownership and supplier entries still agree.
- C01 — repaired: lines 420–421 say the subexponential-growth amenability statement “is not made here” and “belongs with Følner sets”; no nonexistent owner is named.
- C02 — repaired: the description names EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 and explains that it and CoarseGeometryOfGroupsDictionary are on main but absent from the branch.
- N01 — not repaired: §3.4 and the bibliography still give no internal locator for cannon84; carried above.

## Verified sound

| statement | instances tried | left-hand values | right-hand values | result | change |
|---|---|---|---|---|---|
| §2.2 `growthSeries_coprod`, named in the description | Nonabelian `C₂ * C₂`; spheres through degree 8: `1,2,2,2,2,2,2,2,2` | `S(A+B−AB)` coefficients: `1,2,1,0,0,0,0,0,0`, with `A=B=1+X` | `AB=(1+X)²`: `1,2,1,0,0,0,0,0,0` | equal through degree 8 | none |
| §2.2 `growthSeries_coprod`, trivial-factor control | `C₂ * {1}`, `A=1+X`, `B=1`, `S=1+X` | `S(A+B−AB)=1+X` | `AB=1+X` | equal; omitting `−AB` gives `2+3X+X²` | none |

The rows for untouched statements stand as in the previous review, of `78d08c8`.

- Change checked: 0 folder lines since the previous review; against the merge base, 781 added lines in three files, no removed sections or declarations, and no changes outside this folder.
- PR text: title, all quoted prose, supplier list and scope claims compared with the head; no correction needed. Historical claims about the author's private checks were not independently reproduced.
- Citations reopened: 9 distinct supplier sections across CoarseGeometryOfGroupsDictionary, EntropySpeedAndLiouvillePropertyOfRandomWalks, ClassicalArithmeticCompletion, QuasiIsometries and HyperbolicGroups; also DehnFunctions §2.1, QuasiIsometries §5.4 and RightAngledArtinGroups §4.1.
- Previous repair: `growth`, `growthExponent` and `avezEntropy_le_walkSpeed_mul_growthExponent` reopened in `TauCetiRoadmap/EntropySpeedAndLiouvillePropertyOfRandomWalks/Suggested.lean`, lines 172, 176 and 187; the limit and infimum match §1.3.
- Source sample: 0 new or changed locators; the eleven seeded sections and unchanged signatures retain the previous review's checks and limitations. No new source or library-duplication audit was needed.
- Automatic checks: the worker's targeted build, dependency and supplier-gap checks passed; its only failed check was the section check, independently reproduced below and resolved against main. No failure is set aside except that check.
- Elaboration rerun: `lake env lean` on `TauCetiRoadmap/GrowthOfGroups/Suggested.lean` exited successfully, with 27 `sorry` warnings and no other warnings or errors. Dependency and section outputs follow.

```text
depcheck: 63 roadmaps, 225 edges, 0 problem(s)
```

```text
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:107: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:151: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:151: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:191: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:192: EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:224: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:403: CoarseGeometryOfGroupsDictionary §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:403: CoarseGeometryOfGroupsDictionary §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/GrowthOfGroups/README.md:403: CoarseGeometryOfGroupsDictionary §4.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: QuasiIsometries (#6800 at d4a2c11); HyperbolicGroups (#6802 at 99dd46a)
sections: 9 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: carried from the previous review, which read EntropySpeedAndLiouvillePropertyOfRandomWalks, CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF, HyperbolicGroups, RightAngledArtinGroups, EndsOfGroups, DehnFunctions, QuasiIsometries and LamplighterGroups. Ownership is unchanged: the volume growth exponent and its limit belong to EntropySpeedAndLiouvillePropertyOfRandomWalks; the exponential growth rate and comparison belong here. The cited supplier sections were reopened this round; no new overlap audit was performed.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. The earlier count remains clayMargalit17, 9 of 14 locators; its text and contents remain unread. No layer was added, removed or reordered, so arrangement was not rechecked.

Research link: Cannon (1984) proved that hyperbolic groups have finitely many cone types and rational growth; Neumann–Shapiro (1995) extend regular geodesics and rational growth to geometrically finite hyperbolic groups; growth type is the invariant of Gromov's polynomial growth theorem. From the README's references and the arXiv text of Neumann–Shapiro, §4.

Scope: mainstream mathematics — geometric group theory. Headline sources: Clay–Margalit (eds.), Princeton University Press 2017; Cannon, Geom. Dedicata 16 (1984); Neumann–Shapiro, Invent. Math. 120 (1995); Bridson–Haefliger, Springer 1999. Verified: the Neumann–Shapiro arXiv text read; the others not readable, venues as their DOIs give them.

## Not verifiable

- clayMargalit17, Office Hour 12; bridsonHaefliger99, Chapter III.Γ, Theorem 2.18; cannon84; epsteinEtAl92: source-access limitations carried from the previous review; this round changes none of their locators.

Automatic checks set aside as false positives: the section check's nine unresolved citations of CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 3.1, 3.3, 4.1 and EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2; each section was opened on main and supplies the cited material, although these roadmaps are absent from the branch's merge base.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators, clayMargalit17 (9 of 14), could not be read, nor its table of contents; wording and arrangement were not compared with Office Hour 12.
- Licence: EntropySpeedAndLiouvillePropertyOfRandomWalks/README.md on main reports `Group.Generators.growth` (facebookresearch/atlas-lean) and `Group.growthRate` (google-deepmind/formal-papers) as the same functions as `growth` and `growthRate` here; those repositories were not opened.
