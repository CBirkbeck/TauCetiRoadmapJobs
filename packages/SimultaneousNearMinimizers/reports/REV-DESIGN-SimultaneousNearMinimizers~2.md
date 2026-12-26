<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45884#issuecomment-8082557067 -->
Review (codex) of 02d0945

Verdict: accepted

**Source independence:** 23 passage comparisons with four sources, comprising the fifteen sampled sections, five further formal-source comparisons (thinning, joint resampling, obstruction, observer and readiness, with unchanged observer prose covered by the previous round), and the three manuscript/background comparisons; no copied expression identified. Largest share OAI26lib, 21 of 43 explicit source-key occurrences in numbered layers (OAI26BSD 13, OAI26TSF 7, BK22 2). Its module dependencies, rather than a chapter contents sequence, force game→selection→responses→readiness through §§2.12,3.13,4.19–4.21. The manuscripts' section arrangements do not map to these four layers.

**Research link:** OpenAI (2026), OAI26lib Picks and Ready, carries selection and readiness; OAI26BSD §3.3.2 and OAI26TSF §7.3.2 connect local answers to the arithmetic programme. BK22 §1 places the convex inputs in Helly-type combinatorics. These are connections stated by the read sources, not an audit of the entire arithmetic assemblies.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying selection and readiness. The field is convex geometry and mathematical nonstandard analysis. The lowest inputs meet pinned Carathéodory, Helly and separation APIs; the supplied manuscripts give the arithmetic applications. The additional affine forms use the same finite-dimensional images.

**Summary.** The three previous findings are repaired, including the filed elementary selection bound. The changed statements and the sampled source signatures support acceptance of the design; no new findings, small corrections or format notes remain. Elaboration is not available in this design lane.

## Previous findings

The identifiers F01–F03 are those of the posted review and repair; the earlier report also calls them R01–R03 in its tables. All locations below refer to `packages/SimultaneousNearMinimizers/design/README.md` unless another file is named.

- **F01: repaired.** The summary, line 5, now says “a nonempty set C of candidates”. Section 2.12(a) has the same restriction. With one task and no candidates there are zero selections, despite the budget 16 = 16 and growth 2 < 4; that counterexample is now excluded. The introductions in §§1.1(c), 1.2(b) and 2.12 agree. The response construction uses all continuous affine queries, which contain the constant zero; its coordinate version explicitly assumes X nonempty.
- **F02: repaired.** The first Check of §1.7 says “with #s ≤ n·#supp P, so (a) applies to every plan”. The second Check computes the incidence tests on (δ₀+δ₂)/2. Their expectations are 1/2 and 1/2, forcing those weights and leaving no mass elsewhere. The empty test family alone permits δ₀. This correctly distinguishes the uniform pool bound from the mere existence of a finite value set. The remaining observation in §1.8 about the family indexed by I × C does not claim an individual plan has infinite support.
- **F03: repaired.** Section 2.12(c) now explicitly requires feasibility through “R⁵·(#I·R + 1)^(#I·T)” and concludes feasibility through R after adjoining all comparisons. It retains the filed version in the sentence “In particular this holds under the hypotheses of (a), or of (b)”, with the new feasibility length. The weaker growth hypothesis M < (1+e)^T is separately justified by §1.8(d). The plan contains target 2.12.c. For one task, R=16 and T=2, the restored bound is 303,038,464; it is not the old 16^47 bound in another notation.

The repair changes no supplier and introduces no planned supplier addition. There are no maintainer notes to adjudicate.

## Verified sound

The design has four layers, 21 numbered sections and 64 plan targets, with no gaps. This review reopens the fifteen seeded targets and the repaired passages. For untouched material, it retains the previous round's explicitly computed adversarial cases, rather than treating its general summaries as new verification. The table below distinguishes those retained cases from fresh computations where appropriate. These examples test conventions and boundaries; they are not substitutes for the routes or source proofs.

The headlines are sparse obstruction (§1.8(c)), simultaneous selection (§2.12, including the restored elementary variant), trees of local responses (§3.14), and unconditional readiness (§4.21(b)). The construction remains general: arbitrary candidate sets, arbitrary finite task sets in selection, arbitrary continuous affine queries on a vector space carrying a topology, and the filed coordinate versions alongside them. The certificates are mathematical predicates about finite support and deductions; no executable algorithm is requested. The main branch has no SimultaneousNearMinimizers folder, so this is not a second copy of an existing roadmap.

### Computed adversarial cases

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary and 2.12, candidate nonemptiness | I singleton, C empty, Ω singleton, L empty, e=M=1, R=16, T=2 | 16≤16 and 2<4; zero maps I→C | Now excluded; F01 repaired | None |
| 1.1 thinning/product, retained case | P=(δ₀+δ₂)/2, test id; fair two-coordinate laws | Mean 1 versus Dirac means 0,2; product equality-test expectation 1/2 on both sides, diagonal coupling 1 versus 1/2 | Correct conventions | None |
| 1.2 budget and claims | e=1/2,M=2,n=1,R=64; challenge δ₂, table (2,1) | 16nM=32=eR; (1+e)riv=1.5≤2=inc; reversed table gives 3>1; Q=1 | Correct | None |
| 1.3 mass and bill, retained cases | Two tasks, reference hit (1,0), presented hit (0,1); constant table 1 | Presented masses (0,2), reference masses (1,1); constant bill R | Correct distinction between measures and probabilities | None |
| 1.4 certificate finish | n=1,e=M=1,R=16,B=1 | One atom≤16; bill=16; 16≤16B=16 gives no contradiction | Strict B<1 essential | None |
| 1.5 incidence/panels | R=48, slots 0,2, slopes 1152,0; constant panel | Product difference 2304; residue 0 mod 2304 but 2304 mod 110592; constant-panel errors and cross terms 0 | Correct modulus and diagonal convention | None |
| 1.6 energy/exposure | Constant panel, n=1,e=M=1,R=16,B=1 | off=0; 0≤1/256 and 0≤1/16; exposure 16≤17 | Correct | None |
| 1.7 repaired Checks | Two rows (0,1),(1,5); then one-task P=(δ₀+δ₂)/2 | Value-set size 3≤2·2=4; incidence expectations (1/2,1/2); costs (1,2) give P-cost 1.5 versus δ₀-cost 1 | F02 repaired; tests separate the wrong thinning | None |
| 1.7 widths, retained computation | R=16,n=k=H=1,d=16 | vw=69633; rw=1168247881745; dw=19860213989648; 1+R²rw=299071457726721; both≤16²⁰=1208925819614629174706176 | Correct | None |
| 1.8 sparse/elementary | e=M=1,n=1,R=16 | T=0: 2<1 false; T=2: 2<4 true; constant table inc=1<2=(1+e)riv | Single row already obstructs; empty docket does not | None |
| 2.9 deduction | Ω=[0,3], cells [0,1],[1,2],[2,3]; Ω empty | Single loci nonempty; first∩third=∅; zero-cell locus=Ω, so feasibility through 0 fails exactly when Ω empty | Correct | None |
| 2.10 pin | Ω=[0,2], cells [0,1],[1,2], identity query | Pin v compatible with both iff v∈[0,1]∩[1,2]={1}; empty query set imposes zero equations | Correct | None |
| 2.11 separation, retained computation | Segment (2,−1) to (−1,2), π=(a,1−a) | Endpoint pairings 3a−1,2−3a; a=1/2 gives 1/2,1/2; a=1/3 gives 0,1 | Strictness matters | None |
| 2.12 selection | Singleton desk, costs 1,3; e=1/2,M=3,R=96,T=5 | 48=eR; 6<7.59375; cheap choice comparisons 1≤1.5 and 1≤4.5; expensive choice 3≤1.5 false | Correct direction | None |
| 2.12(c), restored bound | n=1,R=16,e=M=1,T=2 and T=1 | 16⁵·17²=303038464 versus 16^47; T=1 gives 17825792; 1<2 holds but 2<2 fails | Filed case retained; weaker-growth addition valid | None |
| 2.12(c), many tasks | n=100,R=1600,e=M=1,T=2 | Budget 1600=1600; log₁₀ elementary=1056.845139; log₁₀ sparse=150.593639 | Neither bound dominates uniformly | None |
| 2.12(c), boundaries | n=0; or T=0 | n=0 gives R⁵·1⁰=R⁵≥R and one empty choice; T=0 needs M<1, impossible | Correct | None |
| 2.12(c), proof count | R=2; nR=16,nT=2 | R+4R²=18≤20≤32=R⁵; 1+16=17≤17²=289 | Gathering/counting estimates have slack | None |
| 3.13 clock/response | (e,M,T,N,r)=(1,1,2,1,16) | Reaches 16,16^49,16^2401; 2·16^47≤16^49 since 2≤256; empty menu contributes zero obligations | Correct | None |
| 3.14 tree | k=0,r₀=0, preceding clock | Only eligible list has length 0; F=L, reach(0)=16≥3, zero response obligations | Correct base case; full theorem also checked against tree | None |
| 3.15 schedule | p=2,n=16 | e=1/4,T=64,N=256,r=16777216; 16·256·exp 2≈30265.574≤4194304; 2exp 2≈14.778<1.25^64≈1593091.911 | Correct | None |
| 3.15 large-parameter route, retained inequality | k=1,u≥1000,t=l/u≥1 | 16(22t+7)=352t+112≤464t≤1000t≤l | Correct final exponent bound | None |
| 4.16 desk/form | p=10, constant readers 2,3,5; W=1, ticket batch size 2 | Coordinates 8,7,5; form values 2,3,5 with 2+3=5; no world of size≤1 contains the batch | Correct sign and negative control | None |
| 4.17 queue/transfer | Least stage; constant representatives 2,3 and relation < | Queue length 0; empty prefix; transferred 2<3=True=representative predicate | Correct boundary; no finite example is claimed to realise the whole universe | None |
| 4.18 coding/bundles | Empty scroll; n=1 and one singleton-reader query | Bundle sizes (0,0), (1,0)≤(1,1); cardinal levels 32→33→34 | Correct upper bounds | None |
| 4.19 trail reserves | Reserve 0, then reserve capacity | r+capacity=capacity, respectively 2·capacity; required reach agrees with escape/initial feasibility | Correct | None |
| 4.20 observer, retained case | Known pin v_f=4, precision=10 | residual=4; eval=6; precision−eval=4 | Correct | None |
| 4.21 readiness, retained case inside window | precision=10, evaluations 8,5, ceiling=100 | Residuals 2,5∈(1,100); 2≤1.01·5=5.05; 5≤1.01·2=2.02 false | Correct selector direction | None |

The added §2.12(c) route uses the same challenge game as (a). Every selected row requires at most R+4R²≤R⁵ old cells. The logarithmic potential in §1.8(d) drops by at least log(1+e) at each move and is confined to [0,n log M]; nT moves contradict M<(1+e)^T. Only the first nT rows need the claim assumption, so the docket with fewer than nT moves suffices. Gathering over that docket proves precisely the new feasibility bound, including the separately retained filed growth condition.

### Source verification

All four cited works remain recorded in `packages/SimultaneousNearMinimizers/sources.toml`; no fetch or manifest edit was needed. The formal-source locators below refer to OAI26lib at commit 25d68c0, with P = lean/OAI/NumberTheory/EllipticRank/Particle and NS = lean/OAI/NumberTheory/RankCircuits/NSA. They are file/declaration locators, not printed-page claims. Extraction line numbers distinguish the individual files.

| Sampled section | Locator reopened | What agrees |
| --- | --- | --- |
| 1.2 | P/Game.lean, Budget, Game, Q, eval_Q, eq_Q, incur_joint, lines 16–97 | Budget, finite/nonempty data, challenge mass, claim direction and identities |
| 1.4 | P/Certificate.lean, Cert, Can, can_zero, finish, lines 21–46 | Universal finite test family; (#K+1)H; strict B<1 and 2H |
| 1.5 | P/Design.lean, incident, lines 75–79; P/Panel.lean, install, polar_step, panel, lines 34–41,98–125,134–138 | R³ modulus, common-point incidence, matched integrals and diagonal preservation |
| 1.6 | P/Energy.lean, variance, error, exposure, lines 33–54,96–98 | Diagonal and in-range hypotheses; 1/R², M/R, RB+nM |
| 1.7 | P/Scatter.lean, scatter, card_keys, present, lines 37–43,67–69,87 onward | Finite value set for any plan; support and pool bounds; new Checks agree |
| 2.9 | P/Ledger.lean, Cell, Desk, Ded, Viable, gather, fail, lines 20–43,94–108 | At most n cells, empty locus conventions and deduction counts |
| 2.10 | P/Pin.lean, Pins, pin, lines 19–26 | One-cell pin and (#s+1)n feasibility |
| 2.12 | P/Picks.lean, contest, picks, lines 63–67,106–110 | Nonempty C, 2R deductions, budget and R^(7+20T); new clause (c) has its own route |
| 3.13 | P/Clock.lean, OK, span, split, lines 23–27,51–58; P/Response.lean, Response, respond, lines 30–35,71–75 | Iterated exponent, Base⊆L, nonempty coordinate type, menu guard and tier |
| 3.14 | P/Tree.lean, tree, lines 19–27 and induction through line 61 | All lists, prefix monotonicity, length≤k, tier reserve, feasibility through 3 |
| 3.15 | P/Schedule.lean, schedule_ok, scheduled, lines 41–57,114 onward | p≥2,n≥16, exp p≤n; four exponentials, k≥1 and 17/16 |
| 4.16 | P/Tickets.lean, clamp, realizes, honored, feasible, lines 38–45,81–82,124–131 | Retraction fixes bounded readers; support predicate; nN≤W |
| 4.17 | NS/ShelfQueue.lean, test₂ and queue lemmas, lines 16–19,44–89 | Two representations, finite standard bounds, prefix and hitting claims |
| 4.18 | P/Params.lean, size_bound, horizon, window, lines 26–46; P/Scroll.lean, exists_decode, bundle_contains, bundle_below, lines 31–35,47–57 | Fitting sizes, good dial, reach bound, surjection and n² bundle bound |
| 4.19 | P/Trail.lean, Trail, trail, first, lines 40–46,51–52,97–101 | Reserve+capacity and initial reserve capacity; general admissible-clock version explicitly additional |

The coordinate statements are supported by these signatures and their displayed proofs. The general affine versions use the same compact convex finite-dimensional images; continuity of vector operations on the original E is not silently needed. Additional comparisons reopened thinning, joint-law resampling, obstruction and Trail.spec. The manuscript comparisons retain their different hypotheses: OAI26BSD Definition 3.25, Theorem 3.26 and Lemma 3.27, printed p. 46 (lines 2203–2248), use internal data and, for optimisation, internally finite nonempty candidate sets; OAI26TSF Definition 7.5 and Theorem 7.6, printed p. 130 (lines 6434–6449), give local answers without that optimisation conclusion. Neither is presented as the proof of the formal collection's stronger arbitrary-menu interface. BK22 §1, lines 18–22, supplies the finite Helly/Carathéodory background. The previous checked manuscript proof locators on pp. 47–50 and pp. 130–131 are unchanged.

### Library, ownership and supply

The pinned declarations reopened include `eq_pos_convex_span_of_mem_convexHull`, `Mathlib/Analysis/Convex/Caratheodory.lean:126`; `AffineIndependent.card_le_finrank_succ`, `Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean:349`; `Convex.helly_theorem_compact'`, `Mathlib/Analysis/Convex/Radon.lean:192`; `ContinuousAffineMap`, `Mathlib/Topology/Algebra/ContinuousAffineMap.lean:34`; `LinearMap.exists_leftInverse_of_injective`, `Mathlib/LinearAlgebra/Basis/VectorSpace.lean:240`; and `TauCeti.exists_forall_dual_pos_iff`, `TauCeti/Geometry/Convex/Cone/Alternative.lean:192`. The affine-map structure adds continuity to an affine map and does not assume compatible vector-space topology. Helly is applied in ℝ^s, where its finite-dimensional Hausdorff assumptions hold. The cardinal bound is initially for the vector span and then bounded by the ambient dimension. The left-inverse hypothesis is kernel=⊥, as supplied by the inclusion of bounded readers.

The other unchanged library locators retain the previous round's verification: `Finset.prod_univ_sum` in `Mathlib/Algebra/BigOperators/Ring/Finset.lean:160`, `Fintype.piFinset` in `Mathlib/Data/Fintype/Pi.lean:31`, the closed-convex-hull declarations in `Mathlib/Analysis/Convex/Topology.lean:313`, and the exponential/logarithm inequalities in `Mathlib/Analysis/Complex/Exponential.lean:659` and `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`. No new Lean declaration or import is introduced in this round.

Current supplier texts were reopened:

| Consumer | Provider | Interface |
| --- | --- | --- |
| 1.1,1.6,2.11 | packages/HyperfiniteLengthCategoriesPartII/design/README.md, §4.10(a),(e), lines 1150–1196 | Positive finite-support measures, probabilities, bind, Cauchy–Schwarz and weights |
| 4.17 | packages/HyperfiniteLengthCategories/design/README.md, §§1.1,1.3,2.4,2.5, lines 72,122,159,204 | Samples/capture; trims and upper stages; representation and transfer |
| 4.18–4.21 | Same, §§3.6,3.7,3.8,4.13, lines 248,301,340,519 | Internal maps and arithmetic; horizon; finite-set and standard-number bounds |
| 4.16,4.19–4.21 | packages/HyperfiniteLengthCategoriesPartV/design/README.md, §§1.1–1.2, lines 35–84 | Forms, fitting, parameter triple, observers, nearness and Ready |
| 4.18 | packages/GlobalAndLocalRegisters/design/README.md, §1.1(a)–(b), lines 48–54 | Cardinal upper levels, finite sets, maps and powersets |
| 2.11 | TauCetiRoadmap/ConvexAnalysisAndDuality/README.md, §1.5, second statement, pull request 8496, lines 246–249 | Strict positive probability-vector separation of a compact convex set avoiding the closed negative orthant |

The strict separation addition is absent on main and present at the inspected open head. The design report already records the provider revisions 8496 and 8975. The overlap information also identifies 8982 as a carrier of that addition; this introduces no new dependency when the already named provider supplies the same statement. No cited id is listed as dropped and no other open pull request changes this roadmap. The addition belongs to ConvexAnalysisAndDuality, not to the present roadmap.

Comparison citations also resolve: MultivariateMomentProblemsAndPositivstellensatze §5.1 is finite-dimensional positive cubature; ApproximateNashEquilibria §3.1 is approximate thinning against finitely many bounded tests; NonstandardExtensionsAndTransfer §4.7(a) is countable saturation. The finite-support specialisation used here is explicitly related to the first and implemented using the existing Carathéodory theorem. The six closest scopes were read at their available heads/main: their price wallets, scene costs, expanding-net sampling and integer-constraint witnesses do not own the present selection theorem. General separation and bounded-universe infrastructure remain with the named suppliers.

Overlap check: read SamplingFromExpandingNetsPartII, PressureLawsAndTaggedPacketsPartII, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPacketsPartIV and FiniteLinearConstraintCertificates; shared convex alternatives belong to ConvexAnalysisAndDuality, and shared universe/measure infrastructure belongs to HyperfiniteLengthCategories and its Parts. No second owner of the challenge game, simultaneous near-minimizer selection or readiness proof was identified.

The dependency check returned:

```text
candidate: SimultaneousNearMinimizers is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 691 edges, 0 problem(s)
```

The section check returned:

```text
sections: 0 finding(s) against 9546b4a45952 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: simultaneous selection, 6 clauses: compact convex desk → §2.9; continuous affine costs → Conventions; finite tasks/nonempty candidates/budget → §§1.2,2.12; 2R-cell cost bounds → §2.12; sparse or elementary docket → §1.8(c),(d); all comparison cells retaining R-feasibility → §2.12(a)–(c).

Downstream use: response trees, 5 clauses: good clock/reach → §3.13(a); Base⊆L and reach(r₀+k) feasibility → §3.14; bounded finite query bundles → §3.13(b); one response → §3.13(c); prefix-monotone extensions with all eligible responses → §3.14.

Downstream use: readiness, 7 clauses: bounded universe → HyperfiniteLengthCategories §§2.4–3.8; readers/menus/parameters → HyperfiniteLengthCategoriesPartV §1.1; fullness and universal near-observer guard → its §1.2; admissible collection clock → §§3.15,4.18,4.19(c); reserve-capacity trail → §4.19; full observer → §4.20; internal choice satisfying Wins → §4.21. The escape observer uses the same pinned values but may differ elsewhere, so the universal guard is retained.

Filed text: 21 sections compared; departures: none.

### Filed text comparison

These are the numbered sections of the filed text, board issue 41572. Status T1 and the coordinate closed-term provenance are retained; the added general forms are distinguished from that provenance.

| Filed section | Design location | Result |
| --- | --- | --- |
| 1 | 1.1 | Reworded; explicit product added beside joint-law existence |
| 2 | 1.2 | Reworded |
| 3 | 1.3 | Reworded |
| 4 | 1.4 | Reworded |
| 5 | 1.5 | Reworded |
| 6 | 1.6 | Reworded |
| 7 | 1.7 | Reworded; repaired added Check does not change filed theorem |
| 8 | 1.8 | Reworded; elementary obstruction retained in (d) |
| 9 | 2.9(d) | Coordinate form retained alongside general (a)–(c) |
| 10 | 2.10(b) | Coordinate form retained |
| 11 | 2.11(b) | Same result; same supplier addition followed to ConvexAnalysisAndDuality §1.5 |
| 12 | 2.12(b),(c) | Main and elementary bounds both retained; F03 repaired |
| 13 | 3.13(d) | Coordinate form retained |
| 14 | 3.14(b) | Coordinate form retained |
| 15 | 3.15 | Constants retained |
| 16 | 4.16 | Retained, with arbitrary choices made explicit |
| 17 | 4.17 | Reworded |
| 18 | 4.18 | Reworded; window renamed size bound |
| 19 | 4.19(c) | Collection case retained beside admissible-clock form |
| 20 | 4.20(c) | Collection observer retained |
| 21 | 4.21(b) | Unconditional readiness and proved status retained |

### Beyond the filed text

The explicit product law/API, general continuous-affine desk results, parameter-triple results for admissible clocks, additional Checks and BK22 background are additions. This repair adds the weaker-growth version of §2.12(c) beside its filed corollary. None replaces a filed target.

Source independence: 23 passage comparisons with four sources, comprising the fifteen sampled sections, five further formal-source comparisons (thinning, joint resampling, obstruction, observer and readiness, with unchanged observer prose covered by the previous round), and the three manuscript/background comparisons; no copied expression identified. Largest share OAI26lib, 21 of 43 explicit source-key occurrences in numbered layers (OAI26BSD 13, OAI26TSF 7, BK22 2). Its module dependencies, rather than a chapter contents sequence, force game→selection→responses→readiness through §§2.12,3.13,4.19–4.21. The manuscripts' section arrangements do not map to these four layers.

Research link: OpenAI (2026), OAI26lib Picks and Ready, carries selection and readiness; OAI26BSD §3.3.2 and OAI26TSF §7.3.2 connect local answers to the arithmetic programme. BK22 §1 places the convex inputs in Helly-type combinatorics. These are connections stated by the read sources, not an audit of the entire arithmetic assemblies.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying selection and readiness. The field is convex geometry and mathematical nonstandard analysis. The lowest inputs meet pinned Carathéodory, Helly and separation APIs; the supplied manuscripts give the arithmetic applications. The additional affine forms use the same finite-dimensional images.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No external Lean development was built; reading a closed proof term does not freshly verify its transitive imports.
- There is no Suggested.lean at the design stage. Thus no actual signatures, imports, one-tactic padding probes or `#check @name` binder checks are claimed. The package must supply acceptance signatures for statable headlines and explain missing carriers for others.
- This review does not independently certify the full downstream arithmetic proofs or the source collection's release as a whole.
- Untouched computed cases and unchanged ancillary library/manuscript checks are retained from the previous round as explicitly identified above; they are not represented as fresh elaboration or full external proof verification.

Automatic checks set aside as false positives: the four citation lookups reporting HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegisters absent from main/open pull requests do not establish absence of suppliers. Their board design files were reopened and supply the cited sections.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "02d0945bd27bee4ae60e82a9d4e9e0372ad9b83c", "job": "REV-DESIGN-SimultaneousNearMinimizers~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
