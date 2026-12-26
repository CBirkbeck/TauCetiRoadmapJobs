<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46134#issuecomment-8086546848 -->
Review (codex) of 9ee11cf

Verdict: needs_changes

**Source independence:** 20 passage comparisons across 2 sources (the 15 sampled units and 0.28, 1.2, 1.3, 1.4 and 4.22); no copied prose passage identified. Largest share OAI26lib, appearing in all 29 numbered-unit locator paragraphs, versus OAI26TSF in 9. The manuscript contents were opened (printed p.15); its chapters do not map one-to-one to these layers. OAI26lib is a file collection rather than a chaptered exposition: the geometric dependency sequence prices → boxes → retention/decoding is required by the stated inputs, and the separate cube and tape branches serve the headline interfaces.

**Research link:** The README and OpenAI (2026), OAI26TSF §12.4 and OAI26lib FW/Stencil.lean, connect the finite geometry and length obstruction to the source collection's conditional arithmetic assemblies for elliptic L-functions, rank and Tate–Shafarevich finiteness. No claim of an unconditional arithmetic theorem is certified by this review.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed openai/math source: the cube, prices, coder and tape construction are carried there. The objects and conclusions are mathematics; the README gives their arithmetic use. The generic packing extension is derived from modular valuation laws. The lowest finite layer uses pinned Mathlib carriers. Supplier availability remains R01.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The cube obstruction depends on three supplier roadmaps that are absent from the available repository and open heads.

   An implementer cannot obtain the internal types, residue fields or length categories required to state the cube obstruction. In `packages/ObstructionToMixing/README.md`, the definition of cubes, lines 344–374, consumes HyperfiniteLengthCategories §§2.4–2.5, 3.6–3.7 and 4.9–4.11, HyperfiniteLengthCategoriesPartII §§1.1–1.2 and 2.6, and HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9 and 3.12–3.13. Their contracts at lines 944–974 also supply residue sums, hyperfinite products, peeling and iterated composites. None of those three folders exists in the content repository's active or completed roadmaps, none is an open roadmap head, and none is recorded in the board's package index. Looking up each full name independently returns “no roadmap … on main or in an open roadmap pull request”. Their names in the merge order do not provide their statements. The same missing foundation affects the ordered-group reference in 0.29, line 96, and all of 2.10–2.12.

   Restore the named earlier suppliers with the cited statements, or resolve these citations to the actual earlier owners carrying those statements. If the prerequisites have no existing owner, supply them as actual sections under an available owner, with the requisite ownership and order changes; a promised contract alone does not repair this. Keep the filed cube theorem and its status. Recheck the concrete interfaces `★Stage`, `R_G`, `Sub V`, residue sums, peeling and `advance` against the delivered sections before marking this repaired. The external `OAI26lib` files do contain the corresponding source constructions, but an external source is not a Tau Ceti supplier. This finding concerns supply, not a claim that the source's cube theorem is false.

**Summary.** Changes are needed because the length-category foundation cited throughout the cube construction has no available supplier roadmap at the reviewed heads. The seven Lean targets elaborate, and the sampled formal-source statements agree with the mathematical targets, but this does not supply the missing prerequisite library. There is one blocking finding, no small corrections and no format notes.

## Verified sound

The review read the 29 numbered units, their routes, Checks, dependency lines, the seven theorem signatures and their supporting definitions. There was no preceding package review or maintainer note to repair. Neither package file uses sorry'd data, axioms or `set_option`; the seven admissions are theorem proofs. No source file was changed or added to the package. Both additions are local sections, 0.28 and 0.29, with matching records in `additions.json`; no supplier file is edited.

The scope is general: 0.29 permits arbitrary isotone valuations in linearly ordered abelian groups without normalizing the bottom; the cube theorem ranges over scales and length categories; and 5.26(e) ranges over every medium satisfying its actual read/write laws. The recurrences in Layer 3 specify finite mathematical maps and their injectivity and size bounds. They are not an executable implementation or a computational shortcut to the arithmetic end goals.

The main-branch roadmaps read for context were ApproximateNashEquilibria and SieveMethodsAndPrimePatterns. Their sections cited below really supply the sampling theorem and the closed-interval lattice count. The five nearby open roadmaps were compared by their scopes, not just shared vocabulary. The library search found no existing cube, stage-price, two-register or medium theorem at the pins. The matches for finite cardinality, densities and idempotent decompositions are inputs, not matches for any of the seven headline targets.

### Elaboration and headline coverage

The prescribed `lake env lean` invocation on `packages/ObstructionToMixing/Suggested.lean`, from the pinned content checkout, exited successfully with exactly seven warnings, all for `sorry`. A separate copy appended `#check @name` for all 82 explicit declarations; their types retain the stage parameters, move hypotheses, finite-index structures and medium laws. No dropped binder or README/Lean discrepancy was found.

All seven sorried theorems were probed independently with `simp`, `rfl` and `infer_instance`; all seven remained unsolved. Inspection of the opened library results supplied no single-lemma proof of a whole target. None is a boundary-case assertion or a restatement of a Check. In particular, `TapeMedium.card_lanes` is not the `card_eq` field: that field gives only the number of all tapes, while the theorem counts every board's constrained subset.

| README headline | Acceptance test |
| --- | --- |
| Cube obstruction and stencil inequality, 2.12(c)–(d) | Both named as not statable in the module docstring, with the missing internal and length-category carriers identified; R01 prevents resolving their roadmap supply. No stand-in theorem is used. |
| Exact reciprocity, 1.3(d) | `CountShape.IsMove.dial_reciprocity` |
| Price ratio and sign bounds, 1.5(a) | `CountShape.IsMove.price_ratio_eq` |
| Full-fog estimate, 1.6(c) | `CountShape.fog_drop` |
| One-bit injectivity and tail bound, 3.17(c) | `OneBitRise.assign_tail_injective`, `OneBitRise.ncard_tails_le` |
| Lane count for every medium, 5.26(d)–(e) | `TapeMedium.card_lanes` |
| General packing tool, 0.29 | `packing_by_relative_rank`, with both the binomial and weaker bounds |

The README's own backticked declarations resolve in this Lean file; library names are separately treated as imports. The namespace is distinct from the source collection's namespace. The file has 499 lines and individual Mathlib imports; all imports exist at the pins.

### Computed adversarial checks

Small examples below test identities and conventions; a reduced parameter example is explicitly not asserted to be a valid stage. Symbolic evaluations avoid rounding the very small signal to zero. A numerical or algebraic row is not a replacement for a missing supplier.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 0.28 comparison and environment | a=0; (x,y)=(2,1); d=1000,s=10^-6,zmin=M=10^6000,ε=10^-60000 | Up(0,2,1) asks 2≤1; Up(log 2,2,1) asks 2≤2; d²s=1, εM^10=1, s^-1000=zmin | Negative and positive controls distinguish the convention | none |
| 0.29 packing | coordinate lines in K²; three distinct lines with every Y=0; empty family | n=2,r=1,e=0: 2≤2, weaker 2≤2; n=3,r=e=1: 0≤2 and -6≤2; n=0: 0≤v(D)-v(⊥) | Bottom normalization unnecessary; omitting leakage would give false 3≤2 | supply R01 |
| 0.29 non-Archimedean values | three-point chain valued in lexicographic ℤ²; X=b,Y=a | rel=(1,0)-(0,1)=(1,-1); RHS=(1,0); (1,-1)≤(1,0) | Ordered-group generality survives | none |
| 1.1 stage budgets | n=2^40,L=n^5000000,half=1 | log L=138629436.11198905 < n=1099511627776; log(d²s)=400 log n-n^40<0; log(εM^10)=10L^20-L^30<0 | Least-stage example is consistent; positive denominators | none |
| 1.2 shapes and erasure | base; zero counts; erase red at base | bits(base)=w-w=0; zero counts have no full non-fog hue; erase red retains base | Conditional erasure excludes the wrong zero shape | none |
| 1.3 reciprocity | P(e)=21/10,B(e)=19/10,Q=3/2,q=5/4 | P(t)B(s)-qP(s)B(t)=1/400=x(k)defect(e); deleting q gives 1121/1200 | Correct sign and factor | none |
| 1.4 leading interaction | red=blue=0, mark full; terminal counts | pair=2path(w)path(marker)-2path(w)path(marker)=0; terminal pair=96(log 2)²N^-180≈46.1235N^-180≤1000N^-180 | Both ends of count range agree | none |
| 1.5 prices | k=0; scalar Bernoulli check a=.001,n=100,tax=0 | ratio=1=(1-0)^d(1-0)^8, loss=0; .09≤1-.999^100≈.09520785≤.1 | Exact ratio and bound conventions agree | none |
| 1.6 signal and count | terminal; mark=0; red=blue=0 and mark full | count=48,1,0 respectively; d·path(spec)·pair/4=(log 2)³N^-40/2 at mark=0, equal to signal·1; truncated subtraction would give count=1 instead of 0 in the last case | Real subtraction is essential and present in Lean | none |
| 1.6 full-fog error | error composition in the proof, N≥2^40 | N^-44+N^-57 divided by N^-43 is N^-1+N^-14<1; price(s)/price(erase fog s)∈(0,1] | Claimed error allowance covers both terms | none |
| 1.7 frequencies and knots | empty carrier; empty index; n=w=2,x=0,ρ=1; n=3,l=-5/2,u=1/2 | empty complement: 0 versus 1; empty product: 1=1; knots ±1/2 give frequency 1 and bounds 0≤1≤1; final interval counts 1 versus unsupported lower bound 2 | Nonemptiness and lower endpoint hypotheses do work | none |
| 2.8 glyphs | one fixed glyph | cross counts 3375+675+45+1=4096; orthogonal count 3375+45=3420; cross(self)=3 | No self-orthogonality | none |
| 2.9 cube | zero object and terminal fresh/full-fog scenes | clear gives |unit|≤signal/pop, mist gives |unit-48signal|≤signal/pop; hence 48≤2/pop and pop≤1/24 | Cannot be a cube with positive signal and infinite pop | supply R01 |
| 2.10 completions | algebraic costs; single index in packing | pop^141·signal/pop^200=signal/pop^59≤signal/pop; pop^100·signal/pop^120=signal/pop^20≤signal/pop; one index gives 1·dim clip(H)≤dim D | Exponents leave room; one-index direction correct | supply R01 |
| 2.11 faces and inks | relevant one/pair boards | counts 1,1,1,0; (signal-8δ)-12δ=signal-20δ; (signal+3δ)-(signal-8δ)=11δ | Diagonal/off-diagonal leakage constants agree | supply R01 |
| 2.12 code and stencil | cross=3,2,1,0; nonzero F₂-space; constants | decode∘encode coefficients 2,1,0,-1; over F₂ diagonal 2X=0≠X; 4096-49·48=1744 and 4096(20+4096·11)+49·3=184631443 | 2-torsion hypothesis essential; final constant correct | supply R01 |
| 3.13 rise ratio | symbolic one-bit move | q(1)^d=2; ratio=2h^d/(1+t)^(d+8)=2α/(1+t)^8; I≥s^-100000>0 | Reciprocal and power directions agree | none |
| 3.14 boxes | reduced algebraic model K=10,band=9/10,u=t=1/10,h=9/10 | row=81/1000,side=81/1100,span=81/11000; side+span=81/1000; target=110/9,T=12,field=243/2750; band·u-field=9/5500<span | Floor and split identities correct (not a valid stage) | none |
| 3.15 palette | tail estimate as a fraction | pack(I-good)≤I becomes (I-good)/I≤N^-130; A^-38=N^-19000 and N^-138 sum to less than N^-130 | Rounding loss fits packing allowance | none |
| 3.16 coder | A=3,4,5; K=5,…,9; admissible T; bypass=1,3,5; three coordinates | 279 schedules; 68,980 local inputs, zero collisions in (send,step); widths remain in [A,4A]. Wrong floor buckets at K=7,T=9,width=4 give ticket 0 and 3 the same (stamp,digit)=(0,0); ceiling gives digits 0 and 3 | Exhaustive Check reproduced | none |
| 3.17 assignment | same schedules, d=0,1,2,3 | 408,510 (pass,index) inputs, zero collisions in (assign,tail); distinct tails≤width(d)depth(d); d=0 gives tail=(0,pass) | Headline map tests nonvacuous; boundary checked separately | none |
| 3.18 tiles | rate=1; adjacent z cells; generic box bound | ymid(send)-knot_K(field,k)=0 when send=k; adjacent centre gap≥row=side+span>side; outer bound h/2+u/2=1/2 | Half-open coding and closed boxes remain compatible | none |
| 4.19 retention | volume identities and upper-bound product | (zone/h)^d=band^d=retained; K^d side^d=retained·α; (K·swing/band)^d(side/swing)^d=(h/(1+t))^d=α | The two counting factors have the required normalization | none |
| 4.20 sampling | k=A^400,ε=A^-47 | 2kε²=2A^306 > log 2+A^47; uncovered bound 2A^-185/A^-44=2A^-141≤A^-130 | Strict sampling condition and complement application correct | none |
| 4.21 clearance | probes 0,1; coordinate ranges ±1/2 | boosted ranges [-1/2,1/2] and [7/2,9/2], gap=3; face count=8A^901N^200; union estimate A^950A^-2000=A^-1050≤A^-130 | Probe separation and counting powers correct | none |
| 4.22 scores | consecutive weights and separated threshold | volume(i+1)/volume(i)=s^500; threshold gap at a shrunken cell boundary=margin·span/2=gap | Selection uses strict interior margin, not weak boundary separation | none |
| 5.23 splittings | P(a,b)=(a,0) on F₂²; identity on ℤ | masses 2·2=4; write((1,0),(0,1))=(1,1), readback=(1,0); infinite case 0·1=0 | Natural-cardinality junk value is respected | none |
| 5.24 boards | n=2^40, counting bound | log₂ upper bound≤22452 versus log₂ A²=40000; step bound 4A²≤A³ | Counting estimate correct | none |
| 5.25 tapes | g=(0,0,0),h=(0,0,1) or (0,1,1),b=1 | detect(spread)=0 or 1 in F₂; red/complement masses 2 and 2^47, product 2^48; total exponent 4cat+48w+marker-w+spec=4cat+47w+marker+spec | Characteristic 2 and subtraction match the intended object | none |
| 5.26 lanes | blank; one step below blank | blank count=2^(4cat+47w+marker+spec); one-step count is half; a cylinder with m=I versus 2I has counts #pool·I and #pool·2I | Medium axioms give the claimed exact doubling | none |
| 5.27 fibres | step with pending hue i | bits≥s_i; lanes/I=2^(bits+3cat-s_i); multiplying by I returns lanes, by 2I returns 2lanes | No hidden rounding in bypass | none |

### Source sample

All 15 requested sampled units were compared with the cached text at commit 25d68c0. The cache contains the other formal files as separate texts; the manifest's keyed Stencil file is not the entire library. No additional source key was introduced. Formal-library locators are file/declaration locators, not printed theorem numbers. No locator was marked unverified in the package.

| Unit | Source evidence read | Comparison |
| --- | --- | --- |
| 0.29 | OAI26lib FW/Stencil.lean, finite_peel, extraction lines 17–44 | Source has the weaker length-category bound. README explicitly derives the binomial ordered-group generalization rather than attributing it to that theorem. |
| 1.1 | Geo/Stage.lean Stage, lines 17–26; Geo/Hierarchy.lean s_rule, zmin_rule, M_rule, eps_rule, valid, grid_budget, cat_reserve, lane_budget | Same stage bounds, exponents and positive half. |
| 1.5 | Geo/Price.lean ratio_toll, toll_01, tax_01, loss, one_loss, clear_loss, fog_loss, fog_lead, lines 69–154 | Same hypotheses on moves and same loss bounds. |
| 1.6 | Geo/Tuning.lean near_clear, near_unit, signal_eq, lead_fog, lines 61–142 | Same full-fog hypothesis and N^-43 conclusion. |
| 1.7 | Geo/Freq.lean freq_pi, lines 136–140; Housing/Rate.lean coarse, floor, ceil; Geo/Occupancy.lean fin_occ, knot_occ, knotOccUp, knotOccClose | Dependent finite products in README extend the constant-fibre source by the displayed cardinal-product argument. Empty carriers handled explicitly. |
| 2.9 | FW/Cube.lean Skeleton, Pack, Cube, lines 29–75 | The twelve cube conditions, legality and pack recovery/naturality agree. |
| 2.10 | FW/Ride.lean size_width, ride_short, drop_bill, drop_bound; FW/Joint.lean packed, small_pack, joint_paid, joint | Source uses the weaker pop^129 lower bound where README uses exact residue powers. Exact powers are supported by RankCircuits/NSA/Residue.lean res_mul and res_pow, lines 173–183, on moderate inputs. Supplier delivery remains R01. |
| 2.11 | FW/Face.lean fog_bill, arm_bill, common_lower, common_paid, common_upper; FW/Ink.lean sheet_bound, mark_incident, diagonal, off | Freshness, distinct non-fog hues, compatibility and constants retained. |
| 3.14 | Geo/Laser.lean row_split, side_volume, T_rule, field_width, rate_le, rate_rule | Positive T and bounded rate retained. |
| 3.16 | Geo/Funnels.lean width_range, buckets_amp, no_emit, no_take, capacity_bound, load_bound; Geo/Engine.lean pair_inj, send_range, step_inj | Liveness and index bounds are needed and are present. |
| 3.18 | Geo/Tiles.lean xmid_gap, cx_unique, keepZ_iff, ymid_track, cx_track | Strict tile separation and m<width(i) in the tracking estimate agree. |
| 4.19 | Geo/Retention.lean z_retention, tile_retention, x_retention, x_retention_ge, shift_retention_le | Fine-grid hypothesis applies to (a); pointwise random-shift bound (b) has no grid hypothesis. |
| 4.21 | Geo/Clarity.lean unclear, loss, boosted_probe, robust; Geo/Decoder.lean scan_start, scan_final, scan_next | Clear/Good, coordinate bounds and common-prefix state conditions retained. |
| 5.25 | Geo/Frames.lean cross, detect_self, orth, lights_apart, lights_mass, space_card | The binary projections and total cardinality agree. |
| 5.26 | Geo/Medium.lean Medium, hasMedium; Geo/Lanes.lean Cylinder, split, expose, card_dbl, card_lane | README states the chosen-medium result and explicitly adds the every-medium version; the proof uses exactly the stated axioms. |

The sampled manuscript comparisons were also opened: OAI26TSF Theorem 11.23 starts on printed p.315 and continues on p.316; the coordinate-reversal discussion continues on p.317. Definition 12.10 is on p.339; Lemma 12.12 and Definition 12.13 on p.340; Definition 12.14 and the widths paragraph on p.342; the spectator calculation spans pp.342–343. The source has a different binary diagram and different exponents. The README makes that distinction and does not use the manuscript as a proof of its formal-library claims.

### Pinned library evidence

Opened declarations include `Finset.dens` and its casting formula in `Mathlib/Data/Finset/Density.lean`, lines 66 and 137, the nonempty scope of `dens_univ`, lines 143–146, and `dens_le_one`, line 155. The ambient carrier has a `Fintype`; nonemptiness is not part of `dens`. The union, biUnion, complement and equivalence laws in the same file provide precisely the imported frequency facts. `Fintype.card_piFinset` is in `Mathlib/Data/Fintype/BigOperators.lean`, line 126. The product-of-frequencies target is not identical to these cardinal lemmas.

Other opened inputs: `Real.abs_exp_sub_one_sub_id_le`, `Mathlib/Analysis/Complex/Exponential.lean`, line 564 (requires |x|≤1); `one_add_mul_le_pow`, `Mathlib/Algebra/Order/Ring/Pow.lean`, line 99 (requires -2≤a); `Nat.ModEq.eq_of_abs_lt`, `Mathlib/Data/Nat/ModEq.lean`, line 378; `Finset.sum_range_id_mul_two`, `Mathlib/Algebra/BigOperators/Intervals.lean`, line 175; `LinearMap.IsIdempotentElem.isCompl` and `Submodule.prodEquivOfIsCompl`, `Mathlib/LinearAlgebra/Projection.lean`, lines 652 and 75; and `Nat.card_congr`, `Nat.card_prod`, `Nat.card_pi`, `Mathlib/SetTheory/Cardinal/Finite.lean`, lines 96, 230 and 246. The product equivalence is oriented from the product to the module; using its inverse gives the decomposition used in 5.23. The natural cardinality formulas do not require finite groups.

### Supplier resolution

The following records each cross-roadmap citation on a numbered unit's Needs line. “Absent” refers to a missing roadmap, not a conjecture about what its inaccessible section might say. Source papers do not resolve these rows.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | absent | not resolvable | R01 |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | real-valued laws only | §2.1, README lines 104–130 at pull request 7443; ordered-group bridge is in R01 |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes | yes | README lines 905–909 on main; n=H=1 gives error≤1 |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes | yes | §4.14(e), README line 502 at pull request 8982; positive widths in every use |
| 2.9 | HyperfiniteLengthCategories 2.4 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategories 2.5 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategories 3.6 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategories 3.7 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategories 4.9 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategories 4.10 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategories 4.11 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.1 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartII 2.6 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartIII 1.2 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | absent | not resolvable | R01 |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategories 2.5 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategories 4.9 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategories 4.10 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategories 4.11 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | absent | not resolvable | R01 |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | absent | not resolvable | R01 |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | absent | not resolvable | R01 |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | absent | not resolvable | R01 |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | absent | not resolvable | R01 |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | absent | not resolvable | R01 |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | absent | not resolvable | R01 |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | absent | not resolvable | R01 |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes | yes | §4.14(e), README line 502 at pull request 8982; positive widths in every use |
| 4.20 | ApproximateNashEquilibria §3.1 | yes | yes | README lines 317–325 on main; functions f and 1-f |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes | yes | §4.14(e), README line 502 at pull request 8982; positive widths in every use |

The same unavailable suppliers occur in the Conventions, dependency summaries and contracts.

The dependency command reported:

```text
depcheck: 150 roadmaps, 775 edges, 0 problem(s)
```

The section command reported:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Those are the actual outputs, not evidence that missing roadmaps exist. The resolvable suppliers precede this package or are on main. Internally, the forward reference from 1.6 to 1.7(b) is acyclic: 1.7 rests on 0.28, the interval count and knots, not 1.6. No ownership collision was found in the available nearby heads. No second copy on main, dropped supplier id, competing change to this folder or conflicting addition id was confirmed.

Overlap check: read SamplingFromExpandingNetsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters, ActivationOfProjectedProductsPartIV and SamplingFromExpandingNets; internal types, residues and length categories are assigned by all relevant texts to the three HyperfiniteLengthCategories suppliers (R01); uniform knots belong to ActivationOfProjectedProductsPartII; sampling of expanding nets belongs to SamplingFromExpandingNets and its Part II; the present prices, cube and tape medium belong to ObstructionToMixing. The other registers, stencils and lexicographic scores have different carriers and hypotheses.

### Downstream use

The end goals were taken from the Summary and the filed motivation; the immediate deliverables were taken from the Summary and Downstream consumers. The complete downstream veto is not a theorem of Part I and is not represented as one in Lean.

Downstream use: cube obstruction, 6 clauses: scale/signature/category → HyperfiniteLengthCategoriesPartII §§1.2,2.6 and HyperfiniteLengthCategoriesPartIII §§1.2,2.4 (R01); internal stage/scenes → HyperfiniteLengthCategories §§2.4–2.5 and 2.9 (R01); cube data and all axioms → 2.9; completions and leakage → 2.10–2.11 (supplier delivery R01); stencil estimate → 0.29 and 2.12(d); contradiction with positive signal and infinite pop → 2.12(c). The missing carrier prevents a pinned scratch statement, as the module docstring correctly records.

Downstream use: finite one-bit design, 6 clauses: stage/shape/move → 1.1–1.3; exact ratio and fog signal → 1.5–1.6 and their three Lean targets; boxes and valid index ranges → 3.13–3.14; injectivity and tail budget → 3.16–3.17 and the two OneBitRise theorems; retained and decodable points → 4.19–4.21 with ApproximateNashEquilibria §3.1; selected decomposition → 4.22. The actual native-carrier theorem statements elaborated in the probe, with move and index bounds retained.

Downstream use: lanes and step fibres, 5 clauses: finite tape space and projections → 5.25; medium with all read/write laws → 5.26(a), TapeMedium; arbitrary compatible pending blocks → 2.8 and 5.24; exact lane count → 5.26(d)–(e), TapeMedium.card_lanes; matching step coordinates and diamonds → 5.27. The formal statement quantifies over a medium rather than assuming its lane-count conclusion.

Filed text: 27 sections compared; departures: none found in the mathematical statements and statuses. The unresolved supplier numbering cannot be certified against its purported owners (R01).

### Fidelity and additions

In board issue 41706, §§1–7 are carried in 1.1–1.7, §§8–12 in 2.8–2.12, §§13–18 in 3.13–3.18, §§19–22 in 4.19–4.22, and §§23–27 in 5.23–5.27. The general packing addition filed within §12 is separately stated as 0.29, while the filed weaker subobject bound remains 2.12(a). The theorem statuses are not weakened to conjectures or manuscript assertions. The prose explicitly distinguishes the manuscript's theorem from the formal cube theorem. The changed numerical estimates inside routes to §10 retain its statements; the stronger exact residue-power calculation has support in the source residue calculus.

## Beyond the filed text

The additional standalone environment calculus 0.28, the explicit stencil inequality 2.12(d), arbitrary-separator statement 4.22(d), arbitrary-medium versions 5.26(e) and 5.27(d), supporting Checks, and native Lean acceptance signatures were reviewed as additions. Section 0.29 separates and sharpens the filed packing route while retaining the filed consequence. The own-words overview retains the arithmetic end goals and conditional downstream interfaces.

Source independence: 20 passage comparisons across 2 sources (the 15 sampled units and 0.28, 1.2, 1.3, 1.4 and 4.22); no copied prose passage identified. Largest share OAI26lib, appearing in all 29 numbered-unit locator paragraphs, versus OAI26TSF in 9. The manuscript contents were opened (printed p.15); its chapters do not map one-to-one to these layers. OAI26lib is a file collection rather than a chaptered exposition: the geometric dependency sequence prices → boxes → retention/decoding is required by the stated inputs, and the separate cube and tape branches serve the headline interfaces.

Research link: The README and OpenAI (2026), OAI26TSF §12.4 and OAI26lib FW/Stencil.lean, connect the finite geometry and length obstruction to the source collection's conditional arithmetic assemblies for elliptic L-functions, rank and Tate–Shafarevich finiteness. No claim of an unconditional arithmetic theorem is certified by this review.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed openai/math source: the cube, prices, coder and tape construction are carried there. The objects and conclusions are mathematics; the README gives their arithmetic use. The generic packing extension is derived from modular valuation laws. The lowest finite layer uses pinned Mathlib carriers. Supplier availability remains R01.

## Not verifiable

- The unavailable HyperfiniteLengthCategories roadmaps and their section renumberings; the external source was read but does not establish these repository contracts.
- Full external Lean proof checking: OAI26lib was read as source text, not built. Closed source proofs and the absence of local admissions do not by themselves certify their transitive axiom dependencies.
- The arithmetic assemblies and every hypothesis of their final end goals are outside this package review. The nearby roadmap descriptions corroborate the intended dependency direction; they are not independent proofs of those arithmetic results.
- No claim is made that finite numerical checks prove the asymptotic estimates. The sampled signatures, routes and explicit parameter estimates are the evidence recorded above.

Automatic checks set aside as false positives: the notices that this roadmap's own names are absent from the pinned libraries. They are definitions and target theorems in Suggested.lean, and all 82 explicit declarations were checked in that namespace. The dependency and section commands' clean outputs were retained, with their missing-supplier limitation recorded rather than treated as certification.

## Source issues

- none

## For the human reviewers

- The native stage, shape, register and medium signatures are mathematical adaptations of OAI26lib Geo/Stage.lean, Shape.lean, Engine.lean and Medium.lean. The manifest records Apache-2.0; please assess any attribution requirements for this formalisation reuse.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9ee11cf4f14f92f61bb26663c83ff127b06f0fc6", "job": "REV-PKG-ObstructionToMixing", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
