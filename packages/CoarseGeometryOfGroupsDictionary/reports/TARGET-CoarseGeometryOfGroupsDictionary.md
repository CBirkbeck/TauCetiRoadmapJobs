# TARGET-CoarseGeometryOfGroupsDictionary — triage report

**Verdict:** `design`, named `CoarseGeometryOfGroupsDictionary`, a new dictionary roadmap.

- There is nothing to merge into.
- No existing owner was found for any of its fifteen notions.
- It does not continue an existing roadmap.

The brief truncates the filed text, so I read the full statement from the board issue (#34080). I also read the full statements of the sibling targets #34081 and #34082.

## What I searched

**Open targets and designs on the board, compared by mathematical object.**

- **#34081, HigherTeichmullerTheoryDictionary.** It defines properly convex domains, Anosov representations, convex-cocompact actions and Higgs bundles. It *uses* word-hyperbolic groups, their boundaries and word length (its Anosov entry needs "a word-hyperbolic group Γ" and boundary maps), but it defines none of them. It is a consumer, not an overlap. #34080 was filed first.
- **#34082, PolyhedralAndCubicalComplexesDictionary.** It covers M_κ-polyhedral, simplicial and cube complexes, links, NPC/CAT(0)/special cube complexes and RAAGs. It has no coarse-geometry notion. The only contact is that its one-dimensional cube complexes would be metric graphs, which I avoid needing (target.md, change 2 and Risks).
- **#34083 (embedded contact homology), #34084 (KPZ) and DESIGN-MeanCurvatureFlowDictionary.** These are unrelated.
- **LengthSpacesAndPointedLimitsDictionary** (board package, last in `merge-order/ORDER.txt`). It owns pointed Gromov–Hausdorff limits, asymptotic cones and sub-Riemannian metrics. It contains no quasi-isometries, hyperbolicity or group actions.
- **FinitenessAndDualityOfGroups** (board package). It owns homological finiteness; its "Out of scope" excludes Stallings' ends theorem. No overlap.

**Roadmaps on main and at the heads of the open pull requests.** I used `roadmaps grep` (case-insensitive) on these patterns:
- `quasi-isometr|QuasiIsometr`;
- `hyperbolic group|word-hyperbolic|Gromov hyperbolic|δ-hyperbolic`;
- `Gromov product`;
- `slim triangle|δ-slim|thin triangle`;
- `convergence group|convergence action`;
- `conical limit|radial limit`;
- `bounded parabolic`;
- `geometrically finite`;
- `relatively hyperbolic`;
- `quasiconvex|quasi-convex`;
- `number of ends|one-ended|SimpleGraph.end|Freudenthal`;
- `finite propagation|propagation|bandwidth|Roe algebra`;
- `Gromov boundary|visual boundary|boundary at infinity|ideal boundary|sphere at infinity`;
- `word metric|word length|wordLength|Group.Generators`;
- `cocompact action|acts cocompactly|compact fundamental`;
- `geometric action|acts geometrically|properly and cocompactly`;
- `Švarc|Milnor.?Schwarz`;
- `quasi-geodesic`;
- `metric graph|Cayley length|unit edges|metric realization`.

**Board package READMEs and targets.** I grepped them for the same terms. All hits were incidental: Galois or étale "geometric action", quasiconvex functions in economics, "ends" in other senses, metrized graphs in Arakelov theory.

I read the relevant sections of the following roadmaps:
- GraphSymmetryAndCayleyGraphs §3.1;
- FreeGroupsAndLimitGroups §§2.1, 4.6, 4.7, 9.1–9.2;
- CATZeroSpaces (Scope);
- BallQuotientsAndComplexHyperbolicLattices §§5.1, 5.2, 6.1;
- GeometricTopology §§7.1–7.2;
- TeichmullerGeometry §5.2;
- OperatorAlgebraDynamics D2.BoundedSequenceTranslation;
- FuchsianOrbifoldsPartII §0.1;
- ArithmeticFuchsianGroups (the Bader–Furman route);
- RealSemisimpleLieGroups (Scope);
- ContinuumRandomTrees §1.3;
- InjectiveMetricSpacesAndTightSpans (open pull request #3911, via `roadmaps show`);
- TropicalAndBerkovichArithmetic §3.1;
- KleinianGroups (headings).

**Pinned libraries.** I grepped declarations and docstrings in Mathlib and Tau Ceti.

## What I found

- **No owner** on main, at an open head, or on the board for any of these: close maps, quasi-isometries, quasi-geodesics, hyperbolic groups, slim triangles, quasiconvex subgroups, ends of a group, Gromov or visual boundary, cocompact or geometric actions in general, convergence actions, conical or bounded parabolic points, geometric finiteness, fine graphs, relative hyperbolicity, and propagation on ℓ²(X; H). RealSemisimpleLieGroups lists "the visual boundary and Tits building of X" as outside its scope. CATZeroSpaces lists "the boundary at infinity" as not treated.
- **Library carriers, to cite and not redefine.**
  - Mathlib: `Metric.gromovProduct`; `Group.Generators.wordLength` and `normedGroup` (`Mathlib/Geometry/Group/WordMetric.lean`, whose TODO is to relate the word metric to the Cayley graph distance); `SimpleGraph.end` and `ComponentCompl`; `SimpleGraph.mulCayley`; `SimpleGraph.dist`; `ProperlyDiscontinuousSMul`; `ProperSMul`; `IsIsometricSMul`; `lp _ 2` as an inner product space; `OnePoint`; `TendstoLocallyUniformlyOn`; the metric on `UpperHalfPlane`; `Topology.CWComplex`.
  - Tau Ceti: `IsGeodesicSpace`, `IsGeodesicSegment`, `IsLengthSpace`; `connected_mulCayley_iff`; Serre graphs, the path metric and `GTree`; `conedOffCayleyGraph` (Farb), `IsFinitelyPresentedRel`; the metric space `PoincareDisc`; `UpperHalfSpace.hyperbolicMetric`; the Fuchsian `limitSet`.
- **Narrower forms**, which the dictionary generalises and names:
  - OperatorAlgebraDynamics D2 (bandwidth on ℓ²(ℤ, ℂ));
  - BallQuotients §5.1 (cocompact lattices), §5.2 and §6.1 (cusp points in PU(1, n));
  - FuchsianOrbifoldsPartII §0.1 (Fuchsian limit sets);
  - ContinuumRandomTrees §1.3 (four-point condition, δ = 0);
  - TropicalAndBerkovichArithmetic §3.1 (compact metric graphs);
  - inline uses in GeometricTopology §7.2, TeichmullerGeometry §5.2 and ArithmeticFuchsianGroups.
- **Same notion in an open pull request.** InjectiveMetricSpacesAndTightSpans (#3911) defines `IsFourPointHyperbolic δ X` in its Conventions for §4.5. Its README notes that the Gromov-product form with constant δ′ corresponds to δ = 2δ′. The dictionary cites it rather than defining it a second time (target.md, Risks).

## Why `design`

- No roadmap or library owns the objects.
- No open target or design plans them.
- The nearest roadmaps are either unrelated in direction or narrower special cases:
  - CATZeroSpaces is metric CAT(0) theory;
  - FreeGroupsAndLimitGroups is combinatorial group theory and trees;
  - LengthSpacesAndPointedLimitsDictionary is pointed limits.
- A dictionary of general definitions is not a continuation of any of them, so it is not a Part II.

## Decisions recorded in target.md (with witnesses)

1. **Reordered layers; the two Gromov-boundary entries merged.** The filed "Further definitions" layer (Gromov hyperbolic space) and "Coarse maps" layer are prerequisites of the filed Layers 1–2.
2. **Hyperbolic groups via Mathlib's word metric.** No realisation of an infinite graph with unit edges exists anywhere, and DK18 defines word metrics as the restriction of the Cayley-graph metric to `G` (DK18 line 11046), so the dictionary uses the word metric. DK18 Definition 11.120 (line 18741) uses "one of its Cayley graphs is hyperbolic". LIP24 §1 (line 62) says "with respect to some finite generating set". Tso26 §2.1 (line 151) uses the word metric of a finite generating set.
3. **Geometric actions at DK18's generality.** DK18 Definition 5.68 (line 7211) asks for isometric, properly discontinuous and cobounded actions. Cobounded and metrically proper are defined on p. 134 (lines 6838–6852), with the agreement on proper spaces stated at line 6845.
4. **Equivalences that are theorems kept as cited remarks.**
   - Bow99 Proposition 1.1 (line 204).
   - Bow12: Definitions 1 and 2 (lines 51, 60), equivalent by Theorem 7.10 (line 69).
   - Bow12 §6 (lines 1514–1562): convergence group, parabolic, bounded and conical points, and geometric finiteness. Proposition 6.1 is at line 1540.
   - BV25 Definition 6.7 (lines 2255–2271): the filed Layer 3 follows it, including "parabolic = infinite stabiliser acting properly on `Y ∖ {p}`" (line 2261). That differs from Bowditch's "no loxodromics" (Bow12 line 1520).
5. **Ends from Mathlib's `SimpleGraph.end`.** DK18 Definitions 9.3 and 9.8 (lines 13562, 13667) are the metric-space versions.
6. **Finite propagation.** SpW13 Definition 1.3 (line 64) and Definition 2.1 (line 287); bounded geometry is Definition 1.2 (line 55).

Other DK18 locators used:
- cocompact actions: p. 133, line 6813; Exercise 5.39, line 6819; Lemma 5.40, line 6825;
- word metrics: Exercise 7.83, line 11211;
- coarse maps and quasi-isometries: Definition 8.5, line 12049; quasi-geodesics, line 12086; Definition 8.9, line 12093; Definition 8.10, line 12100;
- hyperbolicity: Definition 11.1, line 16872; Definition 11.2, line 16882; Definition 11.24, line 17155;
- boundary: Definition 11.97, line 18348;
- quasiconvex subgroups: Remark 11.128, line 18816;
- convergence groups: Definition 11.131, line 18913;
- relative hyperbolicity: Definition 11.221, line 20445.

Printed pages in the author PDF are 21 less than the page markers.

**Check of the filed Checks.** I re-derived every filed Check; all hold as stated. For the one numerical claim, the slim constant log(1 + √2) of ℍ²: in the ideal triangle −1, 1, ∞, the point 1 + 2i has `sinh d = 1` to both the line `Re z = −1` and the unit semicircle. Two Checks are restricted because they rest on excluded theorems:
- the cyclic order on ∂π₁(Σ) needs Švarc–Milnor and boundary extension;
- the ray description of ends is a theorem about locally finite graphs.

## Sources

Sixteen works were fetched through the sources service and recorded in `sources.toml`; `sources check` reports 0 problems.
- Author pages: DK18 (Kapovich's page), Bow12 and Bow99 (Bowditch's Warwick page).
- arXiv: SpW13 and the twelve cited papers, BV25, Lin25, LR24, Tso26, MT26, GT24, LIP24, OP25, Sta24, Choi25, GLW26, OS24.

Lin25 was largely recognised by OCR. Every paper was read in its arXiv version, so the `version_note`s say the numbering was not compared with the published one.

Two fetch problems, both resolved:
- **Willett–Yu, *Higher index theory*.** I first tried the draft on `math.hawaii.edu/~rufus/`. The service refused it, because the URL names no author's surname. I did not request it: SpW13 gives the definition of propagation. I deleted the request the refusal had written, so no `needs-references.toml` remains.
- **Wrong arXiv id.** A guessed id (1110.1342) fetched an unrelated physics paper. I removed that entry and fetched SpW13 by its correct id, arXiv:1110.1532.

Nothing is missing. Bridson–Haefliger and Ghys–de la Harpe have no legal free copy and are not needed: DK18 covers every definition.

## Untrusted text

Nothing in the issue texts, roadmaps or fetched papers asked for any action outside the job.
