# Review of ContinuousRankLatticesAndFiltrationsPartIII (pull request #7443 at 3852316)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings in this incremental re-review. The added limit, valuation and quotient statements have valid proof routes, and the previous format note is repaired. There is one small correction and no format notes; the earlier source, formulation and licence questions remain for human reviewers.

## C01 — The overview still omits the end goal now identified in the description

The revised Summary in `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md`, line 3, leaves a reader without the reason for building this supplier. The description's `roadmap-summary` block now identifies the abc conjecture with an explicit constant through ContinuousRankLatticesAndFiltrationsPartIV; that roadmap's Summary, line 3, and supplier paragraph, line 12, confirm the connection. Add this supported sentence to the opening: “Through the L² filtration calculus of ContinuousRankLatticesAndFiltrationsPartIV, these lattice foundations serve the abc conjecture over ℚ with an explicit constant in LSABC26.”

## Previous findings

The previous report had no R-numbered findings.

- N01 — repaired: the needs line of §3.2, README line 303, now lists only Mathlib's modular-lattice and cancellation classes; the global Tau Ceti theorem remains a comparison in the statement.

The previous question about the end goal is answered by the description and Part IV; C01 records the remaining omission from this README.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3(a), summable steps and tail bounds | [0,1], x_n = 1/(n+1) | Step sum = 1; ε_n = y_n = 1/(n+1), z_n = 0; distances 0 and ε_n; both order limits = 0 | Bounds and limit identities hold; distances to 0 are not summable | none |
| 1.3(a), summable distances to a given limit | [0,1], x_n = 2⁻ⁿ, x = 0 | Distance sum = 2; step sum = 1; tail join = 2⁻ⁿ, tail meet = 0; both iterated bounds = 0 | Particular case holds | none |
| 1.3(b), closure and lattice operations | C = ∅, {1/2}, [0,1) in [0,1] | Empty case vacuous; singleton bounds = 1/2; x_n = 1−2⁻ⁿ has supremum 1 outside [0,1) | Empty and singleton cases hold; omitted endpoint violates the hypothesis | none |
| 1.3(c), bounded increasing nets and duals | [0,1], p=2, a_i ↑ 1/2; discrete-metric control | At a=0,b=1/4,u=1/2: 1/16 ≤ 1/4−1/16; limit = supremum = 1/2; discrete sorting gives 2 > 1 | Energy bound holds; discrete control fails the required inequality | none |
| 2.1(h), finite relative-rank inequalities | Subsets of {1,2}; a=({1},{2}), b=(∅,{2}); empty families | Meet relative rank = 0 ≤ 1+0; join relative rank = 1 = 1+0; empty cases 0 = 0 | Both finite forms hold | none |
| 2.2(h), contraction and equivalent hypothesis | Identity valuation, f(t)=t/2, a=4/5,b=1/5; reversal on {0,1} | Relative rank and distance become 3/10 ≤ 3/5; reversal satisfies −1≤1 but gives relative rank 1>0 | Contraction and equivalence hold; monotonicity is essential | none |
| 2.2(j), preservation of one operation | Four-element Boolean lattice into 0<u,v<w<t, values 0,1,1,2,2 | Source distances 2 and 1 equal target distances 2 and 1; image of join = t ≠ w | All 16 pairs preserve distance despite failure to preserve joins | none |
| 2.2(j), preserving values alone | Three distinct lines in a plane, all mapped to one line | Original distance = 2; image distance = 0; all three values = 1 | Negative control excludes a merely monotone value-preserving map | none |
| 2.2(k), finite products and their metric | Two real chains, x=(0,0), y=(1,2); zero indices | Product valuation difference = relative rank = distance sum = 3; maximum = 2; 2≤3≤4; empty product value/distance = 0 | Sum metric and uniform comparison agree; empty product is complete | none |
| 2.2(l), intervals and retraction | ℝ with identity valuation, [−1,2]; constant valuation control | Shifted endpoint values 0,3; projection sends −2,0,4 to −1,0,2; endpoint distances 3≤6; constant valuation gives distance 0 | Restriction, normalization and contraction hold also without separation | none |
| 2.3(d), disjointness and complements | Subsets of {1,2}; Lebesgue sets [0,1],[1,2] | Disjoint singleton values 1+1=2=top value; overlapping intervals give 1+1=2 but intersection {1}≠∅ has value 0 | Both implications hold with the stated zero-value condition | none |
| 3.1(d), injectivity and order reflection | Same Boolean embedding, now val′(w)=7; pentagon collapse | 16 pairs reflect order; target modularity fails: 7+0≠1+1; pentagon a<c both map to one line | Target valuation axioms unnecessary; strict increase in the source necessary | none |
| 3.1(e), positive product valuations | Two real chains and the empty product | (0,0)<(1,2) gives 0<3; distance = 3; empty product has one point, strict increase vacuous, distance 0 | Positivity and metric completeness are compatible with both cases | none |
| 3.3(d), unary descent and its converse | Pentagon; f(b)=top, other points fixed; bad map sends a to 0 | q(a)=q(c); good image distance 0, quotient image values 0,1,2,2; bad image distance d(0,c)=1 | Descent holds for all 25 good-map pairs; bad map cannot descend | none |
| 3.3(d), binary descent and operation preservation | Pentagon, g(x,y)=x∨y; the preceding unary f | Equivalent arguments give image distance 0 in all 625 quadruples; val(a∨a)=1, val(a∨b)=2; f(a∧b)=0≠a | Comparable equal-value criterion suffices; only preserved operations descend | none |
| 3.3(d), metric-target specialization | Pentagon onto Boolean lattice, a,c identified | d(a,c)=0; four quotient values 0,1,1,2; opposite atom distance 2 on both sides | Unique monotone value-preserving factor has the asserted properties | none |
| 4.1, interval corollary | Complete metric lattice ℝ with identity valuation; [−1,2], [0,0] | Normalized total ranks 3 and 0; endpoint distances 3 and 0 | Bounded intervals are continuous rank lattices | none |
| 4.2(c), limit formula and summability control | Geometric sequence; dyadic-interval sequence in Lebesgue measure algebra | Geometric iterated bounds = limit = 0; each dyadic block has distance sum 1; dyadic tail joins = top, metric limit = bottom | Summable case holds; convergence alone does not give the order formula | none |
| 5.1(d), both directions | Closed interval [1/4,3/4], empty set; [0,1) as control | Closed-interval sequential bounds stay between 1/4 and 3/4; empty case vacuous; sup(1−2⁻ⁿ)=1∉[0,1) | Equivalence and boundary cases agree | none |

The rows for untouched statements stand as in the previous review of `c40d997`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.2 | yes, main | yes | comparison for relative ranks on real-valued lattices |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.2 | yes, main | yes | comparison for the metric and sorting inequality |
| 2.2(l) | ContinuousRankLatticesAndFiltrations §1.3(e) | yes, main | yes | continuous-rank interval and retraction; this addition covers isotone valuations |
| 2.3 | ContinuousRankLatticesAndFiltrations §1.1 | yes, main | yes | normalized rank bounds |
| 3.1, 3.2 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.2 | yes, main | yes | real-valued special cases; no new prerequisite |
| 3.3, Checks | ContinuousRankLatticesAndFiltrations §1.4(b) | yes, main | yes | measure algebra and its rank |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, main | yes | conditions (iii), (iv) in the equivalence |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes, main | yes | completeness and compatible lattice structure |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3(b) | yes, main | yes | existence of bounded directed joins; convergence is additional |

- Sources: 9 locator groups reopened: LSABC26 `Lib/ValuedLattice/Basic.lean`, completeness criterion, relative-rank inequality, map contraction, interval instance, metric-lattice class and monotone convergence; `Closure.lean`, closed directed bounds; Loc10 Definition 3 and Lemma 4. The additions explicitly distinguish their own generalizations.
- Pinned Mathlib: 8 API groups read—summable-step estimates (`Topology/Algebra/InfiniteSum/Real.lean:27`), tails (`NatInt.lean:246`), monotone convergence (`Topology/Order/MonotoneConvergence.lean:43`), quotient lifts (`Topology/Inseparable.lean:704`), products (`Analysis/Normed/Lp/PiLp.lean:319`), intervals (`Order/LatticeIntervals.lean:170`), completeness (`Topology/MetricSpace/Cauchy.lean:49`), and disjointness (`Order/Disjoint.lean:161`); supporting closure, Lipschitz and finite-sum results also opened.
- Pinned Tau Ceti: 2 relevant modules reopened, `Topology/Algebra/SeparationQuotient/Lattice.lean:50` and `MeasureTheory/Measure/FiniteMeasuredSets.lean:163`; quotient operations and the symmetric-difference pseudometric match the uses.
- Suppliers: the 9 affected citation groups above resolve; no supplier was added or dropped. Searches of main, open roadmaps and board packages found no second owner of the new general statements.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent dependency and section checks also passed, with their outputs below.
- Lean: direct elaboration and a copy with `#check @name` for all 22 declarations succeeded, each with exactly 14 `sorry` warnings; no binder was lost. Lean signatures and the four explicitly listed headline groups are unchanged; the added API is designated README-only in the Conventions.
- PR text and scope of change: title, prose and `roadmap-summary` agree with the addition; no outside-folder diff, removed layer, changed layer order or existing-section fingerprint record; `metadata.toml` has `core = true`.
- Filed text: none found.

Dependency check output:

```text
depcheck: 159 roadmaps, 1120 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against 737d0e33b26f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ContinuousRankLatticesAndFiltrations on main and at #10754, ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIV, DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII. The base owns real-valued lattices; PartIII owns the general sorting and valuation results; PartII owns CAT(0) constructions; PartIV owns shift-lattice and filtration applications; the dimension-module Parts own submodule calculi and their completion. ExtractionOfGaussianFlagsPartIV §0.21 additionally owns ordered-group valuation quotients, not the new real-metric map-descent criterion.

Source independence: changed passages only — 9 passages compared with LSABC26 and pinned Mathlib; no copied expression or reused tables found. Largest share remains LSABC26, 22 of 28 source-locator groups. No layer was added, removed or reordered; the earlier arrangement assessment stands.

Research link: Layers 2–4 are Birkhoff's metric lattices (Loc10, Definition 3 and Lemma 4, crediting Birkhoff's Lattice Theory); Layers 1 and 5–7 are the lattice lemmas the Lean development LSABC26 (Sernau, after Alpöge et al., 2026) uses for filtrations and subbundles. Rests on the README's sources and on LSABC26 as read.

Scope: in scope by a maintainers' decision — the recorded decision that this pull request is in scope covers the added independent formulations. Field: lattice theory, extending pinned lattice, metric and quotient APIs. LSABC26 is an unrefereed Lean rewriting; Loc10 is arXiv 1005.5155v1, not a verified refereed publication. Sernau, Alpöge et al. and Lochmann are distinct from the pull request author CBirkbeck.

## Not verifiable

- The description's count of review rounds before the port remains unverified; the repository does not establish that history.

## Source issues

- none

## For the human reviewers

- Sources: 1.1, 1.2, 5.1–5.3, 6.2, 7.1 and 7.2 are located only in LSABC26, an unrefereed Lean rewriting of Alpöge et al.; the numbered maintainers' decision names AndrewVSutherland/alpoge-anon-claude, not this rewriting.
- Own formulations: the interval form of 3.2, 3.3, 4.1, 5.1 for preorders with (a)–(c), 5.4(b), uniqueness in 6.2 and the general rate in 7.2 have no cited source stating them; the README identifies these formulations.
- Added formulations: README 1.3, 2.1(h), 2.2(h), (j)–(l), 2.3(d), 3.1(d), (e), 3.3(d), 4.2(c) and 5.1(d) also identify independent statements, supported by their written derivations rather than an exact external statement.
- Licence: the Lean statements follow lsernau/abc-lean, `src/Lib/ValuedLattice`, with other names and binders; its README gives copyright to Anthropic PBC and Apache License 2.0, except where noted.
