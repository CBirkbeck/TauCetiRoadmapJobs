<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46214#issuecomment-8089027557 -->
Review (codex) of d7e412f

Verdict: accepted

**Source independence:** 21 formal-source passages compared, with the manuscript comparisons also reopened, across two sources; no copied prose found. Largest share OAI26lib, 16 of 23 target-level citations; formal module/dependency organization and OAI26TSF §10.2 compared: the layers express the mathematical dependencies rather than the manuscript's contents.

**Research link:** OpenAI (2026), OAI26TSF §§10.2.2–10.2.3, uses deletion and substitution to construct categories of global and local registers in Theorem 10.14. The README routes these residue-price inequalities through Parts IV–V to a delivery, distinguishing the formal inequality from the manuscript's stronger equality.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed openai/math development carrying these definitions and inequalities. The field is mathematics: ordered residues, entropy inequalities and additive tests. The formal declarations supply the headlines and OAI26TSF §10.2 supplies their research connection. Native finite sets and additive groups support the ordinary layer; the HyperfiniteLengthCategories family supplies the internal universe.

**Summary.** Both earlier findings are repaired, and the renewed review found no blocking defect. The design preserves the filed statements and supports its entropy, shift, deletion and substitution headlines with the cited formal statements and supplier interfaces. There are no small corrections or format notes; Lean elaboration is unavailable in this design lane.

## Earlier findings

**F01 (called R01 in the earlier table): repaired.** The Check in §3.11 of `packages/GlobalAndLocalRegistersPartIII/design/README.md`, line 357, now says “For a ready x whose stage has at least one slot” and explicitly adds “A bed with the empty stage has no start to test: it is ready”. This is exactly the distinction made by OAI26lib, Press/Bed.lean, Bed.Ready, lines 28–30, and Bed.stage_late, line 54. A single start 0 becomes Γ, which is not moderate; an empty stage has zero starts before and after the shift, and both readiness predicates are true. The matching plan test also includes nonemptiness and the empty exception. Nothing in the filed statement is narrowed.

**F02 (called R02 in the earlier table): repaired.** The Check in §2.5, line 184, now says “The hypotheses of (a) do not make the centre −Σ_i rate_p(slot i) nonpositive” and restricts its sign conclusion to “the tables p_w of the price reader”. Its explicit countermodel has singleton rates −1,−1 and centre 2, with the local inequality 0 ≤ 2−s₁−s₂ on [−1,1]². The minimum of the right side is 0; at a=−1 the step estimate is |0−2|=2≤2. For price-reader tables, Blanket at clamp 0 gives the zero law at every context and mode; Invariant then gives nonnegative singleton rates and fare(step(−1))≤fare(step(0))=0. These are the clauses of SimultaneousFeasibilityOfPrices §§1.3(b)–(d), 1.7(b), 2.10(b),(d), and GlobalAndLocalRegisters §1.3(a). The matching plan test carries the same distinction.

The revised passages were checked independently, including both new negative controls. The same patterns were sought in the remaining text: §1.4 uses Blanket, §2.8(e) derives nonnegativity at the context itself from e≤2e, and §4.15's nonmoderate-shift counterexample explicitly requires nonzero rate. None repeats either earlier error. No finding was marked not actionable in the repair, and there are no maintainer notes to adjudicate.

## Verified sound

The review covers the 16 target sections and their plan entries, four layers, eight supplier entries, conventions, all four headline families and the 17 filed sections. The plan has no gaps or supplier additions. Unchanged adversarial rows with explicit computed values from round 1 are carried below as permitted for this re-review; the two repaired rows were recomputed, and the seeded targets were read again against the source declarations. This is not a new claim to have rebuilt the external formal development.

The statements use arbitrary inputs and eyes, arbitrary ordinary alphabets, all modes where asserted and small internal families where required. The direction of supply is from frames, table laws, internal types and the oracle to residue prices, then to Parts IV–V. No computational algorithm, copied source passage, machine path, re-planned base roadmap, sorry'd data or option override occurs in the design. There is no Suggested.lean in the design deliverables.

**Source sample.** All 15 requested sample targets were reopened, together with §1.4. The source cache supplies the 17 Press files and the separate LEX/Stitch.lean at commit 25d68c0. The table records their declarations and hypotheses. FP below means OAI26lib, lean/OAI/NumberTheory/EllipticRank/FQ/Press. Source line numbers are those of the cached extraction; manuscript pages are printed pages. No locator was marked unverified, and no new source was needed.

| Target | Source opened and locator | Hypotheses and conclusion verified |
| --- | --- | --- |
| 1.1 Scores and reads | FP/Reads.lean, Reads, On, On.eval_ale, Reads.mod through Reads.sum; lines 17–134 | Boundedness is part of Reads; comparison uses a needed ticket; scaling is moderate; blends require slim measure and moderate mass; sums require small index type. |
| 1.2 Tokens, slots and stages | FP/Context.lean, Tok.Active, Tok.Active.good, Stage.Sound and constructors; lines 50–116 | Activity includes growth, moderate volume and fitting; soundness includes small indices and awake slots. Products have the stated smallness conditions. |
| 1.3 Windows | FP/Window.lean, Window.db, Stage.Sound.pure, size, on; lines 15–60 | A menu supplies Local with error 1/M; soundness supplies good keys, the size bound and a needed menu ticket. |
| 1.4 Rates | FP/Rates.lean, Tok.rate_margin, Slot.Awake.reads, Stage.Sound.rate_reads, rate_prod, rate_pi; lines 17–99 | The window bound does not require the token active; the residue read does. Product and sum identities require sound stages. |
| 2.5 Fares | FP/Fare.lean, private span, Reel.reads_step, Reel.Good.reads, mono; lines 15–109 | span uses Local at c and every real a and mode. Residue steps use moderate a; general fares require soundness, qualification and a moderate clamp. The repaired sign Check distinguishes Local at c from Blanket. |
| 2.6 Records | FP/Record.lean, Reel.Good.prod_on, Record and Record.prod, same, cmp, stitch; lines 32–125 | Products record exact sums after the tiny defect is removed. The comparison with a third record uses the window of the first stage, and permits the third record's other mode. |
| 2.7 Exact reads | FP/Scan.lean, Scan.h, nn, le_rate, scaled, inj, step_like, cool, gap; lines 42–113; OAI26TSF Definition 10.12, p. 278 | Soundness, injectivity and moderation occur where used. Scaling is for nonnegative depths; the gap theorem allows all moderate a ≤ b, including negative a. |
| 2.8 Projections and subadditivity | FP/Project.lean, Project.split; FP/Marginal.lean, Scan.marginal, pair_le, many_le, legal_h, private local_pair/local_many; lines 17–77 and 18–111; OAI26TSF §10.2.3, p. 284 | Projection includes an injection of indices and agreement of coordinates. Marginality equates partitions. The finite one-table inequality uses LocalCore alone; the internal many-read bound requires a small family. |
| 3.9 Variables | FP/Slab.lean, Slab, dawn, Timely, Clamp, prod, pi, late, play; lines 17–137; OAI26TSF Definition 10.15, p. 281 | Decoding has a left-inverse law but need not be additive. The dawn test must be additive at every ports family. The manuscript comparison distinguishes this from its bar data. |
| 3.10 Stitching | FP/Stitch.lean, Slab.ahead, wall_plain, wall, push; lines 18–148; EllipticRank/LEX/Stitch.lean, Test.Stitch.left and carry, lines 74–88 | The negative clamp direction, B ≤ d − H, timeliness and max(K,B) − d ≤ −H match the source. The second test has dry ports in these applications. |
| 3.11 Beds | FP/Bed.lean, Bed.Ready, bounds, Ready.prod, Ready.late, Ready.pi and rate identities; lines 28–100 | Moderation is per start; the uniform bound is obtained from legality. The source's shift theorem assumes moderate d and does not assert a converse for empty stages. |
| 3.12 Links | FP/Sink.lean, Link.Face, Sink, Sink.pre, sink_zero, aspect_price, sink_prod; lines 39–132; OAI26TSF Definition 10.16, p. 281 | Admissibility includes both beds ready, timeliness and the target-rate bound. The manuscript's endpoint and two-sign conditions are explicitly distinguished. |
| 3.13 Flat beds | FP/Mirror.lean, Link.face_proj, sink_pi, Bed.Mirror, Mirror.prod, Mirror.pi, legal_rate'; lines 18–95; OAI26TSF Definition 10.13, p. 279 | Empty and small indexed products are included. Flatness is admissibility of the identity, not general additive closure of admissible links. |
| 4.14 Prices | FP/Song.lean, Song.Good, gross, price, Good.record, reads, mono, nn, gross_prod, price_prod; lines 16–122 | Price subtracts the zero-test gross value. Goodness supplies ready bed, additive qualified test and moderate bound; pull-back does not require admissibility. |
| 4.15 Shifts | FP/Tempo.lean, Song.late, Good.late, gross_late, price_late, tiny; lines 18–69; OAI26TSF law 3, p. 279 | Both starts and reads shift. The moderate inequality in (d) is precisely the intermediate inequality in tiny, before the use of tininess at the end of that proof. |
| 4.16 Deletion and substitution | FP/Shear.lean, Song.triangle, restrict, augment, dpi, tern, Link.tern; lines 23–107; OAI26TSF §10.2.3, pp. 283–284 | Deletion uses good tests and ready inputs; substitution uses admissibility; the ternary substitution requires flat target. The manuscript's stronger equality and addition-of-arrows statement are comparisons, not substituted targets. |

The extra statement §2.8(e) is supported by private local_pair and local_many in Marginal.lean, lines 48–85: the empty-family proof uses two zero tapes, and the successor case uses the joint read of the remaining family. The extra §4.15(d) is the estimate in Tempo.lean, Song.tiny, lines 60–67, before line 68 sets res(d)=0; the preceding step uses only moderateness of d. These are statements extracted from proof steps, not assertions of extra named theorems in the source.

**Adversarial table.** Here ρ and σ denote the actual rates of sound stages. Values such as 2ρ do not assume that a positive-rate stage exists for every input. Ordinary finite examples test the test/coding definitions; they do not replace residue entropy by Shannon entropy. Rows unaffected by the repair retain the earlier round's computed witnesses; the sign and readiness rows record this round's recomputation.

| Statement | Instances tried | Values on the two sides or defining predicates | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions S1–S3 | Moderate x with bound g^n; Γ above every standard power; M ≥ Γ | For every standard k, abs(x)g^k ≤ g^(n+k) < Γ ≤ M; hence res(x/M) = 0. At depth 2A, depth ≤ 2A < J. | Correct; denominators M and g are positive. | None |
| Conventions, twist and ternary sign | Identity on ℤ/3; f=1,g=2,k=4 in ℤ/5 | twist(1,2)=1; reversed sign gives 2. f−g+k=3 and (f−g)−(0−k)=3 mod 5. | Signs agree with §4.16(e). | None |
| 1.1 Reads and comparison | Constant readers 1 and 2; equal constants; constant Γ | Scores 1 and 2; 1 ≤ 2; 1=1. score(Γ)=0 by the total residue convention, but Γ does not read 0 because Γ is not moderate. | The extra bounded/moderate conditions exclude the junk-residue model. | None |
| 1.1 Blends and sums | Counting measure on two readers 1,2; empty family | sum=1+2=3; normalised average would give 3/2. Empty sum=0. | Counting, not normalised averaging. | None |
| 1.2 Sound stages and activity | Empty indices; one awake slot; auxiliary slot; token depth J | Small(0)=true and universal awake condition=true; singleton awake=true; auxiliary awake=false; J ≼ A=false from A ≺ J. | Empty and non-example controls discriminate. | None |
| 1.3 Windows | Empty stage/menu; a context containing an auxiliary | Empty cardinal bounds 0 ≤ M and 0 ≤ M^5; empty-menu ticket gives On=true. Auxiliary key equality is impossible, so Window=false. | Correct. | None |
| 1.4 Rates | Empty stage; active token of volume 0; juxtaposition | Empty rate=Σ∅=0; 0 ≤ rate ≤ res(0)=0 forces rate=0; product rate=ρ+σ, not ρσ. | Correct. | None |
| 2.5 Step theorem | Sound stage, moderate a=−1,0,1,2; err=0 | Residue fares −ρ,0,ρ,2ρ respectively at every mode; exact-error difference=0 on both sides when err=0. | Cold/hot and sign conventions agree. | None |
| 2.5 Repaired sign Check | Table −1 on singleton contexts and 0 elsewhere; c with two slots, err=2 | Rates (−1,−1); centre at a=−1 is 2>0. Local bound min(2−s₁−s₂)=0 on [−1,1]^2. Step estimate 2≤2. | Repaired Check and theorem both hold. | Earlier F02 repaired |
| 2.6 Record products | Two good records with values a,b and reader defect ε, abs(ε)≤1/M; zero second record | res(ε)=0, so product record=a+b; with b=0 it is a+0=a. A nonzero reader defect is allowed. | Exact equality is after residue. | None |
| 2.7 Exact entropy and gap | Injective f at depths −1,0,1,2; constant f; a=−1,b=0 | Injective tap fares 0,0,ρ,2ρ; h(f)=ρ. Constant h=0. Gap sides −ρ≤0. At a=0,b=1: 0≤h−hotFare. | Correct across negative and zero depths. | None |
| 2.8 Projection definition | Two binary slots projected to the second; constant map proposed instead | Projection injection j↦1; reindex(a,b)=(b,a); source cardinal 4=2·2. Constant map fails at (0,1): required coordinate 1, actual 0. | Source/target and injection direction agree. | None |
| 2.8 Marginality and pair bound | Read y on a factor; repeated determining read x=y=z | Unread extra factor gives h(y)=h(y)+0. Repeated read gives h(x)≤2h(x), gap h(x), not equality unless h(x)=0. | Correct, including strictness condition. | None |
| 2.8 Empty family and LocalCore | No determining reads; zero table | x constant; h(x)=0 and Σ∅=0. On zero table every ent=0, so 0≤0 for finite, pair and empty bounds. | LocalCore alone suffices; Invariant is not smuggled in. | None |
| 3.9 Coding and dawn | Binary digits in ℤ/4; starts (0,0),(1,0),(0,1), all 16 ordered pairs | Additive dawn respectively true,true,false. In last case (1,1) and (0,1) have identical high-digit inputs (0,0), but difference high digits 0 and 1. peel(2)=(0,1), while peel(1)+peel(1)=(0,0). | Additivity is a constraint on starts, not on peel alone. | None |
| 3.10 Clamp and walls | One binary slot at −1, H=1; B=2,H=1,d=3; K=2,B=3,H=1,d=4 | ex(−1,id) recoverable=true; ex(1,id)=false. Wall: B=d−H=2. Push: max(K,B)−d=−1=−H. At d=0, unchanged scene and zero cold tape. | Both boundary inequalities and the minus sign are correct. | None |
| 3.11 Readiness | Empty bed shifted by Γ; one-slot ready bed with start 0 shifted by Γ | Empty Ready before=true, after=true, rate before=after=0. One-slot moderation before=true, after=false. | Repaired Check explicitly separates these cases. | Earlier F01 repaired |
| 3.12 Admissibility | Zero link between ready beds; identity as a proposed automatic admissible link | h(mix 0)=h(code_y)=rate(y), equality. Identity requires h(code(b)−code(a))≤rate(x); the universal scan bound gives only ≤2rate(x). | Zero is admitted; the available bound does not make every identity admissible. | None |
| 3.12 Pairs | Two component admissibility bounds h₁≤ρ₁,h₂≤ρ₂ | h(pair mix)≤h₁+h₂≤ρ₁+ρ₂=rate(y₁⊔y₂); zero components give ρ₁+ρ₂ on both sides. | Uses target rates and subadditivity. | None |
| 3.13 Flat products | Empty product; face into flat x | Empty mix entropy=0, target rate=0, ready=true, hence flat=true. For fst into flat x, marginal entropy equals h(mix id_x)≤rate(x). | Empty case agrees with R01's counterexample. | None |
| 4.14 Gross versus price | Ready stage, identity coding, constant start −1; exact identity test at depth 2 | gross=2ρ, gross(0)=−ρ, price=3ρ. Zero test has price=0 even though gross(0)=−ρ. | Subtracting the baseline is essential. | None |
| 4.15 Joint shift | Previous row shifted by d=3 | Starts 2, test depth 5: gross=5ρ, baseline=2ρ, price=3ρ; gross increment=3ρ and price increment=0. | Headline equality passes. | None |
| 4.15 Moderate bound and tiny case | Zero starts, u=ex(0,id), t=ex(1,id), d=1; d=Γ; tiny d | At d=1: ρ≤0+ρ, equality. Substituting Γ would give ρ≤0+0, false if ρ>0. Tiny d has res(d)=0, so correction term=0. | Moderation is essential; tiny result follows. | None |
| 4.16 Deletion | t=0; t=s⊠0 | First case: 0+price(u)=price(0⊠u). Second: price(s)=price(s)+0. | Correct baseline and embedding ι₁(a)=(a,0). | None |
| 4.16 Twist/substitution | f=0; g=k in ternary statement | twist(0)(a,b)=b; twist prices both price(t). t∘0 has price 0≤price(t). f−g+g=f. | Headline directions pass; ternary identity matches the mod-5 calculation. | None |

Further repaired-case computation: for a price-reader table and the zero-start, empty-test block, Blanket gives |p(c,v,0,0)|≤0·M^20=0. Thus p(c,v,0,0)=0 for every c,v. For each singleton, Invariant gives 0≤rate, so −Σ rate≤0; the lower-start step has fare≤0. This uses a global condition absent from Local(p,c,err), and therefore does not invalidate the positive-centre countermodel.

The relevant degenerate cases are empty contexts, trivial groups, zero tests, negative and zero depths, zero error, zero volume, and junk residues of nonmoderate elements. Nonabelian groups are excluded by the stated abelian-group hypothesis; characteristic-p or DVR coefficient substitutions do not satisfy the ordered-residue-field setting. The sign witness twist(id)(1,2)=1 in ℤ/3 distinguishes the opposite sign, which gives 2. For the digit model, (1−1) mod 4=0 and (0−1) mod 4=3 have different high digits despite equal high digits of the two inputs. The negative control therefore tests additivity of dawn, rather than mere invertibility of the coding.

**Pinned-library audit.** The plan pins match lake-manifest.json: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Opened declarations include Mathlib `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean, line 498), `AddCommGroup` (Mathlib/Algebra/Group/Defs.lean, line 111), `AddMonoidHom` (Mathlib/Algebra/Group/Hom/Defs.lean, line 145), and Lean core `Function.LeftInverse` (Init/Data/Function.lean, line 73). An additive homomorphism preserves zero and addition; it does not include timeliness. LeftInverse says peel(code(u))=u; it does not make peel additive.

Tau Ceti's `TauCeti.labelEntropy` in TauCeti/InformationTheory/LabelEntropy.lean, line 87, is a sum of negMulLog of fibre masses for a finite-valued label under a measure. Its injective relabelling theorem is at line 134 and its probability bound at line 265. Those are different objects from residues of arbitrary price-reader tables. The README cites EntropyAndSourceCoding §1.1 for comparison and does not plan these Shannon declarations again. Object searches of the pinned libraries, board packages and the indexed main/open roadmaps found no second provider of beds with additive dawn, their admissibility condition or the residue price inequalities. The generic table and test objects are cited from their owners.

**Supplier and overlap audit.** Cross-roadmap references were resolved at the supplied heads, with the three HyperfiniteLengthCategories design READMEs supplying their planned interfaces. GlobalAndLocalRegisters now resolves at 7c69287; its cited inputs, evaluation rule and reader contracts still have the required content. The following compact audit groups repeated citations of the same interface; no supplier addition is planned.

| Supplier | Sections read | Content consumed |
| --- | --- | --- |
| GlobalAndLocalRegisters, pull request 9167 | Conventions; 1.2, 1.3, 2.5, 2.6; comparisons 3.9–3.10; 5.15 | Qualified tests; Blanket and capped readers; input scales; needed-ticket evaluation; bundle entropy/naming distinction; delivery class. |
| HyperfiniteLengthCategories | 2.4–2.5, 3.6–3.8, 4.9–4.12 | Internal types and maps, transfer, arithmetic, probes, plots and legality. |
| HyperfiniteLengthCategoriesPartII | 1.1–1.2, 2.6–2.7, 3.8, 4.10–4.12 | Moderate/tiny calculus, total residue with junk 0, legality, uniform bounds and residue sums/integrals. |
| HyperfiniteLengthCategoriesPartV | 1.1–1.4 | Worlds/readers, observers and ready, master oracle, bounded linear evaluation and blends. |
| SimultaneousFeasibilityOfPrices, pull request 8975 | 1.1–1.5, 1.7, 1.21, 2.9–2.10; comparisons 5.18–5.19 | Ordinary contexts and tables, tokens, locality, clamps, tickets, Same, tapes and fare laws. LocalCore is at one context; Blanket is global. |
| ActivationOfProjectedProducts, pull request 9034 | 2.3(d) | Stitching on any type at any ports and its closure rules. |
| PressureLawsAndTaggedPackets, pull request 7656 | 1.6 | Reads, determination, Can and test order. |
| PressureLawsAndTaggedPacketsPartIV, pull request 8422 | 1.1, especially (o) | Additive/bounded tests; order calculus; comparison with flow costs. |
| EntropyAndSourceCoding; PressureLawsAndTaggedPacketsPartV | 1.1; 1.2(c) and its entropy-of-independent-labels addition | Shannon comparisons only; not inputs to the price proof. |

For the changed sign Check, the decisive supplier passages are GlobalAndLocalRegisters §1.3(a), line 124 of the displayed head, and SimultaneousFeasibilityOfPrices §1.3(c)–(d), lines 151–153, §1.7(b), line 227, and §2.10(b),(d), lines 313–317. For the changed readiness Check, HyperfiniteLengthCategoriesPartII §1.2(d), lines 710–718, supplies closure of moderate values under differences; §3.8(c), lines 1039–1040, supplies the uniform bound. These hypotheses cover exactly the repaired uses.

The closest-roadmap scopes do not give this part's objects to another owner. SimultaneousFeasibilityOfPricesPartII's inventory and wallet constructions and PartIII's expedition stages are not beds or their prices. The former also carries base table material, but this design imports it from SimultaneousFeasibilityOfPrices and does not duplicate it. There is no same-folder competing head, dropped cited id or second copy of this roadmap in the supplied overlap data. The three closest lists have five names in total; the main and results/heading lists are empty.

Overlap check: read GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, ActivationOfProjectedProducts; frames/readers/inputs belong to GlobalAndLocalRegisters, contexts/tables/tapes to SimultaneousFeasibilityOfPrices, stitching to ActivationOfProjectedProducts; residue scores, beds and their prices belong here. The inventory and expedition stages of Parts II–III are distinct objects.

Dependency check output:

```text
candidate: GlobalAndLocalRegistersPartIII is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 796 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProducts (#9034 at ecc04ee); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against bb0d7dcd590f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The singleton HyperfiniteLengthCategories citations repeat the full supplier name; they do not conceal a list behind a singular opener. No supplier gap or ownerless prerequisite was found.

**Headlines and downstream use.** The four headline families are entropy bounds/subadditivity, shift invariance and the moderate-shift estimate, deletion, and substitution including the ternary form. No Suggested.lean is part of this design, so imports, the one-tactic padding probe and elaborated binder checks have no declarations to test. The package must state the headlines on their actual carriers when available; a Shannon-entropy stand-in would not state these results.

Downstream use: shifts, 6 clauses: input/eye → GlobalAndLocalRegisters §§2.5–2.6 and HyperfiniteLengthCategoriesPartV §1.2; moderate displacement and residue → HyperfiniteLengthCategoriesPartII §§1.2, 2.6; ready bed/rate → §§3.11, 1.4; good test/price → §4.14; simultaneous shift → §§3.9, 4.15(a); equality and bound → §4.15(b),(d).

Downstream use: deletion, 6 clauses: ready x → §3.11; product bed → §3.9; good t,u at one mode → §4.14; embedding a↦(a,0) and second projection → §§3.12, 4.16; moderate bounds with d=max(B+H,0) → §§3.11, 4.14 and HyperfiniteLengthCategoriesPartII §1.2; price inequality → §4.16(a), using §3.10(c) and §4.15(b).

Downstream use: substitution, 7 clauses: input/eye → GlobalAndLocalRegisters §§2.5–2.6; ready ends/additive link → §§3.11–3.12; timeliness/target-rate bound → §3.12(b); entropy and subadditivity → §§2.7–2.8; good test/price → §4.14; direct substitution → §4.16(d); flat target and three admissible maps → §§3.13, 4.16(e). No clause asserts that f−g+k itself is admissible.

**Filed-text fidelity.** The following correspondence compares the filed text of board issue 41568. The repaired Checks were not filed statements. The T1 statuses remain proofs in the named collection; no headline was made conjectural or conditional on a new hypothesis. Supplier-number translations retain their owners.

| Filed text section, board issue 41568 | Design location | Result |
| --- | --- | --- |
| 1 | 1.1 | Reworded; (a)–(d), comparison and blend hypotheses retained. |
| 2 | 1.2 | Reworded; activity, awake and soundness retained. |
| 3 | 1.3 | Reworded; window and ticket conclusion retained. |
| 4 | 1.4 | Reworded; rates and internal sum conditions retained. |
| 5 | 2.5 | Reworded; all-mode local estimate and clamped fares retained. |
| 6 | 2.6 | Reworded; record, product and stitching clauses retained. |
| 7 | 2.7 | Reworded; zero/negative-depth domain and gap retained. |
| 8 | 2.8(a)–(d) | Reworded; projections, marginality, finite-family bound and legality retained. |
| 9 | 3.9 | Reworded; left inverse and additive dawn at all ports retained. |
| 10 | 3.10 | Reworded; four stitching statements and bounds retained. |
| 11 | 3.11 | Reworded; readiness and all product/shift rate identities retained. |
| 12 | 3.12 | Reworded; target-rate admissibility and face/pair laws retained. |
| 13 | 3.13 | Reworded; indexed admissibility, flatness and legality retained. |
| 14 | 4.14 | Reworded; good tests, gross/price subtraction and product laws retained. |
| 15 | 4.15(a)–(c) | Reworded; moderate shift equality and tiny-shift inequality retained. |
| 16 | 4.16(a)–(e) | Reworded; deletion, twist and both substitutions retained. |
| 17 | Relation to the manuscript, items 1–8 | Moved to the closing comparison; all eight distinctions retained. |

Filed text: 17 sections compared; departures: none.

## Beyond the filed text

The design adds the one-table finite subadditivity theorem §2.8(e), the moderate-displacement bound §4.15(d), explicit Checks and convention witnesses, and detailed supplier-number translations and ownership comparisons. Both added theorems are supported by the formal proof passages identified above. The repaired Checks retain the filed step and readiness theorems unchanged.

## Source independence and scope

The sample definitions and signatures were compared with their formal locators; the manuscript comparisons were read at Definitions 10.12, 10.13, 10.15, 10.16 and §10.2.3. Five further prose/proof passages compared were the blend route, the all-mode fare route, the local finite-family proof, the moderate-shift proof and the ternary substitution proof. They restate mathematics in prose rather than reproduce the source's comments or a list of exercises. No source text was copied into the deliverables. No external Lean declaration is reproduced as a roadmap declaration.

The largest source share is OAI26lib: 16 of 23 target-level source citations; the seven manuscript comparisons are secondary. Its file graph and the manuscript's §10.2 organization were compared. The dependency order is forced by rates → fares → records/entropy → admissibility → substitution, with the independent variable-stitching statements supplying the last step. The manuscript's three subsections 10.2.1–10.2.3 do not map one-to-one to these four layers. The earlier comparison of the manuscript contents is retained; the sample and the five additional passages above were reopened this round.

Source independence: 21 formal-source passages compared, with the manuscript comparisons also reopened, across two sources; no copied prose found. Largest share OAI26lib, 16 of 23 target-level citations; formal module/dependency organization and OAI26TSF §10.2 compared: the layers express the mathematical dependencies rather than the manuscript's contents.

Research link: OpenAI (2026), OAI26TSF §§10.2.2–10.2.3, uses deletion and substitution to construct categories of global and local registers in Theorem 10.14. The README routes these residue-price inequalities through Parts IV–V to a delivery, distinguishing the formal inequality from the manuscript's stronger equality.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed openai/math development carrying these definitions and inequalities. The field is mathematics: ordered residues, entropy inequalities and additive tests. The formal declarations supply the headlines and OAI26TSF §10.2 supplies their research connection. Native finite sets and additive groups support the ordinary layer; the HyperfiniteLengthCategories family supplies the internal universe.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; say so in the report). No Lean build, one-tactic elaboration or elaborated-signature probe was run; this is a design review.
- The external formal development was read as text at its recorded commit, not rebuilt. This review does not certify its complete axiom or dependency tree.
- The three ultimate arithmetic results are downstream motivation, not theorems proved by this part or independently verified here.

Automatic checks set aside as false positives: the three unresolved-name leads for HyperfiniteLengthCategories and its Parts II and V resolve to the existing board design READMEs and their cited sections. Neither executed gate reports a defect. All cited source texts needed for the sample were available; no reference request was added. The original README, plan, filed text and manifest entries were left unchanged.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d7e412f7cc8fbdc5597ded9b29b6dedfa222595c", "job": "REV-DESIGN-GlobalAndLocalRegistersPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
