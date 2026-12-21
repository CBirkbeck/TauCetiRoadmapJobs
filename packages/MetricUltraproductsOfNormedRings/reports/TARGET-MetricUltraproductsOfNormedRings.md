# TARGET-MetricUltraproductsOfNormedRings: triage report

**Verdict: `design`, name `MetricUltraproductsOfNormedRings`.** The target is new general library
material:
- reduced products of seminormed groups, rings, modules and algebras along an arbitrary proper
  filter;
- metric ultraproducts;
- the norm properties that pass to them;
- what countable incompleteness adds;
- ultraproducts of normed fields.

Nothing on main, in the 425 open roadmap pull requests, on the board or in the pinned Mathlib and
Tau Ceti owns this object in this generality. It continues no existing roadmap in its own
direction, so it is not a Part II. No open target or design plans the same theory, so it is not a
merge. Three board targets already treat it as a supplier.

## What I read

- The full filing, board issue #40681 in the jobs repository, 117 kB: Scope, Neighbours, the
  "Owned elsewhere" list, §§1–10 with their routes, Checks and Source lines, "Not in this roadmap",
  Known sources and licence. The brief truncates it.
- The full text of the board's open targets whose statements touch ultraproducts:
  - ResolutionInPositiveCharacteristic Parts II–VII (#40703, #40705, #40707, #40713, #40830,
    #40831) and Part I's design (#40702);
  - PressureLawsAndTaggedPacketsPartV (#40909);
  - PrimePowerFiltrationSystems and its Part II (#39298, #37162).

## Searches

- `roadmaps grep -i` over the READMEs of main and of every open roadmap pull request for
  `ultraproduct|ultrapower|ultralimit|reduced product|spherically complete|countably incomplete|metric ultra`
  gave 1346 lines in 70 roadmaps. Each roadmap with more than a handful of hits was checked by
  object:
  - **LengthSpacesAndPointedLimitsDictionary §1.7** (open pull request #6314, merge order 504).
    It owns ultralimits of pointed pseudometric spaces: the pseudometric, representatives,
    completeness, induced Lipschitz maps, principal ultrafilters, constant families and countable
    incompleteness. It treats metric spaces only, with no group, ring or norm structure. It is a
    supplier, cited through the isometry of target 1(e).
  - **CStarAlgebras §5.4 and CStarClassification §5.1** (main). These are the C*-cases: bounded
    products modulo `c₀` with the limsup norm, and `A∞` and `Aω` along a free ultrafilter on `ℕ`
    with C*-specific lifting. They are special cases, cited for comparison and not re-planned.
  - **VonNeumannAlgebras V13b (§13.2)** builds the Hilbert-space ultraproduct of a sequence inside
    a route. SchattenClassesAndSchurMultipliers §6.4 states the three facts it uses. Neither has a
    section of its own for it, so target 4(b) owns the general statement. VonNeumannAlgebras
    Layer 12, FactorRigidity and CategoricalOperatorAlgebras have tracial and Ocneanu ultrapowers,
    which are different constructions.
  - **Algebraic ultraproducts**: ArcTopologyAndDescent §3.6 (valuation domains),
    DiamondsAndVStacks (ultraproducts of sets and sheaves), LogicAndDefinabilityInNumberTheory
    (Ax–Kochen) and MeasurableCardinalsAndUltrapowers (the ultrapower of the universe; §1.1
    complete ultrafilters). None has a norm.
  - **Collection roadmaps**: ContinuousRankLatticesAndFiltrations §§11.4–11.5 (rank lattices,
    measured systems), its Part II §6.2 (rescaled ultralimits of Hadamard spaces),
    RealisationOfMatrixRankFunctionals, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.6,
    GaussianModelsFromPlanarPricesPartII and EntropyProfilesAndGaussianModelsPartII (ultralimit
    functionals). These are other objects.
  - **Spherical completeness**: PadicDifferentialEquationsAndRigidCohomology,
    LocallyAnalyticDistributions, PadicFunctionalAnalysis §1.3, AdicSpacesPartIV,
    PrismaticCohomologyPartIII, HigherHidaAndColemanTheory, VectorBundlesAndIsocrystalsPartII and
    EnhancedDerivedSheaves use it only as a hypothesis. No section constructs spherically complete
    extensions. RelativeFarguesFontainePartII cites Poonen's maximally complete fields inside a
    route. Target 9(d)'s extension with value group `ℝ_{>0}` is owned nowhere.
- A further grep (`Banach ultra`, `ultraproducts of (Banach|normed|seminormed|valued|Hilbert)`,
  `finitely representable`, `limsup … norm`, `ℓ∞/c₀`) found only BanachAlgebras' `ℓ∞/c₀` examples,
  BanachSpaceTheory §7.1 (finite representability via local reflexivity, no ultraproduct section)
  and unrelated limsup lemmas.
- `roadmaps grep --fixed MetricUltraproductsOfNormedRings` returned no match. No folder of that name
  exists on main, in `Completed/` or in a pull request. The board folder held only an empty
  `reports/`, so the name is free.
- `roadmaps overlaps` for LengthSpacesAndPointedLimitsDictionary showed no other pull request
  changing it and no dropped ids. For MeasurableCardinalsAndUltrapowers it showed only #7280
  (corrections), which drops no cited id.

## Libraries, at the pins

- **Mathlib** has first-order ultraproducts (`ModelTheory/Ultraproducts.lean`), germs and
  `Filter.Product`, hyperreals and the standard part. It has no normed ultraproduct and no reduced
  product of normed groups. Every Mathlib name in the filing exists:
  - `limsup_add_le` and `limsup_mul_le` exist in root versions for real families, with
    boundedness hypotheses (`Topology/Algebra/Order/LiminfLimsup.lean:59, 122`);
  - `limsup_max`, `Monotone.map_limsup_of_continuousAt`, `rescale_to_shell_semi_normed`,
    `NormedRing.inverse_one_sub` and `tsum_geometric_le_of_norm_lt_one` exist;
  - `QuotientGroup.completeSpace_left` (additive form through `to_additive`) needs a
    first-countable group;
  - `Polynomial.IsRoot.norm_lt_cauchyBound`, `IsAlgClosed.of_exists_root`,
    `spectralNorm.normedField`, `spectralNorm_extends`, `isNonarchimedean_spectralNorm`,
    `InnerProductSpace.ofNorm`, `LinearMap.continuous_of_finiteDimensional` and
    `Metric.complete_of_convergent_controlled_sequences` exist;
  - `Filter.hyperfilter`, `IsPowMul`, `NormMulClass` and `IsBoundedSMul` exist.

  Two carrier facts matter for the design:
  - `lp` requires `NormedAddCommGroup` factors;
  - `Filter.Product` of a dependent family has no ring instances, while `Filter.Germ` has them.
- **Tau Ceti** has no ultraproduct of normed objects. It has the class
  `TauCeti.SphericallyCompleteSpace` (`TauCeti/Topology/MetricSpace/SphericallyComplete.lean`):
  every decreasing sequence of closed balls with nonnegative radii has a common point. It also
  proves `of_properSpace`, `completeSpace`, the chain characterisation and
  `nonempty_iInter_closedBall_of_dist_le_max`. It has germ algebras along filters, with
  pre-valuation rings along an ultrafilter (`TauCeti/Order/Filter/Germ/RingTheory.lean`).

## The board

The other open targets and designs were compared by object.

- **ResolutionInPositiveCharacteristicPartIV (#40713)** lists "MetricUltraproductsOfNormedRings
  (MUNR) §§3, 6–10" under "Owned elsewhere". Its §3(c) defines spherical completeness by the
  condition with strictly decreasing radii, "equivalent … MUNR §8(d)". Its §4 states:
  - potent arcs (source form);
  - "metric ultrapower" as an isometric isomorphism with `E^U` along `U` (MUNR §3);
  - diagonal data packaging the countable saturation of MUNR §7;
  - the embedding into `F̄^U` (MUNR §§8(a), 9(a)).

  These are the collection's constructions that the filing puts out of scope. So the two do not
  overlap: Part IV consumes this roadmap.
- **Parts VI (#40830) and VII (#40831)** cite MUNR §§3, 4, 8 and §§3, 4, 8, 10 respectively.
  Parts II and III (#40703, #40707) use a fixed ultrapower of `ℝ` as an ordered value field, through
  SaturationAndQuantifierElimination §§0.4 and 3.2. That is not this object.
- **PressureLawsAndTaggedPacketsPartV (#40909)** says its germ stage is an algebraic ultrapower,
  "not a metric ultraproduct, and MetricUltraproductsOfNormedRings is not used". It names this
  roadmap for comparison only.
- **PrimePowerFiltrationSystems** has directional ultralimits of its own filtrations, and its Part II
  has ultralimits. Both are other objects.
- No other open target or design (the NoPatchRule, ArithmeticTensorProductFormula,
  TwistedBundles, EdgeSeparators and other families listed in the brief) touches ultraproducts or
  normed limits.

So the verdict is not a merge. This roadmap should be designed before RPC Parts IV, VI and VII.

## Why not a duplicate, why not Part II

The object, a reduced product of seminormed groups normed by `limsup_F` with ring, module and
algebra structure, has an owner nowhere. LengthSpacesAndPointedLimitsDictionary §1.7 has the metric
space underneath along ultrafilters only, with no algebra. It is a dictionary in another direction,
pointed Gromov–Hausdorff limits, and the filing cites it instead of extending it. So this is not its
Part II. The C*-roadmaps own special cases and their C*-specific theory, which is not re-planned
here.

## Mathematics checked

I worked through each route of the filing, and each Check for the parts I relied on, and found no
error. Some details:
- the quotient-norm identity 1(b);
- completeness 1(d), through a closed subgroup of `ℓ∞`;
- the unit bound 4(c): `‖x_i^{-1}‖ ≤ 2‖b_i‖` from `‖x_i b_i − 1‖ ≤ 1/2` and `‖1‖ ≤ 1`, and the
  seminormed counterexample `ℤ × ℝ`;
- the diagonal choice 6(b) and the saturation 7, which uses only finitely many conditions per `M`;
- the value-group arguments 9(b) and (c);
- the p-basis transfer 10(c).

Points the design should change, given as G1–G5 in `target.md`:

- **G1.** The filing's spherical completeness (i) implies the library class (iv) in every
  pseudometric space: decreasing balls `B(c_m, r_m) ⊆ B(c_n, r_n)` force `d(c_n, c_m) ≤ r_n`. The
  converse needs the ultrametric inequality.
  - §8(c)'s route applies (i) to the factors, so its hypothesis must be (i) for factors that are
    not ultrametric.
  - The collection's Lean takes (i′), strictly decreasing radii, as its class: OAI26lib
    `Analysis/Nonarchimedean/SphericalCompleteness.lean`, read at its line 26, which is line 30 of
    the worker's extraction.
  - The roadmap must not add a second class beside the library's.
- **G2.** §8(a), the last sentence of §3(c) and §6(a) are LengthSpacesAndPointedLimitsDictionary §1.7
  statements. The filing repeats §6(a)'s route; they should be cited through 1(e).
- **G3, G4.** §9(c), §9(d) and §10(c) hold for families, as their routes show; the ultrapower forms
  are constant cases.
  - For 10(c) the family form needs two-sided bounds on `‖x_{i,j}‖`. Counterexample: in
    `𝔽_p((t))` with `|t| = 1/2`, the p-basis `(t^(1+ip))` has distortion 1, since the norms
    `2^{-(e + eip)}·|c|^p` of its terms lie in distinct cosets of `2^{pℤ}`. But its class in the
    ultrapower is 0.
- **G5.** RPC Part IV proposes, as an addition to PadicDifferentialEquationsAndRigidCohomology
  §RD.0.48, that a complete field with a finite p-basis has finite distortion. That is the first
  clause of the filing's §10(c), and the lemma needs one owner.

## Sources

Fetched through the sources service into scratch manifests, then merged into
`packages/MetricUltraproductsOfNormedRings/sources.toml`. `sources check` reports 0 problems, and
the service-recorded fields match the scratch records exactly.

- **HEI80**: Heinrich 1980, from GDZ: the scan `PPN243919689_0313/LOG_0009.pdf`, read by OCR. The
  plain `LOG_0009` URL gave 404.
  - Page marker `N` is printed page `N + 70`; marker 1 is a GDZ cover, and the running heads are
    read at HEI80 lines 74, 113, 149 and 192.
  - Countably incomplete ultrafilters: line 99 (p. 73).
  - Proposition 1.5: line 124; Definition 2.1: line 144 (p. 74).
  - Definition 2.2: line 169 (p. 75).
  - Propositions 3.1 and 3.2: lines 193 and 208; Theorem 3.3: line 220 (p. 76).
  - §6: line 515 (p. 83).
- **DAW07**: arXiv v1, §1.1 at line 53, on pp. 2–3.
- **GLG22**: arXiv v2, §2.1 at line 69 (p. 2) and Fact 2.1 at line 113 (p. 3).
- **MIH26**: arXiv v2, partly OCR. Proposition 2.7 is at line 317 (p. 10) and Corollary 2.8 at
  line 344 (pp. 10–11).
- **HL22**: the text is arXiv v2 (line 48). Theorem 3.6 is at line 543 (p. 12), Lemma 3.7 at line
  570 (pp. 12–13) and Proposition 3.10 at line 613 (p. 13). The service recorded the JSL 2026 DOI;
  the journal numbering was not checked.
- **FHS10**: arXiv v5. Proposition 4.3 is at line 398 (p. 9), §4.4 at line 519 and Proposition 4.11
  at line 527 (p. 12).
- **OAI26lib**: openai/math at 25d68c0, `author-page`, `--authors "OpenAI"`, with the same key and
  commit as the ResolutionInPositiveCharacteristic package.
  - Read: `Ultraproduct/Basic.lean`, `Map.lean`, `Completeness.lean` and `AlgebraicClosure.lean`,
    `Saturation/PBasis.lean`, `SphericalCompleteness.lean` and `RankCircuits/Virtual/Profiles.lean`.
  - The filing's file-line locators agree with the files, where extraction line = file line + 4.
    Examples: `EventuallyNormBounded` at Basic.lean:41; the three `Ultraproduct` instances at
    Completeness.lean:122/127/130; `compact` at Profiles.lean:197.
- **Not recorded: Ben Yaacov–Berenstein–Henson–Usvyatsov.** There were three attempts:
  - Henson's page (`faculty.math.illinois.edu/~henson/cfo/mtfms.pdf`) timed out three times;
  - the first author's page (`math.univ-lyon1.fr/~begnac/…`) was refused, because the URL names
    no author;
  - the DOI's Cambridge landing page is in no licence class.

  The filing cites the work only for comparisons. Every route is written out, and FHS10
  Propositions 4.3 and 4.11, GLG22 and HEI80 cover its comparison roles. So I did not record it and
  did not file a `needs-references.toml`; the job does not need to be parked for it. The design may
  retry Henson's page. The auto-written `[[missing]]` tables stayed in scratch manifests only.

## Untrusted text

The filing and the sibling issues contain no instruction addressed to the agent, and no fetched
text did either. Nothing suspicious to quote.
