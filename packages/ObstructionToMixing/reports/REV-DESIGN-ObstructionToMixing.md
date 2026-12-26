<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45899#issuecomment-8081738130 -->
Review (codex) of 6eb895b

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources, including all 15 sampled sections and 0.29, 1.3, 2.12, 3.18, 4.22; no copied prose identified. Counting section/source locator occurrences, OAI26lib has 29 of 38 and OAI26TSF 9 of 38. The formal collection is organized into dependency-linked files, not a chapter table of contents; the design groups these by prices, obstruction, coding, selection and media. The manuscript contents were compared: no one-to-one chapter sequence. Layer 1 supplies both the obstruction and the coder; 3.16 supplies 3.17, which supplies selection; 5.23 supplies the tape projections and then media. These mathematical dependencies explain the relevant orders.

**Research link:** The README and OpenAI (2026), OAI26TSF §12.4, connect this finite construction and binary-idempotent obstruction to the later veto used by the collection's arithmetic assemblies for elliptic L-functions, rank identities and finiteness of Tate–Shafarevich groups. This review does not infer unconditional arithmetic theorems from those assemblies.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the openai/math formal collection carrying these cubes, prices, register maps and media. It settles the unrefereed-publication and fit tests here. The objects and conclusions are mathematical; the bottom interfaces use finite sets, real analysis, abelian groups and lattice valuations already accessible in Mathlib or named suppliers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The bare-number length-category citations omit dependencies from the section check.

   An implementer cannot rely on the reported section graph to schedule Layer 2: its principal suppliers are absent from that graph. In `packages/ObstructionToMixing/design/README.md`, the convention at line 39 explicitly removes section signs from these citations; the Needs lines at 93, 357, 387, 417 and 445 use that convention. For example, the cube definition needs the actual objects of HyperfiniteLengthCategories §2.4 and HyperfiniteLengthCategoriesPartIII §3.9, yet line 357 writes `HyperfiniteLengthCategories 2.4` and `HyperfiniteLengthCategoriesPartIII 3.9`. These are substantial dependencies, not descriptive references: the first supplies the internal stage and the second the subobjects in every cube. The corresponding statements exist in `packages/HyperfiniteLengthCategories/design/README.md`, line 159, and `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, line 391. The section check below reports only the two open suppliers and succeeds without resolving the length-category citations.

   Restore the full supplier name and section sign on each Needs citation and in the Dependencies paragraphs, and change the convention at line 39 accordingly. For instance use `HyperfiniteLengthCategories §2.4` and `HyperfiniteLengthCategoriesPartIII §3.9`. Keep the mathematical owners and their section numbers. The absence of these board designs from the content index should be reported as a checker limitation, not hidden by a different citation spelling. No new supplier addition is needed for these two examples.

2. **F02** (P2) The comparison in 1.5 assigns the wrong exponent to the box width.

   The comparison gives a false account of the mass formula, obscuring precisely why the price has different numerator and denominator exponents. In the Locators paragraph of 1.5, `packages/ObstructionToMixing/design/README.md`, line 237, the text attributes exponent p + 2 to BR. OAI26TSF §12.4.2, printed page 342, gives the width contribution (BR)^d and the radius contribution (√d·PQ)^(−p−2), with p = d + g (OAI26TSF lines 17023–17033). These are not interchangeable: holding the other factors fixed and taking BR = 2, d = 2 and g = 6 gives 4 for the former contribution and 1024 for the claimed one.

   Replace the mathematical comparison with: “The lane mass has width factor (BR)^d and inverse-radius factor (√d·PQ)^(−p−2), where p = d + g; with six tags, the P exponent is d + 8.” This preserves the author's comparison and its locator, and gives 2² = 4 in the witness. No change to the price definition or theorem 1.5(a) is needed.

**Summary.** The design needs changes to make its length-category dependencies visible to the section checker and to correct a mathematical formula in its comparison with the manuscript. The sampled formal-source statements, the reciprocity calculation, the stencil constant and the finite coder tests support the intended construction. There are two blocking findings, two small corrections and no format notes; this is a design review, with no Lean elaboration available.

## C01 — The spectator-drop conclusion is on printed page 343.

The locator of 1.6 at line 263 points to page 342 for the conclusion jh/2 + o(h) and j = 3. The paragraph begins there, but the conclusion and terminal value are on printed page 343: OAI26TSF lines 17067–17084, following the printed running head at line 17064. Cite pp. 342–343 in that paragraph and in the corresponding manifest locator; the result itself is correctly described.

## C02 — The singleton Check of 2.12 proves a stronger bound than the displayed specialization.

The last Check of 2.12, line 456, says that (a) with one index “reads r ≤ dim D”. Literally the displayed weaker packing formula reads r − e ≤ dim D. The hypotheses do imply the stronger r ≤ dim D by the argument already given. Say “For one index the hypotheses give the stronger bound r ≤ dim D.” For r = e = dim D = 1, the displayed bound is 0 ≤ 1 and the stronger bound is 1 ≤ 1. Keep the Check.

## Verified sound

The review read the 29 numbered design sections, the plan's supplier and gap records, and the 27 numbered sections of the filed text. There was no earlier review to reconcile. Both gap records have this roadmap as owner and are stated in their own sections, 0.28 and 0.29, with their intended homes identified. Their not yet being supplier additions is appropriate at the design stage. No source file was copied into the repository, and no design, filing or manifest entry was edited by this review.

The four summary headlines are: the cube obstruction with its stencil inequality; exact price reciprocity with the price ratio and fog drop; injectivity of the one-bit assignment together with its tail; and the lane count for every medium. The plans for arbitrary separators and media preserve the chosen instances rather than replacing them. The pack conditions are genuine hypotheses of Cube, not a purported construction of a length category. The zero-object calculation below excludes a vacuous interpretation of that definition.

The general packing statement uses only an isotone modular valuation and ordered-group arithmetic. The telescoping increments are at least r − je, whose sum is nr − n(n−1)e/2; isotonicity bounds the final join by D. This argument does not require modularity of the lattice or normalization of v(⊥). The relative-rank input was checked against ContinuousRankLatticesAndFiltrationsPartIII §2.1(b), (d), (e), at pull request 7443, and its ordered-group extension against HyperfiniteLengthCategoriesPartIII §0.21.

The following table records independently recomputed witnesses. Finite toy instances for the coder test its recurrences, not the enormous stage estimates. Symbolic values in N, σ or δ are exact expressions rather than floating-point attempts to represent the stage's exponentials.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 0.28 environment | d=1000, s=10⁻⁶, zmin=M=10⁶⁰⁰⁰, ε=10⁻⁶⁰⁰⁰⁰ | d²s=1; s⁻¹⁰⁰⁰=zmin; εM¹⁰=1 | All validity bounds hold | none |
| 0.28 Up/Close | widths 0 and log 2; x=2,y=1; x=0,y=1 | 2≤1 fails; 2≤exp(log 2)=2 holds; reverse comparison at x=0 asks 1≤0 | Correct direction and zero behavior | none |
| 0.28 absolute error | a=1,x=1/2,y=1 | absolute error=1/2=a·y/2; reverse exponential bound 1≤e/2≈1.359 | holds | none |
| 0.29 packing | n coordinate lines; three lines in a plane, Y=0; empty family | n≤n; 3−3=0≤2; weak form −6≤2; empty LHS=0≤v(D)−v(⊥) | Leakage term and bottom subtraction necessary | none |
| 1.1 stage budgets | N=2⁴⁰,L=N⁵⁰⁰⁰⁰⁰⁰ | log(N⁴⁰)=1109.03549 vs log(10⁵ log L)=30.26024; log(10⁵N⁴⁰)=1120.54841 vs log(N⁹⁰ log 2)=2494.96334 | Correct inequality directions | none |
| 1.1 missing lower L bound control | L=N | log(N²⁰⁰ log 2)=5544.81093 vs log L=27.72589 | Lane budget fails for the excluded input | none |
| 1.2 shapes and moves | base=(w,0,0,0); erase red; k=0 | bits=0; erasing the only full non-fog hue would violate hit, so erase returns base; zero move adds 0 bits | Definition excludes the zero shape | none |
| 1.3 reciprocity | P(e)=21/10,B(e)=19/10,q(s_i)=3/2,q(k)=5/4 | P(t)B(s)−q(k)P(s)B(t)=1/400=x(k)defect(e); omitting q(k) gives 1121/1200 | exact rational equality | none |
| 1.4 pair | red=blue=0, mark=marker; terminal counts | pair=0; terminal pair=96(log 2)²N⁻¹⁸⁰≈46.12349N⁻¹⁸⁰≤1000N⁻¹⁸⁰ | Both extremes have correct sign | none |
| 1.5 ratio/loss | zero move; a=1/1000,n=100,b=0 | zero-move ratio=1, loss=toll=tax=0; 1−0.999¹⁰⁰≈0.09520785 between 0.09 and 0.1 | Bernoulli bounds consistent | none |
| 1.5 manuscript comparison | BR=2,d=2,g=6 | width factor=2²=4, claimed factor=2¹⁰=1024 | unequal | R02 |
| 1.6 count and signal | terminal; mark=0; red=blue=0, mark full | count=48,1,0; at mark=0 both signal expressions equal (log 2)³N⁻⁴⁰/2 | Natural truncation would incorrectly give 1 in the last case | none |
| 1.7 frequencies and knots | empty carrier; empty product; n=w=2,ρ=1,x=0 | complement frequencies 0,0 vs 1−0=1; empty product 1=1; knots ±1/2 give frequency 1 between 0 and 1 | Nonemptiness hypothesis correctly placed | none |
| 2.8 boards | terminal and red/blue pair | counts 48 and 0; cross((0,0,0),(0,0,1))=2, cross((0,0,0),(0,1,1))=1 | Orthogonality convention consistent | none |
| 2.9 cube | V=0, positive signal | clear and mist imply 48σ≤2σ/pop, hence pop≤1/24 | Cannot be a cube with infinite pop | none |
| 2.10 ride/joint costs | res full≤pop¹⁴¹; red ride length pop¹⁰⁰ | pop¹⁴¹σ/pop²⁰⁰=σ/pop⁵⁹≤δ; pop¹⁰⁰σ/pop¹²⁰=σ/pop²⁰≤δ | Correct exponent margins | none |
| 2.10 peeling | singleton index, f=g=clip=id | 1·dim H≤dim D under H≤D | Correct one-index reduction | none |
| 2.11 inks | mark-one and red/blue pair; diagonal/off estimates | counts 1 and 0; (σ−8δ)−12δ=σ−20δ; (σ+3δ)−(σ−8δ)=11δ | Correct constants supplied to stencil | none |
| 2.12 code | cross=3,2,1,0 | decode·encode coefficients 2,1,0,−1; in characteristic 2 the diagonal coefficient is 0 | No-2-torsion hypothesis essential | none |
| 2.12 stencil | 4096 glyphs,49 slots | 4096−49·48=1744; 4096·45076+147=184631443; quotient≈105866.65310<10⁶ | Correct obstruction constant | none |
| 2.12 singleton Check | r=e=dim D=1 | displayed specialization 0≤1; stronger direct result 1≤1 | Both true, description imprecise | C02 |
| 3.13 rise ratio | substitution of toll and tax | q(1)^d h^d/(1+t)^(d+8)=2α/(1+t)^8 | Correct factor 2 | none |
| 3.14 box widths | h=1−u, row=side(1+t) | side+span=row; zone+band·u=band | Width identities agree | none |
| 3.15 palette | error powers compared with 1/pack | A⁻³⁸=N⁻¹⁹⁰⁰⁰; price error N⁻¹³⁸; available fraction N⁻¹³⁰ | Both errors smaller than allowance for N≥2⁴⁰ | none |
| 3.16 register recurrence | 279 schedules, A=3,4,5; K=5,…,9; allowable integer T; bypass=1,3,5; three steps | 68,980 live (m,e,k) inputs; 68,980 distinct outputs when counted within each step; zero collisions; width remained in [A,4A] | Injectivity and width Checks pass | none |
| 3.16 wrong rounding | rate=7/9,width=4 | floor buckets=3: tickets 0 and 3 both give stamp=digit=0; ceil buckets=4: digits 0 and 3 differ | Negative control works | none |
| 3.17 assignment | same 279 schedules, Pass×[K]³ | 355,833 inputs and 355,833 distinct (assignment,tail) outputs within their schedules; zero collisions | Backward reconstruction supported | none |
| 3.18 tiles | T=K; neighbouring zone cells | rate=1 gives ymid(τ)−knot_K(field,k)=(τ−k)field/K; centre gap≥row=side+span>side | Direction and strict separation correct | none |
| 4.19 retention normalization | zone=band·h; K x-tiles per axis | (zone/h)^d=band^d; K^d side^d=retained·α | Correct normalizing widths | none |
| 4.20 sampling | k=A⁴⁰⁰,ε=A⁻⁴⁷; uncovered deficit A⁻⁴⁴ | 2kε²=2A³⁰⁶ vs log 2+A⁴⁷; uncovered bound≤2A⁻¹⁴¹≤A⁻¹³⁰ | Strict sampling margin and averaging correct | none |
| 4.21 boost/face count | probes 0,1; coordinates in [−1/2,1/2] | boosted intervals separated by 3; faces=8A⁹⁰¹N²⁰⁰=8A⁹⁰¹·⁴ | Separation exceeds 1/precision; count below A⁹⁵⁰ | none |
| 4.22 scores | v=1,v′=0,T=2,span=1,margin=1/2,y=1/2 in one coordinate | ysep(0)=0; score difference=1/2≥gap=1/4; xTone(y+z)=yTone(y)+zTone(z) | Sign and threshold direction correct | none |
| 5.23 idempotents | P(a,b)=(a,0) on F₂²; P=id on Z; trivial group | masses 2·2=4; write((1,0),(0,1))=(1,1); infinite mass product 0·1=0; trivial product 1·1=1 | Includes infinite and zero-dimensional cases | none |
| 5.24 board bound | N=2⁴⁰ | upper logarithmic estimate 4(5600+1)+48=22452<40000=log₂ A² | Correct coarse bound | none |
| 5.25 tape projections | g=(0,0,0), h=(0,0,1) or (0,1,1) | detect∘spread gives 0 or 1 in F₂; 2·2⁴⁷=2⁴⁸; total exponent 4cat+48w+marker−w+spec=4cat+47w+marker+spec | Mass and orthogonality agree | none |
| 5.26 lanes | blank; a cylinder with pool cardinal b and width I | blank has all tapes; source cardinal bI, target b(2I)=2bI | Correct induction base and doubling | none |
| 5.27 fibres | a pending i; identity of exponents | lanes/I=2^(bits+3cat−s_i); multiply by I gives 2^(bits+4cat) | No rounding in bypass; exponent nonnegative | none |

### Source sample

All fifteen seeded sections were checked against cached files of OAI26lib at commit 25d68c0. The formal library uses declaration locators, not printed pages. The source files' statements and standing variables were read; this is a textual verification, not a build of that development.

| Sample | Source locators read | Outcome |
| --- | --- | --- |
| 0.28 | Housing/Basic.lean Env and Env.Valid, lines 46–73; Housing/Ratio.lean Up, Close and their laws, lines 15–150 | Validity, signs, width conditions and total inverses agree |
| 1.1 | Geo/Envelope.lean envelope; Geo/Stage.lean Stage, lines 17–26; Geo/Hierarchy.lean s_rule through lane_budget | Includes half, dyadic n and both L bounds |
| 1.2 | Geo/Shape.lean Shape, erase, Move and its laws, lines 60–158 | Full non-fog hue and fallback erase preserved |
| 1.4 | Geo/Defect.lean identity, estimate, clear_close, clear_bound, clear_dial, nonneg, defect_rule | Error exponents and zero-fog hypothesis agree |
| 1.5 | Geo/Price.lean ratio_toll, loss, one_loss, clear_loss, fog_loss, fog_lead | Formal price laws agree; manuscript comparison has R02 |
| 1.6 | Geo/Tuning.lean near_clear, near_unit, price_le, lanes_load, signal_eq, lead_fog | Real subtraction and full-fog hypothesis agree; C01 corrects printed page |
| 2.9 | FW/Cube.lean Skeleton, Pack, Cube, lines 29–75 | All twelve cube conditions and pack naturality present |
| 2.10 | FW/Ride.lean ride_in, ride_short, ride_natural, ride_edge, ride_comm, drop_bill; FW/Joint.lean packed, joint | Legal families and costs retained |
| 2.11 | FW/Face.lean fog_bill, arm_bill, common_lower, common_paid, common_upper; FW/Ink.lean diagonal and off | Freshness, incidences and constants agree |
| 3.16 | Geo/Funnels.lean width_range, capacity_bound, load_bound; Geo/Engine.lean pair_inj, pair_ok, send_range, step_inj | Ceiling buckets and live-input assumptions agree |
| 3.17 | Geo/Assign.lean reg, state_succ, state_prefix, assign_inj, tail_inj, card_tail | Tail records both registers; no claim of assignment alone being injective |
| 5.23 | Geo/Prism.lean write_comm, mass_repeatOn, mass_other, mass_of | Abelian group and finite repeat-index hypotheses agree |
| 5.24 | Geo/Folio.lean card_board, card_step, push_pending, push_block, slide_id, slide_t | Slide requires different hues |
| 5.25 | Geo/Frames.lean detect_self, mass_redLight, mass_other, lights_apart, lights_mass, space_card | Characteristic two belongs here, not to the cube's ambient object |
| 5.26 | Geo/Medium.lean Medium and hasMedium, lines 16–66; Geo/Lanes.lean Cylinder, split, expose, card_dbl, card_lane | Six read/write laws agree; general-medium version follows from the same laws |

No author-designated unverified locator was found. Both cited works have manifest entries. The manuscript comparisons were read at §12.4.2, pp. 341–343; its table of contents at OAI26TSF lines 702–735 does not organize this finite construction into the roadmap's layers. The manuscript's tagged F₂³ diagram and the formal library's four-hue, 4096-glyph cube are explicitly distinguished rather than identified.

### Libraries and ownership

Native declarations opened at the pin include `Finset.dens` in `Mathlib/Data/Finset/Density.lean`, line 66 (a nonnegative rational card ratio; no nonempty assumption in the definition), `Nat.ModEq.eq_of_abs_lt` in `Mathlib/Data/Nat/ModEq.lean`, line 378 (absolute difference in Z), `Finset.sum_range_id_mul_two` in `Mathlib/Algebra/BigOperators/Intervals.lean`, line 175, and `Submodule.prodEquivOfIsCompl` and `IsIdempotentElem.isCompl` in `Mathlib/LinearAlgebra/Projection.lean`, lines 75 and 652. The product equivalence is oriented from the product to the module; using its inverse gives the decomposition used here. The new object in 5.23 is the write/mass interface, not a second proof of complementary range and kernel.

The supplier sampling statement was read in `TauCetiRoadmap/ApproximateNashEquilibria/README.md`, §3.1, lines 323–326: its strict log-cardinality bound and support conclusion cover the two-sided application using f and 1−f. Davenport's estimate was read in `TauCetiRoadmap/SieveMethodsAndPrimePatterns/README.md`, §0.11a, lines 906–910: n=H=1 gives precisely the error 1. ActivationOfProjectedProductsPartII §4.14(e), pull request 8982, supplies the knots with their gap and cover. The general relative-rank laws are in ContinuousRankLatticesAndFiltrationsPartIII §2.1, pull request 7443. These four contracts have the claimed mathematical content.

The length-category objects were located in the board designs, not assumed missing because the open-PR resolver does not index them. HyperfiniteLengthCategories §§2.4–2.5, 3.6–3.7 and 4.9–4.11 provide internal types, transfer and legality. HyperfiniteLengthCategoriesPartII §§1.1–1.2, 2.6–2.7 and 4.12 provide scales, residues and sums. HyperfiniteLengthCategoriesPartIII §§0.21, 1.2, 2.4, 2.7–2.8, 3.9, 3.12–3.14, 4.15, 4.17(c), 5.19 and 5.20 provide the ordered-group extension and the category calculus. In particular §4.17(c), line 652, really does include the dimension formula for products of subobjects: its separate object headline in (d) does not invalidate that citation.

Overlap check: read SamplingFromExpandingNetsPartII (9109), ActivationOfProjectedProductsPartIV (9036), RestrictionSpacesOfStationsPartIII (9112), ActivationOfProjectedProductsPartV (8490), ArithmeticTensorProductFormulaPartVII (8104); shared internal types, residues and length-category calculus belong to HyperfiniteLengthCategories and Parts II–III; shared uniform knots belong to ActivationOfProjectedProductsPartII. Their banks, station plates, activation inequalities, sampling rigs and press protocols are different objects from the cubes, coder and media here. No second owner of the sampled construction was identified in those scope statements. The other two closest-roadmap lists were empty.

### Mechanical checks

Dependency command output:

    candidate: ObstructionToMixing is not in the merge order yet; checked as if placed after ActivationOfProjectedProductsPartII (the intake inserts it when its design is accepted)
    depcheck: 140 roadmaps, 696 edges, 0 problem(s)

Section command output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

There are no reported UPWARD or CYCLE lines. The missing length-category edges are the limitation described in R01; the zero-finding output does not certify them. The internal order 1.6 → 1.7 → 0.28 has no return edge. The planned additions are not unresolved supplier gaps.

### Downstream use

Downstream use: cube obstruction, 7 clauses: scale and residue field → HyperfiniteLengthCategoriesPartII §§1.2,2.6; signature/category → HyperfiniteLengthCategoriesPartIII §§1.2,2.4; internal stage/scenes → 1.1,2.8,2.9 and transfer; cube hypotheses → 2.9; faces/inks → 2.10–2.11; stencil → 0.29 and 2.12(b),(d); contradiction → 2.12(c), positivity and infinite pop from 2.10(a).

Downstream use: injective one-bit assignment, 6 clauses: stage/rise → 1.1,3.13; widths and palette → 3.14–3.15; live registers → 3.16(a),(b); one-step recovery → 3.16(d); assignment and final tail → 3.17; bound on final states → 3.16(a),3.17(c).

Downstream use: lane count and fibres for every medium, 6 clauses: blocks and steps → 5.24; existence → 5.23,5.25,5.26(a); arbitrary medium axioms → 5.26 definition; cylinders and doubling → 5.26(b),(c); cardinality → 5.26(d),(e); fibres and diamonds → 5.27(c),(d).

No `Suggested.lean` is a deliverable of this design. Consequently there are no sorried declarations to probe and no signature/binder comparison to claim. The package must test the statable headlines named in the Formal statements convention, and document the missing internal carriers for the cube theorem. Elaboration: not available (this lane does not elaborate; say so in the report). No Lean command was run.

Filed text: 27 sections compared; departures: none.

### Filed text comparison

The reference in each row is to the filed text of board issue 41706. Numbered statements, constants and statuses remain targets; additional general forms do not replace them.

| Filed section | Design section | Result |
| --- | --- | --- |
| §1 | 1.1, with 0.28 | reworded; environment prerequisite moved to planned local section, intended home named |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded; R02 concerns added manuscript comparison wording |
| §6 | 1.6 | reworded |
| §7 | 1.7 | cited native density laws; product and grid targets retained |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded |
| §10 | 2.10 | reworded; routes retain the stronger exponent estimates |
| §11 | 2.11 | reworded |
| §12 | 2.12 and 0.29 | moved general packing to its own section; obstruction and filed weak bound retained |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded |
| §16 | 3.16 | reworded |
| §17 | 3.17 | reworded |
| §18 | 3.18 | reworded; knot grid sizes explicit |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded; ApproximateNashEquilibria §3.1 retained |
| §21 | 4.21 | reworded |
| §22 | 4.22(a)–(c) | reworded; chosen separator retained |
| §23 | 5.23 | reworded; native decomposition cited |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded |
| §26 | 5.26(a)–(d) | reworded; chosen medium retained |
| §27 | 5.27(a)–(c) | reworded |

### Beyond the filed text

The design adds the separately stated logarithmic calculus 0.28, organizes the filed general packing addition as 0.29, isolates the stencil inequality as 2.12(d), and adds the arbitrary-separator and arbitrary-medium forms 4.22(d), 5.26(e), 5.27(d), as well as Checks and explicit supplier interfaces. These general forms use the same listed inequalities or medium axioms. The end goals and conditional nature of the later veto are retained in the Summary and Downstream consumers.

Source independence: 20 passages compared with 2 sources, including all 15 sampled sections and 0.29, 1.3, 2.12, 3.18, 4.22; no copied prose identified. Counting section/source locator occurrences, OAI26lib has 29 of 38 and OAI26TSF 9 of 38. The formal collection is organized into dependency-linked files, not a chapter table of contents; the design groups these by prices, obstruction, coding, selection and media. The manuscript contents were compared: no one-to-one chapter sequence. Layer 1 supplies both the obstruction and the coder; 3.16 supplies 3.17, which supplies selection; 5.23 supplies the tape projections and then media. These mathematical dependencies explain the relevant orders.

Research link: The README and OpenAI (2026), OAI26TSF §12.4, connect this finite construction and binary-idempotent obstruction to the later veto used by the collection's arithmetic assemblies for elliptic L-functions, rank identities and finiteness of Tate–Shafarevich groups. This review does not infer unconditional arithmetic theorems from those assemblies.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the openai/math formal collection carrying these cubes, prices, register maps and media. It settles the unrefereed-publication and fit tests here. The objects and conclusions are mathematical; the bottom interfaces use finite sets, real analysis, abelian groups and lattice valuations already accessible in Mathlib or named suppliers.

## Not verifiable

- No Lean elaboration or verification of the external development's transitive proof dependencies was performed. Closed proof terms in source text are not a replacement for that build.
- The open-PR resolver does not include the three length-category board designs. Their mathematical text was inspected locally; the section check's success does not establish their scheduling edges (R01).
- SimultaneousArithmeticRealization's cited §§1.1(a),1.3 were not available as a README in the supplied board checkout or open-roadmap index. Its filed material and this design's explicit ownership note identify the intended home; no missing-section finding is inferred from the absent design. A future integration must preserve a single owner of these general environments and comparisons.
- The review did not certify all arithmetic assemblies named only as downstream motivation, nor independently verify their full theorem statements or publication status. The scope decision applies to the source collection, not to an assertion that those arithmetic conclusions have been independently established here.

## Source issues

- none

## For the human reviewers

- The source manifest describes openai/math as Apache-2.0. This review compared prose and mathematical statements; it did not independently audit the repository licence or any future Lean adaptation. No external Lean declaration was copied into a deliverable.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6eb895b2c7f44a00259ffc2407f02b3a69d2daf7", "job": "REV-DESIGN-ObstructionToMixing", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
