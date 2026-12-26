<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46408#issuecomment-8092077184 -->
Review (codex) of 71c8233

Verdict: needs_changes

**Source independence:** 27 passages compared with 2 sources: the 17 section statements, 5 manuscript comparison/scope passages, and 5 further passages on energy conventions, action direction and the perturbation, potential and printing routes. No copied prose or reused table/figure was identified. Largest share OAI26lib, 17 of 22 substantive section/scope citation blocks, excluding repeated bibliographic and inventory mentions. Its formal module organisation and the OAI26TSF contents (printed p. 15) were compared: the two layers end in charge and raw cube, with the order forced by §§1.8,2.11,2.16–2.17 and their dependencies, rather than reproducing the manuscript's chapter sequence.

**Research link:** OpenAI (2026), OAI26TSF Theorem 13.5 and §13.2, places extraction of Gaussian flags in its route to finiteness of Tate–Shafarevich groups. The README identifies this part's charge and raw cube as inputs to that extraction; OAI26lib Current/Charge.lean and Kayak/Raw.lean carry the corresponding formal results.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers the unrefereed OpenAI formal development here: power_law, charge and raw, with their central carriers. It meets the publication, personal-mathematics and importance/fit tests for that development. The subject is mathematics: metric inequalities, finite sampling and flag geometry; its lowest inputs connect to the pinned finite-type APIs through the named hyperfinite suppliers.

1. **F01** (P1) Removing the dimension hypothesis from all of §1.3(a) makes its unit bound false.

   The generalisation in §1.3(f), line 102 of `packages/ExtractionOfGaussianFlagsPartIII/design/README.md`, says that the claims of (a) hold without dim V = 1 after changing the coefficients of ε. This also removes the hypothesis from the second claim of (a), e(x,y) ≤ 1, which has no ε to change. On an object of dimension 4, x = const_0 and y = const_1 are within [0,1], but e(x,y) = 4 > 1. The same dimension convention is used by the roadmap's own Check at line 112. OAI26lib, Current/Energy.lean, e_unit, explicitly includes dim V = 1 (extraction lines 33–38); SamplingFromExpandingNets §2.8(d) supplies the general bound e(x,y) ≤ dim V.

   Change the first sentence of (f) to say that the **third and fourth claims of (a)** and the second claim of (b) have the stated replacements. The first claim of (a) already holds for every object; the second retains its dimension hypothesis, or may additionally be stated with dim V on the right. This is also what target 1.3.f of `design/plan.json` actually specifies. On the dimension-4 example the corrected unit bound is 4 ≤ 4. At t = 1/2 in the existing perturbation Check, the energy difference is 3, the old error allowance is 2, and the new allowance is 5, so the intended generalised perturbation remains valid.

2. **F02** (P2) The estimates in §2.15(b)–(c) need a good run and the stated time range.

   These estimates are unusable as independent targets because §2.15 introduces only a shape, not the hypothesis connecting Y and r to a charge and its midpoint run. In `packages/ExtractionOfGaussianFlagsPartIII/design/README.md`, lines 396–402, (b) quantifies over permutations fixing past(j) without specifying a good Y or j ∈ Time; target 2.15's hypotheses in `design/plan.json`, line 322, list only the shape conditions. The source has an explicit, included hypothesis h : Good f X r Y, and cost_move takes i : Time and a stream w (OAI26lib, Kayak/Spread.lean, extraction lines 23–32); collect_avg has the same Good hypothesis.

   For a counterexample to the unqualified (b), take distinct deck columns u,v, j = 0, p swapping u,v, r = 1 and dim V = 1. Set Y_t(w,U,z) = const_1 when U = {u}, and const_0 otherwise. This is a legal family within [0,1], independent of w and z. With S = {u}, T = ∅, the two mean squares are 1 and 0; p fixes the empty past(0), but the claimed bound is 1 ≤ 1/res(cols), which is false since res(cols) > 1. Add “For (b)–(c), let Y be good for (f,X,r); in (b), let j ∈ Time and w be a stream,” and add these hypotheses to the plan. The counterexample then fails the initial-value and charge requirements of Good. The same omission occurs in the filed wording of §15, board issue 42165; this is a mathematical correction to record against this finding, not a reason to weaken the source theorem.

3. **F03** (P2) The summary's power law omits the restrictions on the walk length.

   The headline at line 9 of `packages/ExtractionOfGaussianFlagsPartIII/design/README.md` promises the power law for every walk fitting the room, whereas §1.7, line 191, additionally requires n to be G-moderate and 1 ≤ n ≤ iterCap. The source's power_law has all three hypotheses explicitly (OAI26lib, Current/Power.lean, extraction lines 27–34). Gossip supplies the recursion only through iterCap, so the displayed route does not establish the broader headline.

   Room is a size condition and does not impose this cutoff: with a singleton seed type, Seeds_n has cardinality 2^n; taking h = 2^40 n, s = n, |I|ₕ = 2^h and a sufficiently large clock q makes its size inequalities hold even for n = 2 iterCap > iterCap. Add “for a G-moderate length n with 1 ≤ n ≤ iterCap” to the summary's power law, retaining the existing room condition. This agrees with both §1.7 and the filed power law in §7, board issue 42165, and excludes the unsupported length in this witness.

**Summary.** Changes are needed to the dimension generalisation, the hypotheses of the permutation estimates, and the power-law statement in the summary. The sampled source declarations, numerical estimates and planned CATZeroSpaces addition otherwise support the proposed construction. There is one small correction and no format notes; elaboration and the current design interfaces of the two parent Extraction roadmaps could not be verified.

## C01 — The proposed acceptance file should omit the auxiliary permutation signatures.

The formal-statements paragraph, line 47 of `packages/ExtractionOfGaussianFlagsPartIII/design/README.md`, proposes signatures for the permutation facts behind §§2.9(b) and 2.15(a), although the three named headlines are the power law, charge theorem and raw cube theorem. Those permutation facts are intermediate tools, and the underlying extension theorem is already `Equiv.Perm.exists_extending_pair` at the pin (`Mathlib/Logic/Equiv/Fintype.lean`, line 156). Delete the auxiliary permutation signatures from the proposed `Suggested.lean` contents; keep their mathematical statements and library citation in the README. The nontrivial standard sampling theorem §2.16(c) can be stated as the available finite result, with its role distinguished from the three unavailable headlines. There is no Lean file here to delete declarations from or to probe yet.

## Questions for the author

Which available design README should resolve ExtractionOfGaussianFlags §§2.4–2.5 and ExtractionOfGaussianFlagsPartII §§1.2 and 4.15? The supplied checkout contains their filed and target texts, including the relevant statements and proposed numbering, but neither design README. These owners are therefore identifiable; their current design signatures and position before this consumer cannot be certified from the supplied files. The review does not infer a missing mathematical owner or ask this roadmap to duplicate their work.

## Verified sound

I reviewed the two layers, all 17 numbered sections, the 24 plan targets, the 36 plan tests and the one planned supplier addition. The 15 seeded sections were all checked against their named formal declarations; §§1.3 and 1.8 were checked as well. No earlier review or maintainer notes were supplied. The design files and sources manifest were not changed.

The mathematical checks below use residue values for the parameters when appropriate. Ordinary finite examples test identities, direction and normalisation; they are not asserted to be instances of an infinite scale or of NoPort. The large-parameter rows use the explicit inequalities (S1)–(S3), not floating-point approximations to hyperreal values.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: Γ and renaming | Constant flags 0,1, dimension 1; a three-column cycle | Γ(0,1,1,0) = 2−2 = 0; Γ(0,1,0,1) = 4−0 = 4. A bit in column 0 moves to 1; the inverse convention moves it to 2. | Correct normalisation and direction. | None. |
| 1.1(a): air and cardinalities | Empty, singleton and two-element types; products and maps | card(∅)=0 ≤ 2^0=1; log 0=0 under the total convention. 2×4=8; card(2→4)=16=4²; subsets of 2 have card 4=2²; 2!=2≤2²=4. | Empty inputs do not invalidate air; nonempty assumptions are kept for averages. | None. |
| 1.1(b)–(c): room budget | n=ℓ and n=2^20ℓ | h=2^60β^1600, s≤4β^1600 at ℓ, hence h/(2^40s)≥2^18. At 2^20ℓ, the seed exponent is strictly greater than 2^20β^1600, so 2^40s>h. | The proposed walk fits; the enlarged one fails for these vertex sizes. | None. |
| 1.2: padded witness | Four seeds surjecting onto three, one fibre doubled; indicator of a singleton fibre | Mean on three points 1/3; lifted mean 1/4; 1/3≤2·1/4=1/2, while 1/3>1/4. | Factor 2 and passage from 100 to 50 are justified. | None. |
| 1.3(b)–(e): energies | X=(0,1) and swap; X=(0,1,2) and noncommuting adjacent transpositions; empty involution family | Variance 1/2, edge 1, midpoint variance 0=1/2−1/2. On three points E(g)=E(h)=2/3, E(gh)=2>4/3 but 2≤8/3. Empty product has energy 0 and empty sum 0. | Commutation is essential; factor-2 composition bound survives. | None. |
| 1.3(f): dimension generalisation | Dimension 4, constant flags 0 and 1; perturb 1 to 1/2 | Unit energy 4>1; corrected bound 4≤dim V=4. Perturbation difference 4−1=3; old allowance 2; new allowance 5. | General unit claim fails; intended perturbation works. | R01. |
| 1.4: flips | One bit; two bits with X(x)=x₁+x₂; empty mask | One-bit variance=1/2=(0+1)/2. Two single-flip energies 1,1 and joint energy 2=1+1. Empty-mask energy 0=res(0)·b. | Average and subadditivity agree. | None. |
| 1.5(a),(c): refreshing and right walk | One-bit draw, f(x,j)=[x₀=j]; two adjacent transpositions | Diagonal average 1 versus product average 1/2 when truncation invariance fails. For f(x,j)=j both are 1/2. Right composition sends 2 to 0; left composition sends 2 to 1. | Hypothesis and direction distinguish the intended constructions. | None. |
| 1.5(b), 1.6 and wide form | Identity net; exact one-step swap of flags 0,1; dimension 4 perturbation | Identity net: every edge 0, Y=X, midpoint error 0. Swap: variance drops 1/2 to 0; Jensen at w=0 gives 1/4≤1/2; lag inequality gives 1/2≤6·1/2=3. Wide coefficients at dim 4 are 5ε and 10ε, versus 2ε and 4ε at dim 1. | The exact models and error substitutions agree. | R01 limits the wording of the input generalisation only. |
| 1.7 and 1.7(a): potential | n=1; general N≥1; wide error choice | u(0)=1,u(1)=21; T(n)/W≤2/21. Final coefficient 8/21+6/50+12/10000=26363/52500<1. Constant weight gives 10303/2500>1. Wide ε=W/(5000(1+dim V)N) gives the same terminal error 12W/10000. | Constants support the contradiction. | None to §1.7. |
| Summary power law | Singleton seeds; n=2 iterCap, h=2^40n, s=n | Seed cardinality 2^n; 2^40s=h, but n/iterCap=2>1. | Room does not supply the recursion cutoff. | R03. |
| 1.8: split and charge | Constant generator energies a,b,c; p=100r/cols^10 | Mixed energy a/2+b/4+c/4. Renaming/gate bound ratios to r/cols^8 are 800/cols² and 400/cols. Flip ratio to 2^80r is 20000/2^20=625/32768<1. Shortening to cols^10 makes the gate ratio 400. | All charge constants and the chosen walk length have a purpose. | None. |
| 2.9: padding and relabelling | One row, four columns; S={0}, T={1}, p=(0 1), σ_S=1, σ_T=p | pad_S=(x₀,y₁,y₂,y₃); both relabelled sides are (y₁,x₀,y₂,y₃). With σ_T=1 the other side uses y₀, which cannot be recovered by a column permutation. All 256 input/dummy pairs give 16 outputs with 16 preimages each. | Slot permutation matters; padding is balanced. | None. |
| 2.10 and 2.10(c): midpoint and soft bounds | (x,y,z,w)=(0,1,0,1), exact midpoints; s=1,t=1 in soft comparison | Midpoint distance 0; right side 1−4/4=0. Soft difference 2s+s²=3, full right side 3s+2s²+s³=6; its second term alone is 1<3. General error coefficient at dim 4 is 10ε. | Sign, cyclic order and both soft terms are needed. | None. |
| 2.11: blocks and run | Finite interval analogue short=2, rounds=2, cols=12; zero block lengths | off(0),off(1),off(2)=2,6,10; deck={0,1}, bulk={10,11}; round-0 blocks with lengths 1,2 are {2} and {4,5}, of cardinalities 1,2 and disjoint. Empty lengths give both blocks ∅ and exact midpoint Y. | Block positions and empty-block case agree. | None. |
| 2.12: accumulated error | rounds=β^50, φ=r/β^1000, δ=r/β^800 | (4·rounds·φ)/δ=4/β^150<1. Using δ per step instead gives ratio 4β^50>1. | The chosen per-step precision supplies stability. | None. |
| 2.13: drift | Exact alternating scalar square; exponent budget | Bill 4, old mean square 1, new mean square 0=1−4/4. Total bound divided by r/β^45 is 4/β+16/β^955<1 for infinite β. | Correct quarter factor and averaging budget. | None. |
| 2.14: signal | Split into bulk and its complement; negative control T=S | 2(4/100+6/1000)=0.092; adding 0.02 gives 0.112<1. Distance forced above (1/100−6/10000)/24=47/120000>1/100000. For T=S, D=0<r/100000. | Separation i∈S, i∉T is essential. | None. |
| 2.15(a), constants of (b)–(c) | A={1},L={2},B=R=∅ in three points; c=10,x=10 | Swap sends 1 to 2 and fixes 3. 2/c²+6/c⁴=103/5000<1/10. Averaged bound divided by r/x^38 is 1002001/10000000+6/10^62<1. | Permutation construction and estimates under Good are supported. | None. |
| 2.15(b) without Good | Y(U)=const_[U={u}], p=(u v), j=0, r=1 | D(Y({u}),Y(∅))=1; D(Y({v}),Y(∅))=0; absolute difference 1>1/res(cols). | Fails without the run hypothesis. | R02. |
| 2.16(a),(c): two-sided sampling | b=10,n=10^8; uniform law on {0,1}, f(j)=j | 2nε²=5000>log 2+10≈10.693. Half zeros/half ones gives error 0≤1/10; all ones gives signed errors −1/2 and +1/2, so the second sign fails. Empty I leaves no inequalities, while P still has nonempty support and n≥10^8. | Support and two-sided quantifiers agree with the theorem. | None. |
| 2.16(b): freeze normalisation | Two samples; F₀=(0,0), F₁=(0,1), dim V=1 | Squared distance on the product is 1, dim W=2, quotient 1/2; average of input squares (0+1)/2=1/2. Identical input rows give 0 on both sides. | Product sum must be divided by dimension. | None. |
| 2.17: rectangles and raw constants | All one-point membership patterns; orthonormal two-coordinate cube; infinite β | Six admissible patterns 0000,0011,0110,1001,1100,1111 reconstruct as S∪A,T∪A,T∪B,S∪B. Unit rectangle gap 4−4=0; alternating nonrectangle gap 8−0=8. Singleton and two-column squares 1 and 2. Signal loss β^−800<9/10^6; gate/renaming ratios to μ are 3β^−763,4β^−763; rectangle ratio β^−1+6β^−763<1. | Mask order, normalisation and error margins agree. dim W≥1 excludes division by zero. | None. |
| CATZeroSpaces planned addition | Coordinate flips of unit square; noncommuting transpositions; constant D=1 | Square E(g)=E(h)=1, E(gh)=E(gh⁻¹)=2: (ii) is 4≤4 and (iii) 2≤2. Noncommuting example gives 2>4/3. D=1 satisfies 2≤4 but empty product has energy 1>empty sum 0. | Commutation and the diagonal condition for k=0 are necessary; no metric or real-field restriction is needed for (i)–(iv). | None. |

**Sources.** All 30 distinct formal files named across the 17 sections were available at commit 25d68c0. I read declarations, surrounding variables and the pertinent proof steps, not just their names. The locators below are relative to OAI26lib's `lean/OAI/NumberTheory/EllipticRank/XTR` folder; extraction line numbers disambiguate the source reads in this report only.

| Target | Source declarations opened | Outcome |
| --- | --- | --- |
| 1.1 | Current/Air.lean Air, Air.log and instances; Kit.lean vertex_size, gen_size, route_size, room; Room.lean Room; Mask.lean Draw; Cycle.lean Route | Moderate exponent, finite carrier and room inequalities match. |
| 1.2 | Current/Room.lean avg_lift, dyad, surj, Room.witness, extraction lines 22–110 | Nonempty/testable assumptions and factor 50 match. |
| 1.3 | Current/Energy.lean perturb, step_one, variance_via, variance_step; Action.lean cost_comp, cost_enflo, cost_sections, cost_shift | Original claims match; the added clause has R01. |
| 1.4 | Current/Flip.lean ren_column, ren_mul, single_rename, cost_single, cost_flip, cost_mask, cost_all; Grain.lean grain_mean, grain_total | Right action and Small assumptions match. |
| 1.5 | Current/Mask.lean route, wipe, refresh; Cycle.lean walk, walk_succ, walk_wipe, walk_mean, power | Total-value convention, truncation and right composition match. |
| 1.6 | Current/Fall.lean Trail, install, fall, unfold_trail, lag, extraction lines 26–91 | Trail carries dimension 1; README preserves it and separately derives the wide version. |
| 1.7 | Current/Power.lean power_law, extraction lines 27–34, potential proof thereafter | Full section matches; summary has R03. |
| 1.8 | Current/Split.lean toss_cost, gen, split; Charge.lean Charge, bills, root_le_ledger, charge | The file, three generator bounds, scale condition and non-tiny price match. |
| 2.9 | Kayak/Slot.lean extend, position, slot, relabel; Pad.lean pad, pad_balanced, pad_reads, pad_relabel, pad_gate | Dummy-slot rule and both pure-gate cases match. |
| 2.10 | Kayak/Means.lean via_soft, gap, gap_step; Initial.lean pad_compare, pad_file | Original constants match; wider coefficient follows from the corrected §1.3(f). |
| 2.11 | Kayak/Board.lean off, past, bulk, left, rhs, blocks, blocks_card; Run.lean Good, blank, play | Reads condition is implication on deck membership, not merely agreement on S; the README preserves it. |
| 2.12 | Kayak/Stable.lean stability, renamed, gated, nested | Good, t≤rounds and the respective permutation/purity/inclusion hypotheses match. |
| 2.13 | Kayak/Road.lean clear_road, road_step, road_fresh, road_toss, mean_toss; Drift.lean drift, pair_from, diam, drift_avg | Road uses future blocks; quarter-gap drift and β^45 match. |
| 2.14 | Kayak/Signal.lean act_cost, all, still, near, loud, signal | Bulk inclusion and singleton separation match, including strict intermediate energy. |
| 2.15 | Kayak/Shift.lean Core.shift, Shape.shift; Spread.lean cost_move, gap_move, collect, collect_avg | Source includes Good and Time; R02 restores them to the target. |
| 2.16 | Empirical.lean empirical, standard form at extraction lines 67–71 and residue form at 120–125; Kayak/Freeze.lean freeze, lines 24–32 | Support, finite-index bound, two scales, precision and normalised pair statistics match. |
| 2.17 | Kayak/Mix.lean splice, Print, render; Focus.lean Focus, Local, Focus.compatible; Raw.lean Raw, print_signal, print_growth, print_gate, print_perm, as_shape, print_rect, printed, raw | Raw fields at lines 27–43 and theorem raw at 175–181 match; the source contains proof bodies. |

The manuscript comparisons were checked at OAI26TSF §13, printed p. 348; Theorem 13.5, pp. 350–351; §13.2.2 and Definition 13.10, p. 354; §13.2.3, pp. 356–358; and §13.2.4, pp. 358–361. The generators discussed in §13.2.2 continue onto p. 356; the cited p. 354 correctly identifies the section and definition. The manuscript's variable walk length, barycentre/model route and asymptotic bounds are not substituted for the formal library's fixed walk, midpoint runs and explicit raw-cube bounds. No locator was marked unverified in the manifest. Both cited works have one manifest key; no additional source was needed.

**Pinned libraries and duplication.** The pins in `lake-manifest.json` are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008, agreeing with the plan. The eight named Mathlib declarations were opened:

| Declaration | File and line at the pin | Relevant scope |
| --- | --- | --- |
| Equiv.Perm.exists_extending_pair | Mathlib/Logic/Equiv/Fintype.lean:156 | Finite domain, arbitrary codomain, two injective functions. |
| Nat.card_prod | Mathlib/SetTheory/Cardinal/Finite.lean:230 | Product cardinalities. |
| Nat.card_fun | Mathlib/SetTheory/Cardinal/Finite.lean:249 | Finite domain; function cardinality is a power. |
| Fintype.card_finset | Mathlib/Data/Fintype/Powerset.lean:29 | Finite subsets of a finite type. |
| Nat.card_perm | Mathlib/Data/Finite/Perm.lean:36 | Finite carrier; factorial cardinality. |
| Nat.factorial_le_pow | Mathlib/Data/Nat/Factorial/Basic.lean:183 | All naturals, including 0: 0!=0^0=1. |
| Equiv.sum_comp | Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743 | Additive declaration generated from Equiv.prod_comp; finite reindexing. |
| Finset.expect | Mathlib/Algebra/BigOperators/Expect.lean:60 | Cardinal reciprocal acting on the finite sum; no nonemptiness built into the definition. |

Object searches covered cardinalities, finite permutation extension, midpoint/variance bounds, hyperfinite averages, scale-valued flag geometry, charges and raw cubes. Mathlib's `Hyperreal` (`Mathlib/Analysis/Real/Hyperreal.lean:45`) is a germ of real sequences; this definition does not provide the internal universe, legality laws, scale residue fields or length-category/flag carriers used here. Tau Ceti's ordinary length-category references and cubical chain complexes are different objects. The README cites the existing finite cardinality and permutation results instead of claiming them as new library targets. No pinned declaration of the three headline constructions was found. C01 concerns their proposed acceptance-file companions, not the README's derived permutation statements.

The following supplier texts were actually resolved and read:

| Supplier | Sections and evidence | Result |
| --- | --- | --- |
| HyperfiniteLengthCategories | `packages/HyperfiniteLengthCategories/design/README.md`, §§2.5, 3.6, 3.8, 4.9–4.12 | Transfer, internal maps, testability and legality cover the uses. |
| HyperfiniteLengthCategoriesPartII | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, §§1.1–1.2, 2.6–2.7, 3.8, 4.10–4.13, 5.14 | Read scale/residue hypotheses, probability expectations, moderate uniform bounds, reindexing, sums, telescoping and the scale gaps. |
| HyperfiniteLengthCategoriesPartIII | `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, §§2.4, 3.9, 4.15, 4.17 (headings at lines 191,391,580,644) | General signature length categories, nonnegative dimension and G-small legal products; §4.17(d) gives the required dimension sum. |
| HyperfiniteLengthCategoriesPartIV | `packages/HyperfiniteLengthCategoriesPartIV/design/README.md`, §§1.2–1.4 (lines 78,108,134) | Grain-based flags, interval bounds, constants and cone operations. |
| HyperfiniteLengthCategoriesPartVI | `packages/HyperfiniteLengthCategoriesPartVI/design/README.md`, §§3.10, 4.11, 4.13 (lines 417,450,501) | Pseudometric, not separation; product squared-distance sum; CN, quadrilateral gap, Rect and tape actions. |
| SamplingFromExpandingNets, pull request 9158, head 095dbb5 | `TauCetiRoadmap/SamplingFromExpandingNets/README.md`, §§1.1, 1.2, 1.6, 2.8; comparison §2.9 | Clocks, balanced maps, decks and ports are imported. Exact midpoint and left-walk results are distinguished from this roadmap's noisy right walk. |
| ApproximateNashEquilibria, main | `TauCetiRoadmap/ApproximateNashEquilibria/README.md`, §3.1, lines 317–330 | Finite, support-preserving, one-sided sampling theorem. Doubling the tests and rescaling proves §2.16(c). |
| CATZeroSpaces, main | `TauCetiRoadmap/CATZeroSpaces/README.md`, §1.3, lines 158–203, Layer 1 | Provides the real CAT(0) quadrilateral inequality. The ordered-field, commuting-permutation average is a genuine general addition, correctly planned in this layer. |
| ArithmeticTensorProductFormulaPartV, pull request 8409 | `TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md`, §4.1(a); its addition `TauCetiRoadmap/CATZeroSpaces/README.md`, §1.4, lines 205–232 | Finite abelian translation case only. This is a comparison, not a second owner of general commuting-permutation energies. |

ExtractionOfGaussianFlags and its Part II are dealt with under Not verifiable. Their filed ownership is retained, and the available target numbering agrees with the citations; no upward edge to Parts IV or VI or to an arithmetic consumer is introduced. All 17 Needs paragraphs and both layer Dependencies paragraphs were read. The one gap token is declared by the plan and stated in full under CATZeroSpaces; it is a permitted planned design addition, not an outstanding mathematical contract. Its finite-field-of-values generality and empty-product exception were checked above. No addition should be written during this design review.

The overlap audit found no second copy of this roadmap, dropped cited id or competing modification of its folder. CATZeroSpaces §1.4 exists only in pull request 8409: its comparison citation and the intended numbering after it require that revision to precede the addition at publication. The design names the adding roadmap explicitly at lines 552–554; §1.4 is not represented as already on main. The five nearby roadmaps' scope paragraphs were read at their supplied heads. None owns the raw-cube construction under another name.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, MetricPoincareInequalities, GlobalAndLocalRegisters and RestrictionSpacesOfStations; clocks/nets/ports and exact gossip belong to SamplingFromExpandingNets; finite metric Poincaré and exact midpoint calculus to MetricPoincareInequalities; common hyperfinite legality and residue foundations to the HyperfiniteLengthCategories family. SamplingFromExpandingNetsPartII's rig sampling, GlobalAndLocalRegisters' registers and RestrictionSpacesOfStations' stations are distinct from the charge, empirical freezing and raw cubes owned here. The other two closest-roadmap lists had no entries.

The dependency command returned:

```text
candidate: ExtractionOfGaussianFlagsPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 6aa40bfc4cd5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These outputs do not certify the unavailable parent designs. No tooling or merge-order file was altered.

**Downstream use.** I took the three named headlines from the Summary, §§1.7, 1.8(b), 2.17(c), and the stated use of the raw cube by ExtractionOfGaussianFlagsPartIV. The providers below distinguish mathematical statements available in filed supplier text from design interfaces still unavailable here.

Downstream use: power law, 7 clauses: internal legal flag families → HyperfiniteLengthCategories §§3.6,4.9 and Part IV §1.2; clock/Port and variance/edge → SamplingFromExpandingNets §§1.1,1.6; room and witness → §§1.1–1.2; G-moderate 1≤n≤iterCap → §1.7; Gossip recursion → ExtractionOfGaussianFlagsPartII filed §15(c), intended §4.15(c), and §1.5(b); non-negligible variance → §1.2 and the argument of §1.7; res(n)·edge≤100·variance → §§1.6–1.7. R03 concerns the shortened summary, not these full clauses.

Downstream use: charge theorem, 8 clauses: ledgerD≤G, Gossip and NoPort → §1.8(b) with ExtractionOfGaussianFlags filed constants/§5(c) and Part II filed §15(c); arbitrary file and mixed net → §1.8; legal unit flags → §§1.2,1.6–1.7; positive non-tiny r → §1.8(b)'s r=variance/cols and clock bounds; variance=cols·r → §1.8; renaming bound → §§1.3(e),1.8(a); gate bound → §1.8(a); single-column bound → §§1.4,1.8(a). The numerical margins appear in the table.

Downstream use: raw cube theorem, 12 clauses: every file and initial charge → §1.8(b); good run → §2.11(a); stack W → §2.16(b), ExtractionOfGaussianFlags filed §4(b), intended §2.4(b); 1≤dim W and moderate dimension → §2.16(b), HyperfiniteLengthCategoriesPartIII §4.17(d); positive non-tiny r → the charge; legal unit cube → §§2.16(b),2.17(a); exact reading of S → §§2.11,2.17(a); singleton signal → §§2.14(d),2.17(b); growth → §§2.13(b),2.17(b); focused-gate bound → §§2.12(c),2.17(b); local-renaming bound → §§2.12(b),2.17(b); rectangle bound → §§2.15(c),2.17(b) and HyperfiniteLengthCategoriesPartVI §4.13(d). R02 supplies the explicit Good context for the rectangle provider. Each bound is over masks in the deck and normalised by the same dim W.

**Acceptance-file assessment.** The three headlines are not statable using the pinned carriers and a few simple definitions: they require the internal universe and legality theory, the scale length categories and flags, and the stack/Gossip interfaces. The README correctly plans to name each missing headline and carrier in the module docstring. The standard finite sampling statement §2.16(c) is statable on native finite types and probabilities; its proof is substantive, not a definition or boundary computation. No `Suggested.lean` is supplied at the design stage. Consequently there are no imports, declaration binders, sorry bodies, set_option commands or sorried theorems to elaborate or run through the one-tactic probe. C01 removes the proposed auxiliary signatures before the package stage.

**Fidelity.** Each numbered section of the filed text, board issue 42165, was compared with the corresponding section here. The dimensional extensions do not replace the filed dimension-one targets, the finite sampling form is promoted from the filed proof route, and no proved status is weakened. No citation changes its mathematical owner. The section labels follow the suppliers' available numbering, with the parent-interface limitation recorded below.

| Filed section | Design section | Result |
| --- | --- | --- |
| §1 | 1.1 | Reworded; Route renamed Seeds. |
| §2 | 1.2 | Same witness and factor 50. |
| §3 | 1.3 and planned CATZeroSpaces section | Reworded; recalled elementary bounds cited to SamplingFromExpandingNets §2.8; general finite addition retained. R01 affects an added clause only. |
| §4 | 1.4 | Reworded; single/grain renamed cflip/pflip. |
| §5 | 1.5 | Reworded; right-walk convention explicit. |
| §6 | 1.6 | Same dimension-one smoothing; wider form added separately. |
| §7 | 1.7 | Same full hypotheses, conclusion and proved status. |
| §8 | 1.8 | Same charge and theorem. |
| §9 | 2.9 | Same padding and relabelling. |
| §10 | 2.10 | Reworded; recalled inequalities cited to SamplingFromExpandingNets §2.8(a); general dimension clause added. |
| §11 | 2.11 | Same run; interval and length-pair terminology clarified. |
| §12 | 2.12 | Same stability statements. |
| §13 | 2.13 | Same drift; weight/toll renamed pot/fare. |
| §14 | 2.14 | Same signal. |
| §15 | 2.15 | Same statements; R02 also applies to the filed omission. |
| §16 | 2.16 | Same residue sampling and freeze; standard route stated additionally as (c). |
| §17 | 2.17 | Same print, raw predicate, quantifiers and raw cube theorem. |

Filed text: 17 sections compared; departures: none.

Source independence: 27 passages compared with 2 sources: the 17 section statements, 5 manuscript comparison/scope passages, and 5 further passages on energy conventions, action direction and the perturbation, potential and printing routes. No copied prose or reused table/figure was identified. Largest share OAI26lib, 17 of 22 substantive section/scope citation blocks, excluding repeated bibliographic and inventory mentions. Its formal module organisation and the OAI26TSF contents (printed p. 15) were compared: the two layers end in charge and raw cube, with the order forced by §§1.8,2.11,2.16–2.17 and their dependencies, rather than reproducing the manuscript's chapter sequence.

Research link: OpenAI (2026), OAI26TSF Theorem 13.5 and §13.2, places extraction of Gaussian flags in its route to finiteness of Tate–Shafarevich groups. The README identifies this part's charge and raw cube as inputs to that extraction; OAI26lib Current/Charge.lean and Kayak/Raw.lean carry the corresponding formal results.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers the unrefereed OpenAI formal development here: power_law, charge and raw, with their central carriers. It meets the publication, personal-mathematics and importance/fit tests for that development. The subject is mathematics: metric inequalities, finite sampling and flag geometry; its lowest inputs connect to the pinned finite-type APIs through the named hyperfinite suppliers.

## Beyond the filed text

The separate all-dimension clauses §§1.3(f),1.6(e),1.7(a),2.10(c), the explicit standard sampling target §2.16(c), size comparisons (S1)–(S3), convention witnesses and further Checks are additions. The CATZeroSpaces addition's translation/CAT(0) specialisations and its Checks are also additional explanations. Their derivations were checked above; R01 is the defect in the added wording. The finite ordered-field addition itself was already requested by the filed §3.

## Not verifiable

- Elaboration: **not available (this lane does not elaborate)**. No Lean build, source-library build, `#check` probe or one-tactic test was run. Inspecting proof bodies verifies the stated source locations, not a fresh kernel check of that external development.
- Current parent supplier interfaces: the supplied files for ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII stop at filed/target text. ExtractionOfGaussianFlagsPartII's `target.md`, lines 85–86 and 180–188, establishes the intended numbering and Gossip statement; its filed §§2(d),15(c) provide the mathematical contracts. ExtractionOfGaussianFlags' filed §§4–5 provide stacks and NoPort. Neither parent is present on main or at the supplied open content heads, nor listed in the supplied merge order. Their actual design READMEs and a certified ordering before this consumer remain unavailable. This is distinct from the five HyperfiniteLengthCategories design suppliers, which were opened locally and whose citations were checked.
- No headline or source text was blocked by a paywall or missing legal copy. Both manifest entries record author-page access and Apache-2.0; this review used those cached texts. No external formal declarations were copied into a Lean file by this design.

Automatic checks set aside as false positives: the unresolved HyperfiniteLengthCategories-family citations refer to §§2.5/3.6/3.8/4.9–4.12 of the base, the listed sections of Part II, §§2.4/3.9/4.15/4.17 of Part III, §§1.2–1.4 of Part IV, and §§3.10/4.11/4.13 of Part VI. Those sections exist in the available board design READMEs and were read. The Extraction parent citations were not set aside as verified; their separate limitation is recorded above.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "71c82339a3a5752c85db42be137eced6da9fa41b", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
