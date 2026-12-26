<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45884#issuecomment-8081694913 -->
Review (codex) of af6babf

Verdict: needs_changes

**Source independence:** 23 passage comparisons across four sources, including the fifteen sampled sections and additional thinning, joint-law, panel and selection passages; no copied prose identified. Within numbered layers, OAI26lib accounts for 21 of 43 explicit source-key occurrences (OAI26BSD 13, OAI26TSF 7, BK22 2). The formal source has a module dependency structure rather than a chapter contents list: the design's game→selection→responses→readiness order is forced by §§2.12,3.13,4.19–4.21, and is not the manuscripts' chapter arrangement.

**Research link:** OpenAI (2026), OAI26lib P/Picks.lean and P/Ready.lean, carries the convex selection and readiness results; OAI26BSD §3.3.2 and OAI26TSF §7.3.2 connect local answers to the arithmetic programme. BK22 §1 situates the finite convex inputs in Helly-type combinatorics. This describes source connections, not independent certification of the arithmetic assemblies.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying the selection and readiness targets. The field is convex geometry and mathematical nonstandard analysis. Its finite inputs meet pinned Carathéodory, Helly and separation APIs; the named arithmetic connections appear in the supplied manuscripts. General affine variants use those same finite-dimensional images.

1. **F01** (P2) The selection theorem in the summary needs a nonempty candidate set.

   The headline as stated admits data for which no selection exists. In `packages/SimultaneousNearMinimizers/design/README.md`, lines 5–7, C is merely a set, whereas §2.12(a), line 340, correctly requires it to be nonempty. Take one task, C = ∅, Ω = {0} in ℝ, L = ∅, e = M = 1, R = 16 and T = 2. The budget inequality is 16 ≤ 16, the growth inequality is 2 < 4, and L is feasible through every natural number. All cost hypotheses hold vacuously, but the set of maps I → C is empty. Add “nonempty” before “set C of candidates” in line 5. This excludes precisely the displayed obstruction and agrees with OAI26lib, P/Picks.lean, `picks`, whose signature has `[Nonempty C]` (extraction line 106).

2. **F02** (P2) Every plan already uses only finitely many candidate values.

   The Check of §1.7, line 223 of the design README, falsely says that the construction cannot thin an arbitrary plan because it might use infinitely many values. A plan is a finite-support probability on rows (§1.2(b), line 90), and the task set is finite. For any plan P the set s = ⋃ over a ∈ supp P of {a_i : i ∈ I} is finite, with #s ≤ #I·#supp P, so §1.7(a) applies to P itself. In particular, with one task, C = ℕ and P = δ_0, the single test [a = 0], whose expectation is 1, forces any matching probability D to be δ_0; therefore E_D[inc(w)] = w(0) = E_P[inc(w)] for every table w. The infinite ambient candidate set causes no obstruction.

   Replace the explanation with: “Every plan uses finitely many candidate values. Applying this to the pool supplies the uniform estimate #s ≤ R⁶·n·vw needed for the subsequent bounds; for an arbitrary plan the estimate instead depends on its support.” Keep §1.7(a) and its proof. OAI26lib, P/Scatter.lean, `scatter` and `card_keys` (extraction lines 37–43 and 67–72), make this distinction explicitly in their hypotheses and bounds.

3. **F03** (P2) The design omits the filed selection theorem with the elementary feasibility bound.

   A reader loses a quantitatively different conclusion that the filed text expressly promises. In the filed text, board issue 41572, §12, the Relation states the selection conclusion under feasibility through R⁵·(#I·R + 1)^(#I·T), using the elementary obstruction. The design's §2.12 Relation, line 348, retains only the qualitative comment that this route puts #I into the exponent. Neither §2.12 nor its plan entries state the alternative bound. Section 1.8(d) supplies the elementary obstruction, but does not itself state its selection consequence.

   Restore the filed quantitative statement beside §2.12's existing statements, with its budget, nonempty candidates and cost deductions, and add the corresponding plan target. It follows by the same argument as §2.12: each row uses at most R⁵ cells, and the elementary docket has at most (#I·R + 1)^(#I·T) rows. For #I = 1, R = 16, e = M = 1 and T = 2, these give respectively 1,048,576 cells per row and 289 rows, hence 303,038,464 cells, rather than 16^47. This confirms that the missing statement is a distinct bound, not a rewording of the displayed headline. Retain the filed growth hypothesis; a version using the weaker growth assumption of §1.8(d) can be additional.

**Summary.** The design needs three corrections before acceptance: the summary omits nonemptiness of the candidates, the presentation Check incorrectly excludes arbitrary plans, and a filed alternative selection bound is missing. The sampled formal-source signatures support the principal constants and the unconditional readiness conclusion. There are three P2 findings, no small corrections and no format notes; elaboration is unavailable in this design lane.

## Verified sound

This is a first review, with no earlier findings or maintainer notes to reconcile. The design has 21 numbered sections, 63 plan targets and four layers; the plan declares no supplier additions. The observations below concern the statements and cases actually identified, rather than asserting that finite examples prove the theorems.

The four headlines are the sparse obstruction (§1.8(c)), selection (§2.12), trees of local responses (§3.14), and readiness (§4.21). There is no Suggested.lean in this design. Consequently there are no sorried declarations to probe, no Lean imports or section-variable types to elaborate, and no padding verdict on a Lean file. At the package stage the finite selection and response statements can be expressed with real-bodied predicates on existing convex sets, finite sets and continuous affine maps. The bounded-universe readiness statement additionally needs its supplier carriers. No stand-in signature is present in this design.

The definitions of certificates are mathematical predicates and the rounds are existence theorems, rather than executable algorithms. The general affine forms are retained alongside the filed coordinate forms. Compactness and separation are applied in the finite-dimensional query image; neither requires topological vector-space compatibility on the original E. No copied source passage, machine path, sorry'd data or set_option was found in the design files.

### Computed adversarial cases

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| Summary selection | I singleton, C empty, Ω singleton, L empty; e=M=1, R=16, T=2 | Budget 16=16; growth 2<4; every finite locus {0}; number of selections 0 | False headline | R01 |
| 1.1 thinning and product | P=(δ₀+δ₂)/2, test id; two fair coins | Mean 1 versus Dirac means 0 or 2; diagonal-coupling equality test 1 versus resampled 1/2; product 1/2 on both sides | Support restriction and product convention matter | None |
| 1.2 budget, claims, Q | One task, e=1/2, M=2, R=64; challenger δ₂ | 32=32; table (2,1): 1.5≤2; reversed: 3>1; Q=1 and E[Q]=1 | Correct | None |
| 1.3 reference and presented mass | Two tasks, e=M=1, R=32; reference row has hit (1,0), presented row has hit (0,1) | Reference masses (1,1); presented masses (1−1+0,1−0+1)=(0,2) | Presented measures need not be probabilities | None |
| 1.3 bill | One task, constant table 1, e=M=1, R=16 | Sum of 16 unit contributions=16=R·1; telescoping bound 16≤16+1 | Correct | None |
| 1.4 start and finish | Singleton candidates; e=M=1, R=16; B=1 | One support atom≤16; bill=16; finish chain at B=1 is 16≤16≤16 | Strict B<1 is essential to the contradiction | None |
| 1.5 incidence | R=48, slots 0 and 2, slopes 1152 and 0 | Difference 2304=R²; residue 0 modulo 2304, but 2304 modulo 110592 | Claimed modulus separates the second intersection | None |
| 1.6 energy and exposure | Constant reference panel, one task, e=M=1, R=16, B=1 | off=0; 0≤1/256 and 0≤1/16; exposure 16≤17 | Correct | None |
| 1.7 arbitrary-plan Check | C=ℕ, one task, P=δ₀; test [a=0] | Matched expectation 1 forces D({0})=1; all incurred expectations equal w(0) | Check's exclusion is false | R02 |
| 1.7 widths | R=16,n=k=H=1,d=16 | vw=69633; rw=1168247881745; dw=19860213989648; 1+R²rw=299071457726721; both≤1208925819614629174706176=R²⁰ | Correct bounds | None |
| 1.8 sparse and elementary obstruction | e=M=1,R=16,n=1 | T=0: 2<1 false; T=2: 2<4 true; constant table gives inc=1<2=(1+e)riv on each row; one row already obstructs | Correct boundary and direction | None |
| 2.9 deduction and feasibility | Ω=[0,3], cells [0,1],[1,2],[2,3]; also Ω=∅ | Single loci nonempty; first∩third=∅; through 0 iff Ω≠∅; empty desk locus=∅ even for zero cells | Correct | None |
| 2.10 pin | Ω=[0,2], cells [0,1],[1,2], identity query | Common intersection {1}; pin v feasible through 2 iff v belongs to both intervals, hence v=1 | Correct | None |
| 2.11 separation | Segment (2,−1) to (−1,2), π=(a,1−a) | Endpoint pairings 3a−1 and 2−3a; both positive iff 1/3<a<2/3; a=1/2 gives (1/2,1/2), a=1/3 gives (0,1) | Strictness correct; empty I would have mass 0, excluded by nonempty locus and deduction | None |
| 2.12 selection | Singleton desk, costs 1 and 3, e=1/2, M=3,R=96,T=5 | Budget 48=48; 6<7.59375; cheap choice 1≤1.5 and 1≤4.5; expensive choice 3≤1.5 false | Correct theorem with C nonempty | None |
| Filed alternative selection | n=1,R=16,T=2,e=M=1 | R⁵=1048576; (nR+1)^(nT)=289; product=303038464 | Quantitative consequence missing | R03 |
| 3.13 clocks and empty menus | (e,M,T,N,r)=(1,1,2,1,16) | Budget 16=16; growth 2<4; reaches 16,16⁴⁹,16²⁴⁰¹; at k=1, 2·16⁴⁷≤16⁴⁹ since 2≤256; empty menu has 0 nonempty obligations | Correct | None |
| 3.14 trees | k=0,r₀=0, same clock | Only list has length 0; F=L; reach(0)=16≥3; number of response obligations 0 | Correct base case, not a substitute for the general tree theorem | None |
| 3.15 schedule | p=2,n=16 | e=1/4,T=64,N=256,r=16777216; 30265.574≤4194304; 14.778<1593091.911 | Correct numerical Check | None |
| 3.15 large-parameter estimate | k=1,u≥1000,t=l/u≥1 | 16(22t+7)=352t+112≤464t≤1000t≤l | Final exponent estimate has the stated slack | None |
| 4.16 tickets | p=10, constant readers 2,3; W=1 and t of size 2 | Residual coordinates 8,7,5 for readers 2,3,5; σ values 2,3,5 with 2+3=5; no world containing t has size≤1, so holds(t)=∅ | Normalisation and negative control correct | None |
| 4.17 queue and transfer | Least stage; constant representatives a=2,b=3, relation < | Queue length 0, empty prefix; transferred 2<3=True and representative predicate 2<3=True | Correct boundary and transfer convention | None |
| 4.18 coding | Empty scroll; one scroll letter with a singleton query and no menus, n=1 | Bundle sizes (0,0) and (1,0), respectively≤(1,1); reader/menu upper levels 33/34 from 32→33→34 | Correct upper bounds, not claims of minimal cardinal level | None |
| 4.19 trails | Reserve 0; constant feasible family with only empty-query obligations | Required starting reach is reach(capacity+0)=reach(capacity); 0+capacity=capacity, agreeing with the escape construction | Correct reserve arithmetic; not a finite model of the collection | None |
| 4.20 residual and observer | A known pin v_f=4, precision 10 | residual(f)=4; eval(f)=6; precision−eval(f)=4 | Correct sign and consistency | None |
| 4.21 readiness comparison | precision 10, evaluations 8 and 5, ceiling 100 | Residuals 2 and 5 are in (1,100); 2≤1.01·5=5.05; reverse 5≤2.02 false | Correct direction within the window | None |

### Sources and locators

The fifteen seeded sections were compared to the following declarations in the cached OAI26lib text at commit 25d68c0. Extraction line numbers here include the extraction header; the design correctly cites file and declaration instead. These are signature and proof-text checks, not a build of the external development.

| Section | Source locator opened | Outcome |
| --- | --- | --- |
| 1.2 | P/Game.lean, Budget, Game, Q, eval_Q, eq_Q, incur_joint; lines 16–97 | Nonempty tasks and candidates, mass-one condition and all six budget conditions agree |
| 1.3 | P/Flow.lean, rise, advance, float, card_float, due; P/Bill.lean, bill_flat, bill_float | Measures versus probabilities and t<R/t≤R bounds agree |
| 1.4 | P/Certificate.lean, Cert, Can, can_zero, finish; lines 21–46 | Test quantifiers and the factors #K+1 and 2H agree |
| 1.6 | P/Energy.lean, variance, error, exposure; lines 33–54 and 96–98 | Diagonality, boxed costs, 1/R², M/R and RB+nM agree |
| 1.7 | P/Scatter.lean, scatter, present; P/Widths.lean, widths | Stated theorems agree; source does not justify the added Check in R02 |
| 1.8 | P/Round.lean, step, many_rounds, obstruct; lines 33–76 | H≥1, strict growth and powers 1+20T, 2+20T agree; (d) has its own mathematical route |
| 2.9 | P/Ledger.lean, Cell, Desk, Ded, Viable, gather, fail, fail_one; lines 20–127 | Coordinate definitions and deductions agree; general affine setting explicitly additional |
| 2.10 | P/Pin.lean, Pins, pin; lines 19–55 | (#s+1)n and pin by one cell agree, including n=0 |
| 2.11 | P/Separate.lean, orthant, separate; lines 23–61 | Source uses a continuous linear map; design keeps this as (b) and labels affine (a) additional |
| 3.13 | P/Clock.lean, OK, span, split; P/Response.lean, Answer, Break, Response, respond | Coordinate X nonempty and good-clock assumptions retained |
| 3.15 | P/Schedule.lean, schedule_ok, scheduled; lines 41–57 and 114–138 | Four exponentials, natural ceiling, k≥1 and factor 17/16 agree |
| 4.16 | P/Tickets.lean, clamp, realizes, honored, feasible; lines 38–45, 81–82, 124–131 | Linear retraction, bounded-reader positivity and nN≤W agree |
| 4.17 | NS/ShelfQueue.lean, test₂, capacity_large, capacity_small, queue_short, queue_bound, queue_mono, queue_hits; lines 16–89 | Two-stage transfer and queue claims agree |
| 4.20 | P/Observe.lean, consistent3, atExists, residual, at_pin, observer; lines 53–90 | Three-event consistency and precision minus residual agree |
| 4.21 | P/Ready.lean, witness, Trail.spec, Oracle.ready; lines 62–94 | External closed term has no headline hypothesis; guard is used at the second observer |

Further comparisons covered thinning, product resampling, panel incidence and the selection signature. The manuscript locators are comparisons, not replacement proofs: OAI26BSD Definition 3.25, Theorem 3.26 and Lemma 3.27 are on printed p. 46 (extraction lines 2203–2248), with strict separation on p. 47 and the elementary-extension proof on pp. 49–50. OAI26TSF Definition 7.5 and Theorem 7.6 are on printed p. 130 (lines 6434–6449), with the square-root feasibility recurrence and Helly argument on printed p. 131 (lines 6459–6489). BSD includes optimisation of internally finite candidate sets; TSF's theorem only provides local answers. BK22 §1, lines 18–22, states the finite-dimensional Helly and Carathéodory results used for background. All four cited works have manifest entries; no source fetch or manifest change was necessary.

### Library and supplier audit

At the pinned Mathlib, the key declarations opened were `eq_pos_convex_span_of_mem_convexHull` in `Mathlib/Analysis/Convex/Caratheodory.lean`, line 126; `AffineIndependent.card_le_finrank_succ` in `Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean`, line 349; `Convex.helly_theorem_compact'` in `Mathlib/Analysis/Convex/Radon.lean`, line 192; `LinearMap.exists_leftInverse_of_injective` in `Mathlib/LinearAlgebra/Basis/VectorSpace.lean`, line 240; and `ContinuousAffineMap` in `Mathlib/Topology/Algebra/ContinuousAffineMap.lean`, line 34. The last bundles an affine map and continuity without imposing compatibility of the domain topology with the vector operations. Helly's Hausdorff and finite-dimensional hypotheses are met in ℝ^s. The left inverse uses kernel equal to bottom, equivalent here to injectivity.

Other located inputs include `Finset.prod_univ_sum` at `Mathlib/Algebra/BigOperators/Ring/Finset.lean`, line 160; `Fintype.piFinset` at `Mathlib/Data/Fintype/Pi.lean`, line 31; the three closed-convex-hull declarations at `Mathlib/Analysis/Convex/Topology.lean`, lines 313–319; and the exponential/logarithm inequalities at `Mathlib/Analysis/Complex/Exponential.lean`, line 659, and `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`, lines 309 and 314. The compared finite-family alternative is `TauCeti.exists_forall_dual_pos_iff`, `TauCeti/Geometry/Convex/Cone/Alternative.lean`, line 192. These inputs are cited rather than claimed as new library work.

Supplier resolution used the board designs where there is no content pull request. In particular:

| Consumer | Supplier sections read | Interface checked |
| --- | --- | --- |
| 1.1, 1.6, 2.11 | packages/HyperfiniteLengthCategoriesPartII/design/README.md, §4.10(a),(e), lines 1150–1196 | Nonnegative finite-support weights, bind, probabilities, Cauchy–Schwarz and the Finsupp comparison |
| 4.17 | packages/HyperfiniteLengthCategories/design/README.md, §§1.1,1.3,2.4,2.5 | Capture, trims, common upper stages, representation and transfer |
| 4.18 | HyperfiniteLengthCategories §§3.6–3.8 and 4.13(b); GlobalAndLocalRegisters §1.1(a),(b) | Internal arithmetic, horizon and cardinality upper bounds |
| 4.16, 4.19–4.21 | packages/HyperfiniteLengthCategoriesPartV/design/README.md, §§1.1–1.2 | Supported forms, fitting sets, parameter triples, observers, nearness, specification and Ready |
| 2.11 | TauCetiRoadmap/ConvexAnalysisAndDuality/README.md, §1.5 at pull request 8496, lines 241–280 | Second statement is exactly compact-convex strict separation by a probability vector |

ConvexAnalysisAndDuality on main has §1.4 followed by Examples, without §1.5. The open addition was opened and supports the use. The design author's report explicitly identifies pull requests 8975 and 8496 as its providers; this must remain an explicit merge dependency when the package is ported. The filed §11 citation follows that same addition to its assigned section, rather than substituting another result. The other overlap leads describe the same anticipated section; no second ownership of the selection theorem was found.

The main roadmaps ConvexAnalysisAndDuality and FiniteLinearConstraintCertificates were read for scope and practice. The six closest scopes distinguish their wallets, pressure costs, sampling rigs and integer-polyhedron witnesses from this roadmap's challenge game and finite-feasibility selection. Object searches across the roadmap index and the pinned analysis libraries did not locate another owner of this selection statement. The shared separation theorem stays with ConvexAnalysisAndDuality; the universe, finite-support measure carrier, observer class and cardinality calculus stay with their named suppliers.

Overlap check: read SamplingFromExpandingNetsPartII, PressureLawsAndTaggedPacketsPartII, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPacketsPartIV and FiniteLinearConstraintCertificates; shared general convex alternatives are owned by ConvexAnalysisAndDuality, shared bounded-universe infrastructure by HyperfiniteLengthCategories and its Parts; no duplicate ownership of the challenge game, selection lemma or readiness proof found.

The requested dependency check returned:

```text
candidate: SimultaneousNearMinimizers is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 140 roadmaps, 694 edges, 0 problem(s)
```

The requested section check returned:

```text
sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: selection, 6 clauses: compact convex desk and finite-cell feasibility → §2.9; continuous affine costs → Conventions; finite tasks/nonempty candidates and budget → §§1.2,2.12; bounded costs deduced with 2R cells → §2.12; sparse obstruction → §1.8(c); one choice per task retaining R-feasibility → §2.12. The summary discrepancy is R01; the alternative filed quantitative version is R03.

Downstream use: simultaneous local responses, 5 clauses: good clock and reach → §3.13(a); Base⊆L and initial feasibility → §3.14; finite query bundles and menus → §3.13(b); one response → §3.13(c); prefix-monotone extensions and every eligible bundle of lists of length≤k → §3.14.

Downstream use: unconditional readiness, 7 clauses: bounded universe → HyperfiniteLengthCategories §§2.4–3.8; fitting readers/menus and parameters → HyperfiniteLengthCategoriesPartV §1.1; fullness and near-observer guard → its §1.2; admissible collection clock → §§3.15,4.18,4.19(c); reserve-capacity trail → §4.19(b); full observer → §4.20; internal selection satisfying Wins → §4.21. The source's Ready term preserves the universal near-observer guard; replacing it by a guard only at the chosen observer is not justified.

Filed text: 21 sections compared; departures: R03.

### Filed text comparison

The references below are to the filed text, board issue 41572.

| Filed section | Design location | Result |
| --- | --- | --- |
| 1 | 1.1 | Reworded; existence of a joint law retained, explicit product added |
| 2 | 1.2 | Reworded |
| 3 | 1.3 | Reworded |
| 4 | 1.4 | Reworded |
| 5 | 1.5 | Reworded |
| 6 | 1.6 | Reworded |
| 7 | 1.7 | Reworded; new Check addressed by R02 |
| 8 | 1.8 | Reworded; elementary Relation promoted to (d) |
| 9 | 2.9(d) and (a)–(c) | Coordinate form retained; affine-space form added |
| 10 | 2.10(b) | Coordinate form retained |
| 11 | 2.11(b) | Retained; citation follows the same supplier addition to ConvexAnalysisAndDuality §1.5 |
| 12 | 2.12(b) | Main theorem retained; alternative bound NOT CARRIED, R03 |
| 13 | 3.13(d) | Coordinate response form retained |
| 14 | 3.14(b) | Coordinate tree form retained |
| 15 | 3.15 | Reworded, constants retained |
| 16 | 4.16 | Reworded; arbitrary choices of retraction and bounds made explicit |
| 17 | 4.17 | Reworded |
| 18 | 4.18 | Reworded; window renamed size bound |
| 19 | 4.19(c), using (a)–(b) | Collection case retained beside parameter generalisation |
| 20 | 4.20(c), using (a)–(b) | Collection case retained beside parameter generalisation |
| 21 | 4.21(b) | Unconditional headline and status retained |

### Beyond the filed text

Added material consists of the explicit product measure and its API, general continuous-affine versions of the finite desk results, parameter-triple versions through admissible clocks, additional Checks, and the BK22 background citation. The elementary obstruction itself was already in the filed §8 Relation. The original coordinate results and the original unconditional readiness statement remain named targets.

Source independence: 23 passage comparisons across four sources, including the fifteen sampled sections and additional thinning, joint-law, panel and selection passages; no copied prose identified. Within numbered layers, OAI26lib accounts for 21 of 43 explicit source-key occurrences (OAI26BSD 13, OAI26TSF 7, BK22 2). The formal source has a module dependency structure rather than a chapter contents list: the design's game→selection→responses→readiness order is forced by §§2.12,3.13,4.19–4.21, and is not the manuscripts' chapter arrangement.

Research link: OpenAI (2026), OAI26lib P/Picks.lean and P/Ready.lean, carries the convex selection and readiness results; OAI26BSD §3.3.2 and OAI26TSF §7.3.2 connect local answers to the arithmetic programme. BK22 §1 situates the finite convex inputs in Helly-type combinatorics. This describes source connections, not independent certification of the arithmetic assemblies.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying the selection and readiness targets. The field is convex geometry and mathematical nonstandard analysis. Its finite inputs meet pinned Carathéodory, Helly and separation APIs; the named arithmetic connections appear in the supplied manuscripts. General affine variants use those same finite-dimensional images.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No external source development was built. A closed term seen in source is not a fresh kernel verification of the development or its transitive imports.
- There is no Suggested.lean yet, so acceptance-test completeness, the one-tactic padding probe and explicit `#check @name` binder inspection remain package-stage checks.
- The complete downstream arithmetic assemblies were not audited; the downstream-use check here stops at the selection, response and readiness interfaces this design supplies.
- Open supplier revisions were not merged into main. The strict separation statement was read at the supplied open head; its availability on main remains dependent on the recorded supplier merge.

Automatic checks set aside as false positives: the unresolved lookup of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegisters as absent roadmaps. Their board design files exist and the dependency check includes them; absence from the content pull-request index does not establish absence from the board.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "af6babfe21dada0a06090387eb0de07012a77f0c", "job": "REV-DESIGN-SimultaneousNearMinimizers", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
