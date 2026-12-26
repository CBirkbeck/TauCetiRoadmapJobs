<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46257#issuecomment-8090768555 -->
Review (codex) of 9dc31b2

Verdict: needs_changes

**Source independence:** 24 passages compared with 2 sources; no copied explanatory passage found. Largest share OAI26lib, 23 of 26 target-locator lines (excluding reference entries and conventions). Contents compared with OAI26TSF; OAI26lib has module files rather than a table of contents. The mathematical grouping is independent.

**Research link:** OpenAI (2026), Geo/Relative.lean, supplies the conditional obstruction used with SAM.sampling in EllipticRank/Production.lean, line 41. OAI26TSF Theorem 12.9 is the manuscript counterpart in its programme toward finite Tate–Shafarevich groups. This connection rests on the opened formal assembly, the manuscript and the README's stated downstream chain.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers published/personal mathematics and importance for the veto, block and seat formula carried by openai/math, Geo/Relative, Assemble and Attic (OpenAI, 2026; unrefereed). The field is mathematics; the lowest interfaces are additive maps, finite sets and ordered fields. The previous decision-based scope assessment is retained.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The paraphrase of Theorem 12.9 omits its rank calibration and enlarges its allowance for errors.

   A reader cannot recover the theorem's hypotheses from the comparison in §6.22, line 792 of `packages/ObstructionToMixingPartIII/design/README.md`. It asks for representations “by scalar and gate arrows forming legal families and satisfying its matrix identities up to errors negligible in rank”. OAI26TSF Theorem 12.9, printed pp. 338–339, requires generating arrows, legality on every allowed internal index set, and permits a Fine-negligible actual-rank defect specifically in the commutative-square identity. It additionally requires every sublist's diagonal mask to have actual rank equal through Fine to its volume, and each activation gate extended by zero to have actual rank equal through Fine to both volumes (OAI26TSF lines 16856–16866). These are explicit in the filed text, §22 of board issue 41708. The later shorthand “full-rank tests” at line 795 does not state the mask calibration or its quantifiers. This is a departure from that filed comparison, independently of whether §6.22 owns a theorem.

   Restore those conditions in that sentence, keeping the existing bounds and comparison. For example: “The representation uses generating scalar and gate arrows, legal over every allowed internal index set. Its §8.1 identities hold, with a Fine-negligible actual-rank defect permitted in the commutative square. Rank is calibrated through Fine: each diagonal sublist mask has its sublist's volume, and each activation gate extended by zero has the volume of either side.” A zero mask on a sublist of positive volume, say 100, exposes the omitted condition: its actual rank is 0, whereas the required value is 100 through Fine. The restored condition excludes it. This is a test of the missing calibration, not a claim to construct a counterexample satisfying all of Theorem 12.3.

2. **F02** (P2) A nonzero tone can give exactly the bare table.

   The first Check of §2.7, line 336, claims that “only κ = 0 agrees with the ready table on the test inputs”. That contradicts the period already stated in §1.1(a), line 151. For any admissible half h, take the constant tone κ(y) = 2h. It is nonzero, but spin_(2h)(x) = x and twist_(2h)(x) = 1 at every phase. The recipes solo(f, κ) and solo(f, 0) have the same support, and their tables agree everywhere. With h = 2, both entries from phase 0 to phase 0 are 1, since the carries are respectively 2 and 0. This follows directly from OAI26lib Geo/Solo.lean, solo (line 29), and Geo/Strobe.lean, bare (line 26), together with Geo/Reel.lean's period identities.

   Keep the Check, but use a tone that actually separates the tables: “For the constant tone κ = half, the phase is unchanged but each supported entry has sign −1, whereas the bare table has sign 1. Thus arbitrary tones need not agree with the ready table; tones that are multiples of 2·half do agree.” At h = 2 this compares −1 with 1, and explicitly accommodates the counterexample κ = 4.

3. **F03** (P2) The constant-zero recipe is not the bare recipe.

   The last sentence of the zero-recipe Check in §1.2, line 196, falsely identifies its table with bare(f) of §2.7. The constant recipe returns some 0 at every flash and digit pair. By contrast, §1.5, line 251, and OAI26lib Geo/Solo.lean, solo (lines 29–30), require step(y) = f, the input digit to equal col(y), and the output digit to equal row(y); otherwise solo(f, 0) returns none. Geo/Strobe.lean, bare (line 26), uses that solo recipe. Path has no digit-to-pitch requirement (Geo/Recipe.lean, lines 29–43).

   For an explicit differing entry, take a flash of f with column and row 0, and source and target lanes with the same wipe but digits 1 and 0, at phase 0. Such lanes are allowed by the source and target cylinders, of widths I and 2I with I > 1 (`packages/ObstructionToMixing/design/README.md`, §5.26(c), line 816); take resident slots of one batch. Path holds. The constant-zero table gives turn(0, 0, 0) = 1, while bare gives turn(none, 0, 0) = 0. Replace only the Check's final sentence by “The bare table of 2.7 uses solo(f, 0), which additionally restricts the flash's step and its column and row digits.” The preceding description of the constant-zero recipe remains correct.

**Summary.** The previous blocking finding is repaired, but three P2 findings remain: the manuscript comparison omits filed rank hypotheses, and two Checks identify different tables or overlook their phase period. The general tools, sampled source statements and the conditional veto have coherent mathematical routes. This review adds no small corrections or format notes; elaboration is unavailable in this design lane.

## Verified sound

### Previous review and repairs

The earlier review had one finding, numbered F01 in its list and called R01 in its summary. Its mathematical repair is complete. The following quotations are from the revised design, not from a source. The new R01 above concerns different hypotheses in the same paragraph.

| Earlier item | Current passage and evidence | Assessment |
| --- | --- | --- |
| F01: omitted manuscript bounds | §6.22, line 792: “log count at most e_13”, “absolute value at most e_19”, “at most e_28 primitive stacks”, “log count at most e_21”, and “H0/(log d)^10 fair bits”; line 800: “T = ⌈e_8⌉ layers … an infinite number at an infinite d”; lines 799 and 801 give d^110 and J − 2I. These match Theorem 12.9 and §12.4.2, printed pp. 338–339, 341, 346–347. | Repaired. |
| C01: use of no 2-torsion | §4.11, line 468: “through the beats of 5.15(b) and the clause (separated) of the cube in 6.19(e)”. Geo/Assemble.lean line 33 supplies sep from a.odd. | Repaired. |
| C02: uses of length 1 in Attic | §4.13, line 519: “through hub_all (the two views add to 1) and through the bound of the deficit, bounded (hubDim ≤ 1)”. Geo/Attic.lean lines 82 and 108 both use a.length. | Repaired. |
| C03: running-recipe allowance | §6.19(c), line 702: “hence loss(r, f) + gap(30) ≤ toll for every internal step f”. This is Geo/Halt.lean, Running.allowance, lines 35–39. | Repaired. |
| C04: owner of node masks | The Needs lines of §§1.3, 4.13 and 5.16 now name “ObstructionToMixingPartII 3.13”; the supplier contract, line 886, describes masks and share counts. Filed §13 of that supplier contains them. HyperfiniteLengthCategories §4.10(c), not §4.12, supplies internality on testable domains. | Repaired; current supplier-design availability is qualified below. |
| C05: claimed forced order | Line 15 says “Layers 2 and 3 are independent of each other, and Layer 4 is independent of Layers 1–3.” The inter-layer needs are 2→1, 3→1, 4→0, 5→{1,2,3,4}, 6→{1,3,4,5}. | Repaired by the more accurate alternative. |
| C06: planned Lean padding | Line 67: “The companion Lean file states no theorem.” It names the veto, block and seat-length headlines and their missing carriers. The elementary phase and division targets remain in prose. | Repaired. |
| N01: core declarations | Lines 160, 362–364 and 859–860 explicitly say “Lean core”. | Repaired. |
| N02: net notation | §6.21(b), line 763: “a net χ with vertices I and seeds J”; line 56 records the renaming. | Repaired. |
| N03: section signs for board suppliers | Line 32 still declares one fully named supplier and one id per item, without a section sign. The repair deferred this until those suppliers are indexed. The current section check still does not resolve those six board suppliers; manual resolution and its limits are recorded below. | Not repaired; earlier nonblocking note remains settled, not re-raised as a finding. |

Both earlier questions about §1.5 can be answered from the supplier's filed text: SimultaneousArithmeticRealization §1(a) includes s^(−1000) ≤ zmin ≤ M and ε·M^10 ≤ 1; §1(c) includes 1/M ≤ w ≤ s^1000. The revised citations point to those clauses. I also searched the remainder of the design for the repaired patterns: the second use of no 2-torsion is retained, the loss bound retains Running, and the remaining manuscript comparisons use explicit numerical bounds.

### Source sample and additional reads

All 15 seeded targets were checked at the named declarations of OAI26lib, commit 25d68c071b4859f800ddbe07a3d51f37830104d2. These are source-code locators, so there are no theorem numbers or printed pages to invent. OAI26TSF was checked by its own theorem numbers and printed page headings. The author flags no locator as unverified. In particular, the seven files the previous review did not open—Loop, Mural, Wiring, Aperture, Loupe, Harness and Codec—were opened in this round. The five absent from the existing per-file cache were fetched legally through the sources service under the existing OAI26lib key; the manifest entry was preserved.

| Sampled target | Source opened and comparison |
| --- | --- |
| 0.23 | Geo/Window.lean, proj_proj, mem_view, view_inf, view_sup, view_disj, dim_add, view_not (lines 53–123). The source proves mask instances. The README expressly owns the generalization; its elementwise proof uses the cited range, lattice and rank–nullity contracts. It does not attribute a general theorem to Window. |
| 0.24 | Geo/Attic.lean, large_int, bounded_arith, deficit, bounded, adds, twin, advance, deficit_zero (lines 25–44, 98–166). The source uses a deficit bounded by 1; the proposed general argument replaces this by 2b and uses a progression longer than 4b/∣c∣. The generalization is identified as written here. |
| 1.2 | Geo/Recipe.lean, Path, jump, table, edge, gate, Path.pass; Geo/Glide.lean, Resident, Valid, Valid.tags. Path contains validity, two residences and wipe equality, not pitch matching. Target agrees; added Check is R03. |
| 1.3 | Geo/Rotor.lean, roll, rotor and its scalar/product/period laws; Geo/Loop.lean, offset, pre_offset, post_offset, lock, filter, plus, slice, tint and rotation support (lines 41–125). Pre acts on the source, post on the target; disjointness is present in the sum law. |
| 1.4 | Geo/Cross.lean, Cross, paths, tally, vote, tally_flip, square; Geo/Overpass.lean, overpass (lines 28–39); Geo/Glide.lean, Flash.Valid.back. The diamond supplies distinct compatible hues, matching steps and endpoints. The route preserves same batch, trimmed endpoint cones, the height-one condition and the prescribed middle tape and phase. |
| 3.9 | Geo/Mural.lean, Stanza, amp, plugs, source/disjointness/head laws, head_stake, block_note, mural and slice_mural (lines 20–129). Row quotient precedes column quotient in the stanza; the two residues are passed to solo in column/row order. |
| 3.10 | Geo/Parallel.lean, Switch.natural and parallel; Geo/Trail.lean, tail, no_tail, toss_src, toss_dst, toss_unique and toss_natural. Both support equivalences in natural are needed; the tail copies require pack·(I − good) ≤ I and compatibility with the other hue. |
| 4.11 | Geo/Console.lean, Console and chip/play laws. The fields include the action, readiness-based injectivity, length 1 and no 2-torsion; scalar/gate hypotheses are internal. Additive zero laws do not need no 2-torsion. |
| 4.12 | Geo/Window.lean, proj/view laws; Geo/Wiring.lean, swap, sandwich, corner, sends, missing, support, scalar and ready (lines 26–118). The ready-corner argument proves view(P) ∩ ker(play f) = 0, without asserting that f itself is globally injective. |
| 4.13 | Geo/Cars.lean, lift/back, inverse products, separates, trade (lines 25–85); Geo/Attic.lean, walk_le, loaded, hub_all, bounded and size (lines 57–173). Source gives the length-one theorem. The general-length clause is separately derived using 0.24 and hub length dim(V)/2. |
| 5.14 | Geo/Dial.lean, Track, A_rule, rows_rule, reso_rule, tests_rule, bands_rule, rows_pow; Geo/Lens.lean, run, cross, wave, lock, phase, stable, period and half. Track includes all three rate, period and tolerance clauses. |
| 5.15 | Geo/Aperture.lean, zoom, image_zoom, dim_zoom, screen, beat, subBeat and stability; Geo/Loupe.lean, pose, X, Z, shift, momentum and rig (lines 26–113). Shift is a corestriction X(f)→Z(f); the tolerance comparison has the correct direction. |
| 5.18 | Geo/Select.lean, one/select (lines 34–61); Geo/Rainbow.lean, split_run, num_inj, diagonal, num_rate, rainbow_run; Geo/Sync.lean, shared, mean_loss, menu, synthesize (lines 31–107). Shared requires G-small I, testable nonempty J, legality and nonnegative entries. Fastness is used in synthesis, not imposed on the elementary union bound. |
| 6.19 | Geo/Avatar.lean, store, march, avatar, march_sends and march_square; Geo/Haze.lean, rough/clear/foggy; Geo/Halt.lean, Running, allowance and short; Geo/Pocket.lean, supply; Geo/Assemble.lean, buildCube/block. Running, pending red, zero blue count and the console's oddness occur at the stated uses. |
| 6.20 | Geo/Base.lean, bit_split, n_split and the powers; Geo/Clock.lean, clock and fast; Geo/Env.lean, Large and large_Ej; Geo/Realize.lean, Live and realize; Geo/Relative.lean, Live.track. Natural subtraction in the exponent is used only after idx ≥ 20. G ≥ EjS_2 supplies the required moderate period and fastness. |

Additional checks included the declarations supporting §§1.1, 1.5, 2.7, 3.8, 5.17 and 6.21, and the statement/proof interfaces of §§2.6 and 5.16. Geo/Relative.lean lines 38–60 give NeedsSampling and relative; EllipticRank/Production.lean line 41 applies relative to SAM.sampling. The proof is conditional on activity in precisely the filed sense, rather than a construction of an active action.

For §6.22 I reopened Theorem 12.9, pp. 338–339, and the relevant construction paragraphs in §12.4.2: T on p. 341, repeated-copy lengths on p. 345, interpolation on p. 346, and overflow on p. 347. The repaired quantities agree. The comparison's references to Theorems 11.23 and 11.24, pp. 315–316, Theorem 12.3, p. 329, and Lemma 12.12, p. 340, retain their correct numbered locators. R01 records the remaining mismatch in the hypotheses.

### Adversarial calculations

I reviewed all 24 sections, their defining formulas, hypotheses, routes and Checks. The table records the sampled targets, all three headlines, and every finding; additional rows cover the other sections. Small finite matrices and numerical values below test the indicated algebraic formula, not the existence of a complete stage or fast clock with those small parameters. No finite example is substituted for the nonstandard hypotheses of the veto.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23(a)–(c) | Zero and identity; two idempotents on ℚ² | For e = diag(1,0), dim range + dim ker = 1+1 = 2. With f(a,b)=(a,a), range(ef) has dimension 1 while range e ∩ range f has dimension 0, and ef≠fe. With f(a,b)=(0,a+b), ef=0, fe(1,0)=(0,1), and (e+f)²(1,0)=(1,2)≠(1,1). | Commutation and both zero products are necessary and present. | None. |
| 0.24 | Empty A; A=[2]; nonmoderate cardinality; bounded progression | Empty: 0 = res(0/0)·0 = 0. Point mass at 0: μ({1})=0≠1/2, excluded by invariance. If cardinality is nonmoderate, singleton density has residue 0, while full-set density has residue 1. Progression: res(n)·∣c∣≥4b+∣c∣>4b≥∣F(n)−F(0)∣. | Correct, including quotient before residue and the legality requirement for telescoping. | None. |
| 1.1 | h=1,2,3; negative carry; none | h=2, a=−1,b=1,x=1: 1=(−1)(−1); truncating −1/2 gives −1 on the right instead. h=3: turn(2,2,1)=−1=1·turn(1,2,0). turn(none)=0 and both sides of its glue law are 0. | Signs, inverse and zero-option cases agree. | None. |
| 1.2 | Empty recipe; cable; mismatched pitch at an allowed path | none and cables give 0=0. For step y=f, col(y)=row(y)=0, source digit 1, target digit 0 and equal phase 0: constant-zero entry 1; bare entry 0. | Target correct; equality in the added Check false. | R03. |
| 1.3 | h=2, a=1, source phase 0, target phase 1; complementary filters | pre entry =1·twist_1(0)=1=turn(1,0,1); using the target twist gives −1. A supported filter entry splits as 1=1+0 or 1=0+1. h=1 gives rotor_1=−id and rotor_2=id. | Correct orientation and support splitting. | None. |
| 1.4 | Two jumps 1 at h=2, initial phase 1; absent label id | Intermediate phase 0, final phase 1: 1·(−1)=−1=turn(2,1,1). The square uses g′∘f and f′∘g. With the required label absent both endpoint tallies are 0 and cover has no nonzero coefficient. | Matches vote and square conventions. | None. |
| 1.5 | Strip bound; shifted tone; missing-corner test | At M=2^20000, s=2^(−20), ε=M^(−10), (ε/s)M²=2^(−159980)≤M^(−7)=2^(−140000). For κ′=κ+1, h=2, κ=0, phases 0→1: both offset and pre entries are 1. A nonzero forbidden corner would give W(b) and ¬W(b), i.e. 1=0 for its indicator. | Strip and support arguments hold with the supplier's validity bounds. | None. |
| 2.6 | Farm factors ν=2,d=2,freq=1/4,total=2,level=1; affine signs | Members=2²/4=1; payload=1; weight=1=(1/4)·2². The erroneous one-coordinate count gives 1/2. With source level 3, hop 2,total 4,a=7,multiplier 1: normY=1/4, normZ=3/4, normX=1; their sum is 1, whereas reversed normY gives 1/2. | Weight and score normalization agree. | None. |
| 2.7 | Constant tones 2h and h | At h=2, κ=4: turn(4,0,0)=1=turn(0,0,0). At κ=2: turn(2,0,0)=−1≠1. A coverage fraction 1/8 with 8 tests requires at least 1 retained test. | Uniqueness assertion for zero tone is false. | R02. |
| 3.8 | w=3,k=7,m=3; w=0; backwards band move | Quotient 2, remainder 1, 6≤7<9 and 2·3+3=9. Width 0 has no member. At i=5,j=0,read=6, correct key=1; truncated (j−i)+read=6. | Band formulas and subtraction order agree. | None. |
| 3.9 | C=2,R=3,column 3,row 6; one column | Quotients (row,column)=(2,1), residues (column,row)=(1,0), so both amp evaluations use solo(f,λ(2,1))(y,1,0). At cols=1, good=C and both stakes agree. | Correct indexing and multiplicity. | None. |
| 3.10 | Empty switches; switch {0}→{1} with g=id; I=12,good=9,pack=4 | Empty: 0=0. Nonempty: both matrix composites have entry 1 at (1,0), 0 elsewhere. Tail width=3; four targets [0,3),[3,6),[6,9),[9,12) are disjoint; pack·width=12=I. | Both support conditions and packing bound suffice. | None. |
| 4.11 | Zero object; characteristic 2; additive action | Zero object has dim 0≠1. On a nonzero 𝔽₂-vector space, id+id=0 and its kernel is the whole space, not 0. Additivity gives chip(0)=chip(0)+chip(0), hence chip(0)=0 without dividing by 2. | Nonvacuity and oddness are enforced at the right places. | None. |
| 4.12 | Complementary coordinate projections; identical full masks; ready corner | PQ=0, P+Q=id and ranks 1+1=2. For P=Q=all in a console, union dimension 1 differs from 1+1=2, so disjointness is needed. In the ready corner, f(x)=0 and P(x)=x give g(x)=0 and then x=0. | Projection lattice and restricted injectivity hold. | None. |
| 4.13 | Empty/all masks; arbitrary length v; equal-size baskets | Empty: 0=v·0. All nodes: v/2=v·(1/2). With four shares, a one-share seat has stake 1/8; at v=2 its dimension is 1/4=2·(1/8). A switch exchanges equal-size baskets, so their μ-values are equal. | General-length formula specializes to the filed length-one formula. | None. |
| 5.14 | Power exponents; half-period | 128·500·64=4096000; 128·1500=192000; 128·500·4000=256000000; 128·500·400=25600000; 128·200=25600. wave(N/2)=−id, wave(N)=id. Finite half=1 gives N=2, excluded by the clock's infinite growth. | Exponents and track restrictions agree. | None. |
| 5.15 | Tolerances 1/100≤1/10; full and empty aperture | A distance 1/20 is within 1/10 but outside 1/100; thus the smaller-radius input set is contained in the rig's tested set, not conversely. Full aperture gives zoom=top; empty gives bottom; their dimensions equal those of their images under the injective inclusion. | Correct direction; designs are deliberately ignored by shift. | None. |
| 5.16 | Gap arithmetic and positive coverage | 64000·62=3968000, 64000·99=6336000; for A≥1, A^(−100)≤A^(−99) and A^(−63)≤A^(−62). Rate≥1/8 rather than 0; with 8 tests its minimum retained count is 1 rather than 0. | Laser's loss and coverage have content. | None. |
| 5.17 | Two coordinate columns; one-column boundary | Coordinate injections and evaluations give eval_i∘single_j=1 for i=j, 0 otherwise; the two-column harness has rank 2=2·1. For sing=diag(1,0), head∩ker sing and the corresponding row-map kernel both have dimension 1. One column gives rank dim X. | Harness/readout comparison has the stated direction. | None. |
| 5.18 | Gap arithmetic; two choices and two constraints; empty I | At A=2: A^64·gap99=2^(−35), A^33·gap62=2^(−29), and their sum with gap50 is ≤3·2^(−29)≤2^(−25). For F=[[2,0],[0,2]], each column mean is 1; either row obeys the factor-2 bound, but neither obeys bound 1 for both columns. Empty I has no constraint; nonempty J still supplies a choice. | Union-bound factor and synthesis exponents are correct. | None. |
| 6.19 | Running allowance; signal constant; zero recipe as a negative control for Running | gap19=N^(−9500), gap30=N^(−15000), toll≥N^(−2700); for N≥2, gap19+gap30≤2N^(−9500)≤N^(−2700). (log 2)³/2=0.16651232599446472. A zero run has loss dim(head), not automatically ≤gap19. | Running is used, not inferred for arbitrary recipes; cube fields match their supplier. | None. |
| 6.20 | Exact exponent and horizon constants; j=5 | 611·2^20=640679936≥640000000; 610·2^20=639631360<640000000. 11/2^20=0.00001049041748046875<0.00057, but 11/2^14=0.00067138671875>0.00057. 128·2^(m−20)=2^(m−13) for m≥20. Large(Ej_5) satisfies 1≺_(Ej_4)Ej_5 and log(Ej_5)=log(2)·Qbits_K^6≺n. | Numerical bounds and a nonempty Large class are supported. | None. |
| 6.21 | Port size interval; zero object; length 2 | h′=2^50,s′=1 gives 2^40·s′≤h′≤n for infinite n. Zero object gives 0≠1. At dim V=2 the seat formula doubles the scene's dimension, whereas the proposed avatar unit remains res(prize), so the length-one normalization cannot be discarded. | Veto has the intended quantified objects and substantive hypotheses. | None. |
| 6.22 | d=e²; infinite d; omitted rank calibration | e_8=exp(256), e_13=exp(8192); at infinite d these bounds and T=⌈e_8⌉ exceed every standard integer. A zero mask has rank 0, versus a positive-volume sublist's required value 100 through Fine. | Earlier bound repair holds; hypotheses remain incomplete. | R01. |

The finite value in the §6.20 row for log(Ej_5) is its exact symbolic expression, using Ejbits_5 = Qbits_K^6; the dominance follows because n = 2^(Qbits_K/2^20) dominates every standard power of Qbits_K. Denominators were checked separately: half, I, C, R, total and the stage levels are positive in the supplier data; res(Abar), res(Nbar) and the nonzero deficit c have the required nonvanishing in the displayed uses; §0.24 explicitly treats A empty. No rank-zero or characteristic-two object slips into a console.

### Ownership, pins and supplier order

The design has 7 layers, 24 targets, 56 planned tests and two declared additions, both owned here in Layer 0. The entries for idempotents and proportionality correspond to §§0.23 and 0.24; those sections name their eventual subject owners, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartII. They are planned additions, not unowned prerequisites, and no supplier file is required at this design stage. The generality is appropriate: all objects at a scale for the first, all internally finite internal types and bounded legal additive invariant functions for the second. In particular no fixed stock, prime, rank-one object or chosen implementation has been substituted for either general statement.

The pinned revisions inspected were Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened, not just searched by name:

| Pin and file | Declaration and use |
| --- | --- |
| Mathlib, `Mathlib/Data/Int/Lemmas.lean`, line 116 | Int.ediv_emod_unique'': nonzero divisor, remainder bounds and the quotient/remainder identity used in §1.1. |
| Mathlib, `Mathlib/Algebra/Ring/NegOnePow.lean`, lines 31 and 36 | Int.negOnePow and Int.negOnePow_add: integer parity as a unit, including negative integers. |
| Mathlib, `Mathlib/Data/Finset/Card.lean`, line 679 | Finset.exists_subset_card_eq: choose a subset of any size bounded by card; used by transfer in §0.24. |
| Mathlib, `Mathlib/Data/Fintype/EquivFin.lean`, line 142 | Fintype.equivOfCardEq: finite types of equal cardinality are equivalent; extend a subset bijection by one on complements. |
| Lean core v4.37.0-rc1, `Init/Data/Nat/Div/Basic.lean`, lines 241, 310 and 314 | Nat.div_add_mod, Nat.div_mul_le_self and Nat.div_lt_iff_lt_mul; the last requires a positive divisor, as supplied by membership in a positive-width band. |
| Mathlib, `Mathlib/LinearAlgebra/Projection.lean`, lines 652, 658, 699 and 710 | IsIdempotentElem.isCompl, mem_range_iff, range_eq_ker and ker_eq_range are existing linear-map facts. They do not supply the scale-indexed HX category, its elements at every precision, legality or its dimension. Thus §0.23's HX statement is a genuine general interface, not a second declaration of these module theorems. |

The core division and option names are correctly distinguished from Mathlib. Object searches of the pinned libraries found no stock/console/Track/NeedsSampling carrier or the required legality-and-scale HX API. The unrelated private structures called Stage do not supply a stage of this construction. Tau Ceti supplies no declaration used by this design, as its contract says. Readable main-roadmap examples included HallAlgebraOfFiniteAbelianPGroups and LaplacianSpectraAndSpanningTrees; their subjects do not own these constructions.

Ownership searches covered the main tree, board packages and indexed open heads, using idempotents with range/kernel, additive permutation-invariant internal densities, seat dimensions, recipes, clocks, sampling and the veto as objects. ObstructionToMixingPartIII is not a second copy on main. No dropped cited id, revision-only id, conflicting head or competing owner was found in the overlap audit. The scope boundaries distinguish ordinary linear idempotents from the HX statement, other roadmaps' similarly named stocks/rotors from these objects, and the sampling theorem from its application here.

The supplier contracts and every Needs line were read. The current evidence is as follows; “filed” does not mean a final design was available.

| Supplier | Sections resolved and what they supply | Evidence available |
| --- | --- | --- |
| ObstructionToMixing | §§1.1,1.6; 2.8,2.9,2.12(c); 3.13–3.15,3.17–3.18; 4.19–4.22; 5.24,5.26–5.27: stages, cube obstruction, palette, decoder, steps, media and diamonds. In particular §5.26(c), line 816, supplies both cylinder widths, and §5.27(c), line 841, the pass/wipe equivalence. | `packages/ObstructionToMixing/design/README.md`. |
| ObstructionToMixingPartII | §§1.1,1.3–1.4,2.8–2.10,3.13–3.15,4.16–4.21: actions, panels, stock, masks, ready walk, stakes, switches, baskets and retained masks. Filed §§13,15,18 and20 supply the masks, walk, advances and clips used by the repaired citations and seat proof. | Filed text and numbering convention; no current design in the supplied checkout. |
| SimultaneousArithmeticRealization | §§1.1,1.2,1.6: validity, good cells/bricks, target-first tables, Missing/Vote/Square, readiness and pins. Filed §1(a),(c) resolves the earlier strip questions; §2 gives the table conventions. | Filed text and numbering convention; no current design in the supplied checkout. |
| HyperfiniteLengthCategories | §§2.4–2.5,3.6–3.8,4.9–4.11: internal types, transfer, cardinality, testability and legality. §4.10(c), line 429, makes a legal map on a testable type internal. | `packages/HyperfiniteLengthCategories/design/README.md`. |
| HyperfiniteLengthCategoriesPartII | §§1.1–1.2,2.6–2.7,3.8(e),(f),4.12–4.13,5.14: growth, scales, residue, legal extrema, sums, averages, telescoping and scale sequences. §2.6 requires moderation for residue algebra; §§4.12–4.13 give the small-index telescoping actually used. | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; residue at line 883, extrema at line 1031, scale sequences at line 1470. |
| HyperfiniteLengthCategoriesPartIII | §§1.2,2.4,3.9–3.10,3.12–3.14,4.15–4.17,5.18: signatures, HX, subobjects, maps, rank–nullity, inclusions, products and map sums. §2.4, line 191, includes additive pins and closure; §4.17(d), line 654, gives dim Π=Σ dim for legal G-small families; §5.18(c), line 697, gives telescoping of maps. | `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`. |
| ActivationOfProjectedProductsPartII | §4.14(a),(c),(e): activation and the grid-knot facts. | Open pull request 8982 at 63c359e, `TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md`, §4.14, line 486. |
| SamplingFromExpandingNets | §§1.1,1.3–1.7,4.21: clocks, beats, screens, rigs, lasers, menus, Port, Sampling and synchrony. Rig momentum is x≈z+y with tolerance 1/M, matching §5.15 here. | Open pull request 9158 at 095dbb5, `TauCetiRoadmap/SamplingFromExpandingNets/README.md`, §1.4, line 269, and §4.21, line 1203. |
| SamplingFromExpandingNetsPartII | §4.19(b): Sampling for every G,kx,C,c,V, with fastness, Port and bounded dimension inside the property's implication. It chooses the menu before the rig and its column count. | Open pull request 9109 at e04776a, `TauCetiRoadmap/SamplingFromExpandingNetsPartII/README.md`, line 606. |

The original dependency command returned:

```text
candidate: ObstructionToMixingPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNetsPartII (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 801 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no reported UPWARD or CYCLE. These results do not certify the six board suppliers omitted by the section parser. A read-only probe using section signs confirmed that they are not indexed by that resolver; it did not show that their mathematical sections are absent. No tooling or merge-order file was changed.

Overlap check: read SamplingFromExpandingNets (clocks, rigs, lasers, menus, ports and synchrony owned there), SamplingFromExpandingNetsPartII (sampling theorem owned there), GlobalAndLocalRegisters (registers and delivery, no shared owned construction), RestrictionSpacesOfStationsPartVI (its rotor and boat/printing constructions are different objects), and SimultaneousArithmeticRealizationPartIII (reels and live supply, not recipe tables or the veto). This roadmap owns the recipe application, console realization and veto; shared hyperfinite foundations belong to the three HyperfiniteLengthCategories roadmaps. The main-vocabulary and results/headings lists supplied no further candidates.

### Headline acceptance test and downstream use

The Summary's three headlines are the veto (§6.21), block (§6.19(f)) and general seat dimensions (§4.13(d), with the filed length-one clause §4.13(c) retained and proportionality §0.24 behind it). None is statable against the pins using only a few simple native definitions: the required internal/legality/scale and HX carriers, as well as stocks, actions and clocks, are missing. The design now plans to name these omissions in the module docstring and state no substitute theorem. There is no Suggested.lean at this design stage, hence no sorried theorem to probe, no sorry'd data, and no set_option or forbidden import to inspect. The removed plan for elementary Euclidean facts would have been padding; it has not been replaced by another stand-in. Backticked names attributed to existing libraries resolve as library/core names; source declaration names are explicitly marked as source locators rather than proposed declarations of this roadmap.

Elaboration: not available (this lane does not elaborate; say so in the report). No Lean build or #check run was performed. The one-tactic probe is therefore inapplicable to the current design's nonexistent Lean file; the package still has to implement the planned module docstring honestly.

Downstream use: veto/Goal, 9 clauses: Large(L) → §6.20(c); env(L) → §6.20 definition; live stage realizing L and env(L) → §6.20(d); internal fitting stock → ObstructionToMixingPartII filed §10(c), cited as §2.10; every G≥EjS_2 and every kx,C → §6.21(b), HyperfiniteLengthCategoriesPartIII §§1.2,2.4; dim V=1 and ker(id+id)=0 → §4.11 and §6.21(b); activity for every ready table → §6.21(a), ObstructionToMixingPartII filed §1 and SimultaneousArithmeticRealization filed §2(e); fast clock_G and its track → §6.20(b),(e); absence of Port with the quantified sizes and flag inequality → §6.19(f), SamplingFromExpandingNets §1.6 and SamplingFromExpandingNetsPartII §4.19(b). The two filed-only suppliers limit head verification, not the mathematical specificity of these clauses.

Downstream use: block, 6 clauses: console and its three substantive hypotheses → §4.11; track and fast meter → §5.14 and the hypothesis of §6.19(f); Sampling and assumed Port → SamplingFromExpandingNets §§1.6–1.7; one internal recipe good at every step → §5.18(e); Running yields a cube with all fields → §6.19(a)–(e); contradiction → ObstructionToMixing §2.12(c). The use of no 2-torsion in the separated field is explicit, not hidden in the beat construction.

Downstream use: seat dimensions at arbitrary length, 6 clauses: internal stage/stock and its action → §4.13(d), ObstructionToMixingPartII filed §§1,10; injectivity of ready gates → the hypothesis of §4.13(d); masks, seats, stakes, baskets → ObstructionToMixingPartII filed §§13–18, cited at §§3.13–4.18; legal bounded additive invariant roof dimension → §§4.12,4.13(a),(b) and the ready walk of supplier §3.15; proportionality → planned owned §0.24; normalization μ(all)=dim V/2 and density(load m)=stake(m) → §4.13(d)'s route and supplier §4.18. This retains the filed length-one result as a target, rather than turning it into a Check.

### Filed text

All sections below are sections of the filed text of board issue 41708. The renamed variables follow the design's notation table; the source-code line locators have become stable declaration locators, not citations to a different owner. The global status “proved in the collection's Lean development” is retained in the Conventions. The finite recipe machinery has not been substituted for the internal veto.

| Filed section | Design section | Fidelity |
| --- | --- | --- |
| 1 Phase shifts | 1.1 | Reworded; formulas and T1 retained; core arithmetic cited. |
| 2 Recipes and tables | 1.2 | Reworded; Path, target-first table and T1 retained. R03 concerns an added Check. |
| 3 Rotor and recipe operations | 1.3 | Reworded; identities, disjointness and mask owner retained. |
| 4 Square law | 1.4 | Reworded; diamond orientation and T2 retained. |
| 5 Momentum and solos | 1.5 | Reworded; T2 for (a),(b), T1 for (c),(d), with the supplier bounds clarified. |
| 6 Beams and lamps | 2.6 | Reworded; panel clauses and T2 retained. |
| 7 Parade and test gate | 2.7 | Reworded; readiness, automaton and coverage retained. R02 concerns an added Check. |
| 8 Bands and ferries | 3.8 | Reworded; support, inverse and natural-division formulas retained. |
| 9 Amplifier and mural | 3.9 | Reworded; all five clauses and row/column order retained. |
| 10 Intertwining and tails | 3.10 | Reworded; both support equivalences, packing and naturality retained. |
| 11 Consoles | 4.11 | Reworded; action, readiness, dimension and oddness retained. |
| 12 Masks and wiring | 4.12 | Reworded; the five clauses remain, using the added general tool 0.23. |
| 13 Switches and seat sizes | 4.13(a)–(c) | Reworded; the length-one theorem remains. Its route applies 0.24; (d) is an additional generalization. |
| 14 Tracks and waves | 5.14 | Reworded; breadth/period notation distinguishes repeated names; constants unchanged. |
| 15 Rig | 5.15 | Reworded; source, target, tolerance and design-independent shift retained. |
| 16 Laser | 5.16 | Reworded; reader, rate, dimensions and gap99 retained. |
| 17 Harness | 5.17 | Reworded; injection, range, readout and kernel bound retained. |
| 18 Selection/synchronisation | 5.18 | Reworded; quantifiers, gaps, legal selection and synthesis retained. |
| 19 Cube and block | 6.19 | Reworded; the filed loss+gap30 allowance is now explicit, and all cube fields and block retained. |
| 20 Constants and realization | 6.20 | Reworded; period renaming only, exact constants and five clauses retained. |
| 21 Veto | 6.21 | Reworded; all five predicates/claims, universal quantifiers, activity and the supplied sampling theorem retained. |
| 22 Manuscript comparison | 6.22 | Earlier bounds restored; representation hypotheses still incompletely carried: R01. |

Filed text: 22 sections compared; departures: R01.

### Source independence and scope

For the 15 sampled targets and nine further passages I compared the design with its source: the additional passages were the phase convention, solo support, beam normalization, bare table, band arithmetic, laser route, harness route, veto and manuscript comparison. Mathematical formulas, declaration names and necessary short technical phrases coincide; I found no reproduced explanatory passage, source table, figure or exercise list. The manuscript's contents and §12.4.2 are organized around its rank-alternative/vertical-realization construction, not the design's three branches of ready tests, band amplification and console dimensions. OAI26lib is a collection of Lean modules rather than a chaptered exposition. The build graph forces 1 before 2/3, 0 before 4, and their convergence in 5 before 6; the README now explicitly recognizes the independence of 2,3,4. No source-chapter arrangement has been prescribed as a dependency.

Source independence: 24 passages compared with 2 sources; no copied explanatory passage found. Largest share OAI26lib, 23 of 26 target-locator lines (excluding reference entries and conventions). Contents compared with OAI26TSF; OAI26lib has module files rather than a table of contents. The mathematical grouping is independent.

Research link: OpenAI (2026), Geo/Relative.lean, supplies the conditional obstruction used with SAM.sampling in EllipticRank/Production.lean, line 41. OAI26TSF Theorem 12.9 is the manuscript counterpart in its programme toward finite Tate–Shafarevich groups. This connection rests on the opened formal assembly, the manuscript and the README's stated downstream chain.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers published/personal mathematics and importance for the veto, block and seat formula carried by openai/math, Geo/Relative, Assemble and Attic (OpenAI, 2026; unrefereed). The field is mathematics; the lowest interfaces are additive maps, finite sets and ordered fields. The previous decision-based scope assessment is retained.

## Beyond the filed text

The design adds the general idempotent calculus §0.23, the bounded legal proportionality theorem §0.24, arbitrary-length seat dimensions §4.13(d), the polynomial-quotient interpretation of phase shifts, explicit Checks, the branch-order explanation, and the definition and printed-page locators of the manuscript's e_j bounds. Their routes were reviewed as additions, not attributed to the source's specialized theorems. R02 and R03 concern those added Checks. No other filed statement was replaced by a generalization or by a Check.

## Not verifiable

- Final supplier heads for ObstructionToMixingPartII and SimultaneousArithmeticRealization were unavailable. The supplied board index has no package entries; the package directories were also inspected before reaching this conclusion. They contain filed text and target descriptions, but no design README in this checkout, and the roadmap service lists neither as a main/open-head roadmap. Their mathematical filed contracts were read; their final layer-numbered headings cannot be certified here. The repair's claim to have seen an ObstructionToMixingPartII round-2 design cannot be checked against a file not supplied now.
- The design's T2 numerical proof scripts in §§1.4, 1.5 and 2.6 were not executed. Their statements, hypotheses, cited steps and the explicit arithmetic above were inspected; this report does not claim a fresh kernel check of the external formal development or a recomputation of every automated inequality inside those source proofs.
- Elaboration is not available in this lane. There is no package Suggested.lean yet, so no import elaboration, full-type #check or tactic probe was run.
- The sources' licence entries were preserved. The repository LICENSE text itself was not inspected in this round.

Automatic checks set aside as false positives: the resolver's “found nowhere” reports for ObstructionToMixing §1.1, ObstructionToMixingPartII §2.8, SimultaneousArithmeticRealization §1.2, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §2.6 and HyperfiniteLengthCategoriesPartIII §2.4 do not establish missing roadmaps: all have board packages. Four resolve in the design READMEs above; the remaining two have only filed contracts available, as qualified here.

## Source issues

- none

## For the human reviewers

- Beyond the formal source, §§0.23, 0.24 and 4.13(d) are generalizations with explicit routes; Geo/Window and Geo/Attic prove their specialized instances. This is a factual limit of the source evidence, not a new scope flag.
- Licence: `packages/ObstructionToMixingPartIII/sources.toml` records both works as author-page, Apache-2.0 and unrefereed. I preserved those entries and did not inspect the repository LICENSE; no external Lean declaration is copied into a companion file here.
- Supplier order: ObstructionToMixingPartII and SimultaneousArithmeticRealization are not in the supplied order and have no design here. Their filed contracts are prerequisites. The passing gate does not establish their insertion order; this roadmap must follow both.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9dc31b266e6d53cdf6a1029920e82ade1e53cf89", "job": "REV-DESIGN-ObstructionToMixingPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
