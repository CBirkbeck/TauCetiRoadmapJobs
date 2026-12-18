# Review of PolyhedralAndCubicalComplexesDictionary (pull request #6414 at 03c1044)

**Verdict:** accepted

**Summary.** Accepted: the one change since the previous review writes a section sign before twenty citations of other roadmaps' sections, and each cited section exists and states what the citing sentence uses. No statement, *Needs:* item or Lean declaration changed, and the title and description still describe the head. No finding and no small correction; one format note. Four facts are left for the human reviewers.

## N01 — Two supplier-contract lists still write their section numbers without the sign

Under `### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary` and `### From TauCetiRoadmap.SpecialFunctionsRankOneSymmetricSpaces` (README lines 1611–1620) the bullets open `2.1:`, `3.1:`, `4.1 and 4.2:`, while the bullet under `### From TauCetiRoadmap.AlgebraicTopology` opens `§1.7:`. The headings name the roadmap, so nothing is ambiguous; `§2.1:` and so on would make the three lists uniform.

## Previous findings

The previous review, of `85c139b`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| target | README states | computed here, or read in the supplier | agrees |
|---|---|---|---|
| 1.1 model space, κ > 0 (citation changed to LengthSpacesAndPointedLimitsDictionary §§2.1, 3.1) | unit sphere of ℝⁿ⁺¹ with angle metric, `AngleSphere (n + 1)`, rescaled by κ^(−1/2) | supplier §3.1: `AngleSphere n` is S^(n−1) ⊂ ℝⁿ, so index n + 1 gives Sⁿ. n = 0, κ = 4: two points at π·½ = π/2 = D_κ. κ = 1, n = 1: circle of length 2π | yes |
| 1.1 model space, κ < 0 (citation changed to SpecialFunctionsRankOneSymmetricSpaces §2.1) | hyperboloid with arcosh [x, y], rescaled by (−κ)^(−1/2); n = 0 is one point | supplier §2.1 names `hyperboloid`, `hyperbolicDist`, proves [x, y] ≥ 1 with equality only at x = y and the metric. n = 0: {x₀ = 1}, arcosh 1 = 0 | yes |
| 2.2 Checks (citations changed to §4.2) | supplier "has the simplicial version" of the 1/n edges and "the same ray" | supplier §4.2 Checks: paths a – m_n – b of two edges of length 1/n at distance 0; ray with edges 2^(−n), bound 2^(−m−1). Here: Σ_(k=m)^(n−1) 2^(−k) = 2^(1−m) − 2^(1−n) | yes |
| 3.1 agreement with piecewise Euclidean metrics (citations changed to §§4.1, 4.2) | string pseudometric equals the length pseudometric d_g for flat g | supplier §4.1 "Piecewise Riemannian metrics", §4.2 "The length pseudometric" define g and d_g; unit segment `[0,1]`: both give 1 | yes |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `85c139b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary §2.1 | yes, "2.1 Rescaled spaces" at its open head | yes: `Rescaled c X` for c > 0 | open pull request, named in the description's merge order |
| 1.1 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes, "3.1 The cone metric" | yes: `AngleSphere n` with its metric-space instance | same |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces §2.1 | yes, on main, "2.1 The hyperboloid, the Lorentz group and the distance" | yes: `hyperboloid`, `hyperbolicDist`, metric, Riemannian distance | on main |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §4.2 | yes, "4.2 The length pseudometric" | yes: both Checks are there | comparison in a Check |
| 3.1 | LengthSpacesAndPointedLimitsDictionary §§4.1, 4.2 | yes | yes: piecewise Riemannian metrics and d_g | |
| Downstream consumers | GeometricTopology §7.4 | yes, on main, "7.4 The Weeks manifold, virtual fibering and virtual Haken" | yes: Agol's consequences; its scope leaves special cube complexes out | comparison, not a supplier |
| Supplier contracts, compared | ConeComplexesAndSubdivisions §9.1 | yes, on main, "9.1 Lattice polytopes, lattice polytopal complexes and their cones" | yes | compared, not consumed |
| Supplier contracts, compared | CombinatorialHeegaardFloer §4.1 | yes, on main, "4.1 The native complex and blow-up invariance" | yes: sublevel cube complexes S_n and their cellular chains | compared, not consumed |
| 9.2 (unchanged) | AlgebraicTopology §1.7 | yes, added by this pull request, "1.7 Attaching 2-cells along loops" | yes | supplier addition |

- Changed passages: 20 lines of the README, each a citation of another roadmap gaining `§` or `§§`; no number, name or statement changed, and no citation of another roadmap by a bare decimal remains outside the two contract lists of N01.
- Cross-roadmap citations resolved: 9 (table above), 4 at the open head of LengthSpacesAndPointedLimitsDictionary, 4 on main, 1 in this pull request.
- Source locators checked against the text: 0 in this round (the diff touches none); venues of five sources confirmed from the Crossref records of their DOIs (HW08, Lea13, LR24, Cha07, Mun25).
- Title and description read against the head: 0 sentences contradicted, 0 changes unstated (4 theorems and 22 definitions; outside the folder only `TauCetiRoadmap/AlgebraicTopology/README.md`, 66 added lines; the one open supplier is named).
- Elaboration: `Suggested.lean`, unchanged, elaborates with four `sorry` warnings (lines 226, 231, 237, 254) and nothing else.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an unnamed open revision.

Overlap check: read CATZeroCubeComplexes, RightAngledArtinGroupsAndSpecialCubeComplexes, CATZeroSpacesPartII, CubicalHierarchiesAndCombination, LengthSpacesAndPointedLimitsDictionary, GraphsOfSpaces, FinitenessAndDualityOfGroups, FreeGroupsAndLimitGroups; nothing shared: the four open cube-complex and CAT(0) roadmaps cite this roadmap's §§1.1, 2.1, 3.1, 3.3, 4.1, 5.2, 6.3, 7.1–7.4, 8.1–8.2, 9.1–9.4 as their supplier and say that they redefine none of them.

Source independence: changed passages only: 20 lines compared, none of them prose taken from a source (each adds a section sign to a citation of another roadmap); the earlier result stands (largest share HW08, 20 of 94 locators; contents compared with HW08: independent).

Research link: the layers supply the vocabulary in which Lafont–Ruffoni (2024) state special cubulation of strict hyperbolization, Munro (2025) property FW_n for random groups, Linton (2025) and Louder–Wilton (2024) one-relator results, and Marques–Neves (2017) and Zhou (2020) min–max sweepouts; README Downstream consumers table, with LR24, Mun25, Lin25, LW24 and Zho20 opened at the locators.

Scope: mainstream mathematics — geometric group theory; headlines and central notions in Haglund–Wise (Geom. Funct. Anal. 17, 2008), Leary (J. Topol. 6, 2013), Lafont–Ruffoni (Invent. Math. 236, 2024), Charney (Geom. Dedicata 125, 2007), Munro (Duke Math. J. 174, 2025), venues confirmed from Crossref records; no cited author is the pull request's author; rests on Tau Ceti's simplicial realizations.

## Not verifiable

- [bridson-haefliger] (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): no readable copy; cited only in remarks, through LR24, Lea13 and HW08.
- [HW08]: checked in an earlier review against the authors' corrected preprint, whose numbering the README declares, not against the journal pagination.
- The seeded sample was not opened again in this round: the diff changes no sampled statement or source locator, and those passages stand as checked in the earlier reviews.

## Source issues

- none

## For the human reviewers

- The README cites LengthSpacesAndPointedLimitsDictionary §§2.1, 3.1, 4.1 and 4.2, which exist only in the open pull request #6314; it must merge first, as the description's merge order says.
- `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` states two of the five headlines (cubical metrics, FW descent); its docstring gives the missing carriers for the other three (model spaces for κ ≠ 0; the Salvetti complex as a term).
- Bridson–Haefliger's book was not read (no legal copy); the README uses it only for remarks, through LR24, Lea13 and HW08.
- HW08 is cited by the numbering of the authors' corrected preprint, read from a page of one of its authors; the journal's pagination was not compared.
