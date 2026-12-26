<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46214#issuecomment-8087863740 -->
Review (codex) of b7ab0a2

Verdict: needs_changes

**Source independence:** 21 passages compared with two sources; no copied prose found; largest share OAI26lib, 16 of 23 target-level source citations. Its module organization and dependency graph were compared, and OAI26TSF's contents and §10.2 were read: the mathematical dependency grouping is independent of the manuscript's contents.

**Research link:** OpenAI (2026), OAI26TSF §§10.2.2–10.2.3, uses test-value deletion and substitution toward Theorem 10.14 on categories of global and local registers. This roadmap's formal price inequalities feed the market/motor and delivery constructions in Parts IV–V; the README distinguishes this route from the manuscript's stronger substitution equality.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed openai/math formal development carrying these definitions and inequalities. The field is mathematics: ordered residues, entropy-type inequalities and additive tests. OAI26lib supplies the headlines; OAI26TSF §10.2 supplies their research connection. Native finite sets and additive groups meet the lowest ordinary layer, with the internal universe supplied by the HyperfiniteLengthCategories family.

1. **F01** (P2) An empty bed remains ready after the shift by Γ.

   The Check in §3.11, line 357 of `packages/GlobalAndLocalRegistersPartIII/design/README.md`, incorrectly excludes an allowed boundary case. Take the empty product bed of §3.13, line 402. Its stage is sound, its rate is the empty sum 0, and the condition that every start is moderate is vacuous. Shifting leaves that stage empty, so both Ready(x) and Ready(late(x, Γ)) are true. This also follows directly from OAI26lib, `EllipticRank/FQ/Press/Bed.lean`, Bed.Ready and Bed.stage_late (extraction lines 28–30 and 52–59): readiness tests the starts individually and does not require an index to exist.

   Add “whose stage is nonempty” after “a ready x” in this Check, and record the empty-stage exception. For the corrected negative control, a one-slot ready bed with start 0 has shifted start Γ, which is not moderate. More generally, if s and s + Γ were both moderate, their difference Γ would be moderate. The empty example still has no starts to test and remains ready. No theorem or filed statement needs narrowing.

2. **F02** (P2) Locality at one context does not force the sum of its singleton rates to be nonnegative.

   The sign Check in §2.5, line 184 of `packages/GlobalAndLocalRegistersPartIII/design/README.md`, calls −Σ_i rate_p(slot i) “a value ≤ 0” under the hypotheses of (a). Those hypotheses do not imply that sign. In `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/README.md` at pull request 8975, §1.1(d), line 66, a table is an arbitrary function on queries and a slot's rate is evaluated on its singleton context. Its §1.3(c)–(d), lines 150–152, imposes LocalCore and the bounded-start estimate only on the specified context c.

   For a concrete table, use one alphabet {0,1}, let p be −1 on every query with exactly one slot and 0 on every other query, and let c have two slots. On c the zero, stitch and scaling laws are respectively 0 = 0, 0 ≤ 0 + 0 and 0 = k·0. With err = 2, the remaining local bound is 0 ≤ 2 − s₁ − s₂ for |s₁|, |s₂| ≤ 1, so Local(p,c,2) holds. The two singleton rates are −1, hence −Σ rate = 2 > 0. At a = −1 the stated theorem correctly gives |0 − 2| = 2 ≤ 2. Even adding Invariant alone does not fix the sign: this table is constant on each context, and reindexings preserve the number of slots.

   Keep the theorem and make the Check say: “At a = −1 the estimate is |fare_p(v,step(−1)) + Σ_i rate_p(slot i)| ≤ err. For the tables p_w of a price reader, the singleton rates are nonnegative by §1.4, so the centre −Σ_i rate_p(slot i) is nonpositive; Invariant and the zero law also give fare_p(v,step(−1)) ≤ 0.” This separates the general calculation from the price-reader special case and passes the table above.

**Summary.** Two Checks assert false statements: an empty bed stays ready after any shift, and the local table hypothesis does not make singleton rates nonnegative. Both have small, local repairs; the headline inequalities and the filed statements survive these counterexamples. The sampled locators, supplier contracts, dependency direction and filed-text correspondence were checked; there are two P2 findings, no small corrections and no format notes.

## Verified sound

The review covered all 16 numbered target sections, their routes and Checks, the conventions, summary, ownership boundaries and all 16 plan entries. The plan has four layers, eight supplier entries and no planned supplier additions. It preserves arbitrary inputs and eyes, arbitrary alphabets for the ordinary results, arbitrary modes where claimed, and small internal families where needed. The material extends GlobalAndLocalRegisters rather than replacing its frames, readers or delivery class. No computational algorithm, route-specific restriction, machine path or instruction embedded in the reviewed design was found. There is no previous review or maintainer note to reconcile.

The two counterexamples above concern added Checks, not a failure of a headline theorem. In particular, the proof of the step bound permits arbitrary real a and does not use singleton nonnegativity; the theorem on shifts asks for a moderate displacement and asserts a sufficient condition for readiness, not its converse.

**Source verification.** All 15 seeded targets were checked, together with §3.10, which supplies the stitchings used by the headlines. No locator was marked unverified. The 17 Press files and `EllipticRank/LEX/Stitch.lean` were read at OAI26lib commit 25d68c071b4859f800ddbe07a3d51f37830104d2 through the sources service. All 18 texts contain closed proofs at the cited theorem locations and no `sorry`, `axiom` or `native_decide` occurrence. This is a textual check of the recorded formal proofs, not a rebuild of that external development.

In the following table, FP means OAI26lib `lean/OAI/NumberTheory/EllipticRank/FQ/Press`. Extraction line numbers identify the particular source text as well as the stable declaration locator; manuscript pages are printed pages.

| Target | Source opened and locator | Hypotheses and conclusion verified |
| --- | --- | --- |
| 1.1 Scores and reads | FP/Reads.lean, Reads, On, On.eval_ale, Reads.mod through Reads.sum; lines 17–134 | Boundedness is part of Reads; comparison uses a needed ticket; scaling is moderate; blends require slim measure and moderate mass; sums require small index type. |
| 1.2 Tokens, slots and stages | FP/Context.lean, Tok.Active, Tok.Active.good, Stage.Sound and constructors; lines 50–116 | Activity includes growth, moderate volume and fitting; soundness includes small indices and awake slots. Products have the stated smallness conditions. |
| 1.3 Windows | FP/Window.lean, Window.db, Stage.Sound.pure, size, on; lines 15–60 | A menu supplies Local with error 1/M; soundness supplies good keys, the size bound and a needed menu ticket. |
| 1.4 Rates | FP/Rates.lean, Tok.rate_margin, Slot.Awake.reads, Stage.Sound.rate_reads, rate_prod, rate_pi; lines 17–99 | The window bound does not require the token active; the residue read does. Product and sum identities require sound stages. |
| 2.5 Fares | FP/Fare.lean, private span, Reel.reads_step, Reel.Good.reads, mono; lines 15–109 | span uses Local at c and every real a and mode. Residue steps use moderate a; general fares require soundness, qualification and a moderate clamp. R02 concerns only the added sign Check. |
| 2.6 Records | FP/Record.lean, Reel.Good.prod_on, Record and Record.prod, same, cmp, stitch; lines 32–125 | Products record exact sums after the tiny defect is removed. The comparison with a third record uses the window of the first stage, and permits the third record's other mode. |
| 2.7 Exact reads | FP/Scan.lean, Scan.h, nn, le_rate, scaled, inj, step_like, cool, gap; lines 42–113; OAI26TSF Definition 10.12, p. 278 | Soundness, injectivity and moderation occur where used. Scaling is for nonnegative depths; the gap theorem allows all moderate a ≤ b, including negative a. |
| 2.8 Projections and subadditivity | FP/Project.lean, Project.split; FP/Marginal.lean, Scan.marginal, pair_le, many_le, legal_h, private local_pair/local_many; lines 17–77 and 18–111; OAI26TSF §10.2.3, p. 284 | Projection includes an injection of indices and agreement of coordinates. Marginality equates partitions. The finite one-table inequality uses LocalCore alone; the internal many-read bound requires a small family. |
| 3.9 Variables | FP/Slab.lean, Slab, dawn, Timely, Clamp, prod, pi, late, play; lines 17–137; OAI26TSF Definition 10.15, p. 281 | Decoding has a left-inverse law but need not be additive. The dawn test must be additive at every ports family. The manuscript comparison distinguishes this from its bar data. |
| 3.10 Stitching | FP/Stitch.lean, Slab.ahead, wall_plain, wall, push; lines 18–148; EllipticRank/LEX/Stitch.lean, Test.Stitch.left and carry, lines 74–88 | The negative clamp direction, B ≤ d − H, timeliness and max(K,B) − d ≤ −H match the source. The second test has dry ports in these applications. |
| 3.11 Beds | FP/Bed.lean, Bed.Ready, bounds, Ready.prod, Ready.late, Ready.pi and rate identities; lines 28–100 | Moderation is per start; the uniform bound is obtained from legality. The source's shift theorem assumes moderate d and does not assert the false converse in R01. |
| 3.12 Links | FP/Sink.lean, Link.Face, Sink, Sink.pre, sink_zero, aspect_price, sink_prod; lines 39–132; OAI26TSF Definition 10.16, p. 281 | Admissibility includes both beds ready, timeliness and the target-rate bound. The manuscript's endpoint and two-sign conditions are explicitly distinguished. |
| 3.13 Flat beds | FP/Mirror.lean, Link.face_proj, sink_pi, Bed.Mirror, Mirror.prod, Mirror.pi, legal_rate'; lines 18–95; OAI26TSF Definition 10.13, p. 279 | Empty and small indexed products are included. Flatness is admissibility of the identity, not general additive closure of admissible links. |
| 4.14 Prices | FP/Song.lean, Song.Good, gross, price, Good.record, reads, mono, nn, gross_prod, price_prod; lines 16–122 | Price subtracts the zero-test gross value. Goodness supplies ready bed, additive qualified test and moderate bound; pull-back does not require admissibility. |
| 4.15 Shifts | FP/Tempo.lean, Song.late, Good.late, gross_late, price_late, tiny; lines 18–69; OAI26TSF law 3, p. 279 | Both starts and reads shift. The moderate inequality in (d) is precisely the intermediate inequality in tiny, before the use of tininess at the end of that proof. |
| 4.16 Deletion and substitution | FP/Shear.lean, Song.triangle, restrict, augment, dpi, tern, Link.tern; lines 23–107; OAI26TSF §10.2.3, pp. 283–284 | Deletion uses good tests and ready inputs; substitution uses admissibility; the ternary substitution requires flat target. The manuscript's stronger equality and addition-of-arrows statement are comparisons, not substituted targets. |

**Adversarial computations.** The following rows retain explicit computed values for the sample, all headlines and both findings. Here ρ denotes the actual nonnegative rate of a sound stage, not an assumed existence theorem for a stage of rate 1. Numerical multiples of ρ are computations in the residue field. Finite digit and projection examples test the ordinary definitions directly; they are not replacements by a Shannon probability model. All theorem clauses were also compared with their source hypotheses and proof routes.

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
| 2.5 Sign Check | R02 table, c with two slots, err=2 | Rates (−1,−1); centre at a=−1 is 2>0. Local bound min(2−s₁−s₂)=0 on [−1,1]^2. Step estimate 2≤2. | Check false; theorem holds. | R02 |
| 2.6 Record products | Two good records with values a,b and reader defect ε, abs(ε)≤1/M; zero second record | res(ε)=0, so product record=a+b; with b=0 it is a+0=a. A nonzero reader defect is allowed. | Exact equality is after residue. | None |
| 2.7 Exact entropy and gap | Injective f at depths −1,0,1,2; constant f; a=−1,b=0 | Injective tap fares 0,0,ρ,2ρ; h(f)=ρ. Constant h=0. Gap sides −ρ≤0. At a=0,b=1: 0≤h−hotFare. | Correct across negative and zero depths. | None |
| 2.8 Projection definition | Two binary slots projected to the second; constant map proposed instead | Projection injection j↦1; reindex(a,b)=(b,a); source cardinal 4=2·2. Constant map fails at (0,1): required coordinate 1, actual 0. | Source/target and injection direction agree. | None |
| 2.8 Marginality and pair bound | Read y on a factor; repeated determining read x=y=z | Unread extra factor gives h(y)=h(y)+0. Repeated read gives h(x)≤2h(x), gap h(x), not equality unless h(x)=0. | Correct, including strictness condition. | None |
| 2.8 Empty family and LocalCore | No determining reads; zero table | x constant; h(x)=0 and Σ∅=0. On zero table every ent=0, so 0≤0 for finite, pair and empty bounds. | LocalCore alone suffices; Invariant is not smuggled in. | None |
| 3.9 Coding and dawn | Binary digits in ℤ/4; starts (0,0),(1,0),(0,1), all 16 ordered pairs | Additive dawn respectively true,true,false. In last case (1,1) and (0,1) have identical high-digit inputs (0,0), but difference high digits 0 and 1. peel(2)=(0,1), while peel(1)+peel(1)=(0,0). | Additivity is a constraint on starts, not on peel alone. | None |
| 3.10 Clamp and walls | One binary slot at −1, H=1; B=2,H=1,d=3; K=2,B=3,H=1,d=4 | ex(−1,id) recoverable=true; ex(1,id)=false. Wall: B=d−H=2. Push: max(K,B)−d=−1=−H. At d=0, unchanged scene and zero cold tape. | Both boundary inequalities and the minus sign are correct. | None |
| 3.11 Readiness | Empty bed shifted by Γ; one-slot ready bed with start 0 shifted by Γ | Empty Ready before=true, after=true, rate before=after=0. One-slot moderation before=true, after=false. | Universal negative Check fails only without nonemptiness. | R01 |
| 3.12 Admissibility | Zero link between ready beds; identity as a proposed automatic admissible link | h(mix 0)=h(code_y)=rate(y), equality. Identity requires h(code(b)−code(a))≤rate(x); the universal scan bound gives only ≤2rate(x). | Zero is admitted; the available bound does not make every identity admissible. | None |
| 3.12 Pairs | Two component admissibility bounds h₁≤ρ₁,h₂≤ρ₂ | h(pair mix)≤h₁+h₂≤ρ₁+ρ₂=rate(y₁⊔y₂); zero components give ρ₁+ρ₂ on both sides. | Uses target rates and subadditivity. | None |
| 3.13 Flat products | Empty product; face into flat x | Empty mix entropy=0, target rate=0, ready=true, hence flat=true. For fst into flat x, marginal entropy equals h(mix id_x)≤rate(x). | Empty case agrees with R01's counterexample. | None |
| 4.14 Gross versus price | Ready stage, identity coding, constant start −1; exact identity test at depth 2 | gross=2ρ, gross(0)=−ρ, price=3ρ. Zero test has price=0 even though gross(0)=−ρ. | Subtracting the baseline is essential. | None |
| 4.15 Joint shift | Previous row shifted by d=3 | Starts 2, test depth 5: gross=5ρ, baseline=2ρ, price=3ρ; gross increment=3ρ and price increment=0. | Headline equality passes. | None |
| 4.15 Moderate bound and tiny case | Zero starts, u=ex(0,id), t=ex(1,id), d=1; d=Γ; tiny d | At d=1: ρ≤0+ρ, equality. Substituting Γ would give ρ≤0+0, false if ρ>0. Tiny d has res(d)=0, so correction term=0. | Moderation is essential; tiny result follows. | None |
| 4.16 Deletion | t=0; t=s⊠0 | First case: 0+price(u)=price(0⊠u). Second: price(s)=price(s)+0. | Correct baseline and embedding ι₁(a)=(a,0). | None |
| 4.16 Twist/substitution | f=0; g=k in ternary statement | twist(0)(a,b)=b; twist prices both price(t). t∘0 has price 0≤price(t). f−g+g=f. | Headline directions pass; ternary identity matches the mod-5 calculation. | None |

The hypotheses intentionally exclude noncommutative groups, infinite ordinary products and arbitrary nonmoderate shifts; no theorem here is about a DVR, a residue characteristic or a general zero ring. Empty index sets, zero volume, trivial groups, zero readers/tests, negative depths, zero error and the total residue's junk value are relevant degenerate cases and were included. No free predicate is used to hide a headline conclusion.

**Pinned libraries and ownership.** The plan pins agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The four named native declarations were opened: `Finset.induction_on` in `Mathlib/Data/Finset/Insert.lean`, line 498; `AddCommGroup` in `Mathlib/Algebra/Group/Defs.lean`, line 111; `AddMonoidHom` in `Mathlib/Algebra/Group/Hom/Defs.lean`, line 145; and `Function.LeftInverse` in pinned Lean `src/lean/Init/Data/Function.lean`, line 73. The last definition requires g(f(x))=x, not an additive decoding. `AddMonoidHom` supplies preservation of zero and addition, not timeliness or admissibility.

Object searches across both pinned libraries, main roadmaps, board packages and the indexed open heads found no second owner of residue prices on beds, their admissibility condition or the four variable stitchings. The library's unrelated structures named Stage are not these contexts. Ordinary entropy is already present: `TauCeti.labelEntropy` in `TauCeti/InformationTheory/LabelEntropy.lean`, line 87, sums over a finite alphabet and a measure. Its `labelEntropy_comp_of_injective` (line 134), `labelEntropy_pair_eq_add` (line 235) and `labelEntropy_restrict_union_add_inter_le` (line 462) concern measure-valued data, with finite-measure and measurability hypotheses where needed. They supply neither the input/eye/residue construction nor LocalCore for an arbitrary table. The README cites EntropyAndSourceCoding §1.1 only as a comparison. The table-level and residue statements therefore are not repetitions of these declarations.

The closest scopes were read at their open heads: GlobalAndLocalRegisters, pull request 9167, §§3.9–3.10 and Scope and ownership (lines 593–608); SimultaneousFeasibilityOfPrices, pull request 8975, §§1.1–1.3, 2.9–2.10, 5.18–5.19 and Scope and ownership; its Part II, pull request 8496, Scope and ownership; its Part III, pull request 8736, Scope and ownership; and ActivationOfProjectedProducts, pull request 9034, §2.3 and Scope and ownership. Their entropy readers, namings with additive decoding, wallet bounds and chart prices have the distinctions stated in this README. The ordinary step bound in §2.5(a) is not the wallet-rate estimate of SimultaneousFeasibilityOfPrices §5.18(c). Its one-context subadditivity is not that roadmap's juxtaposition of available blocks. The board index was read before resolving the HyperfiniteLengthCategories designs locally. EntropyAndSourceCoding and ConvexAnalysisAndDuality on main were also read for library conventions and boundaries. No duplicate of this roadmap on main, removed identifier or conflicting change of this folder was found.

Overlap check: read GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProducts; inputs/readers and bundle namings belong to GlobalAndLocalRegisters, tables/tapes/local laws to SimultaneousFeasibilityOfPrices, generic stitching to ActivationOfProjectedProducts (with the table interface in SimultaneousFeasibilityOfPrices §1.21), and residue prices, beds and their specialized stitchings to this Part III. The inventory, expedition and supply-stage constructions of the two SimultaneousFeasibilityOfPrices Parts are distinct. The other two closest-roadmap lists contain no entries.

**Suppliers and ordering.** All Needs lines, supplier entries and comparison citations were resolved. There are no undeclared gaps or supplier additions. This design consumes the earlier board designs of HyperfiniteLengthCategories and its Parts II and V; their presence is not a claim that they have merged. The following records the interfaces actually opened; ranges enumerate the section families rather than introducing new contracts.

| Supplier | Sections resolved | What covers the use |
| --- | --- | --- |
| GlobalAndLocalRegisters, pull request 9167, head 53ac7d2 | Conventions; 1.2–1.3; 2.5–2.6 | Eyes, qualification, Blanket/Cap, inputs, needed tickets and comparison of bounded evaluations. The zero-table law and existential world for a needed ticket prevent a vacuous On(false). |
| HyperfiniteLengthCategories, board design | 2.4–2.5; 3.6–3.8; 4.9–4.12 | Internal types and maps, transfer, internal arithmetic and finite indices, plots, legality and packing. The generalized directed-stage-system statements include the collection's universe used here. |
| HyperfiniteLengthCategoriesPartII, board design | 1.1–1.2; 2.6–2.7; 3.8(c); 4.10–4.12 | Growth relations, moderate/tiny calculus, ordered residue and its total convention, small types, uniform bound on legal moderate families, slim integrals and residue sums. In particular §3.8(c) covers the bound used for a ready bed. |
| HyperfiniteLengthCategoriesPartV, board design | 1.1(b); 1.2(a),(d); 1.3(d); 1.4 | Internal readers, observers/fullness and master oracle, legal linear evaluation and the slim-blend identity. |
| SimultaneousFeasibilityOfPrices, pull request 8975, head a3ca37f | 1.1–1.5; 1.7; 1.21; 2.9–2.10 | Contexts, tables, tokens, local and invariant laws, menu/joint tickets, stitching, Same and fare calculus. LocalCore is distinct from Invariant, as R02 requires. |
| ActivationOfProjectedProducts, pull request 9034, head ecc04ee | 2.3(d) | Generic stitching generators and closure under enlargement, pull-back, shift and sum. Only this calculus is used, not the kit price inequality with its extra hypotheses. |
| PressureLawsAndTaggedPackets, pull request 7656, head 4300cfd | 1.6 | Reads, exact determination, Can, test order, shifts and pull-backs, including the direction “depth at least d”. |
| PressureLawsAndTaggedPacketsPartIV, pull request 8422, head 9924448 | 1.1, especially (o) | Additive/bounded tests, exact identities, constant pull-backs, shift and sum rules. Clauses (e)–(f) are comparisons only. |

The additional comparison in §4.16 was resolved to EntropyAndSourceCoding §1.4, “Entropy of products of independent labels in groups”, as added by PressureLawsAndTaggedPacketsPartV, pull request 8425, and to that Part's §1.2(c). In the first inequality put its X=−Y, Z=f(X), W=0 and homomorphism ψ; in the second put B=0 and its X=−f(X). These give exactly the two displayed Shannon comparisons. They are not prerequisites for residue-price substitution. GlobalAndLocalRegisters §§3.9–3.10 and SimultaneousFeasibilityOfPrices §§5.18–5.19 likewise resolve as comparisons, not repeated targets.

Dependency check output:

```text
candidate: GlobalAndLocalRegistersPartIII is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 791 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProducts (#9034 at ecc04ee); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against e7d1205e7b65 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There are no UPWARD or CYCLE lines. Absence from the order at this stage is handled by the candidate placement, not reported as a defect. Singleton citations of the HyperfiniteLengthCategories sections repeat the full supplier name; they do not form an ambiguous list following one singular section sign.

**Headline and downstream-use checks.** The four headline families in the Summary are entropy bounds/subadditivity, joint-shift invariance and its estimate, deletion, and substitution including the ternary form. This is a design, with no `Suggested.lean` among its deliverables. Thus there are no declarations to probe for padding, no imports to validate and no data bodies containing `sorry`. The future signatures must use the real Input, eye, stage, table, test and bed interfaces; a theorem about arbitrary functions or a Shannon stand-in would not express these headlines. The ordinary one-table bound will be statable after the table/test interface is supplied; the residue headlines additionally require the internal universe, oracle and residue field. Those are planned supplier constructions, not native carriers established by the pinned entropy declarations.

The three downstream statements below were chosen from the Summary and the Part IV consumer entry. The internal entropy and good-test predicates used in them are provided, not arbitrary assumptions containing the conclusions.

Downstream use: joint-shift invariance and moderate-shift estimate, 6 clauses: input and eye → GlobalAndLocalRegisters §§2.5–2.6 and HyperfiniteLengthCategoriesPartV §1.2; ordered residue and moderate displacement → HyperfiniteLengthCategoriesPartII §§1.2, 2.6; ready bed and rate → §§3.11, 1.4; good test and price → §4.14; simultaneous shift of starts and tests → §§3.9, 4.15(a); equality and nonnegative-displacement inequality → §4.15(b),(d).

Downstream use: deletion inequality, 6 clauses: ready x → §3.11; beds x⊔y and good t,u at the same mode → §§3.9, 4.14; ι₁(a)=(a,0) and snd → §§3.12, 4.16; price and product baseline → §4.14; bounded good tests and moderate clamp permitting d=max(B+H,0) → §§4.14, 3.11 and HyperfiniteLengthCategoriesPartII §1.2; price(t∘ι₁)+price(u)≤price(t+u∘snd) → §4.16(a), using §§3.10(c), 4.15(b).

Downstream use: substitution and ternary substitution, 7 clauses: input/eye → GlobalAndLocalRegisters §§2.5–2.6; ready beds and additive links → §§3.11–3.12; timeliness and h(mix f)≤rate(y) → §3.12(b); entropy/marginality/subadditivity → §§2.7–2.8; good target test and price → §4.14; price(t∘f)≤price(t) → §4.16(d), using §3.10(d); flat target and three admissible f,g,k → §§3.13, 4.16(e), with no claim that f−g+k itself is admissible.

**Filed correspondence.** All 17 numbered sections of the filed text, board issue 41568, were compared clause by clause, including their statuses and ownership citations. The design's minor section number retains the filed number. The supplier-number translation in Conventions follows the same owners; it does not replace them with similar material elsewhere. The filed source line ranges are replaced by declaration names at the same source locations. T1 remains “proved in the collection's Lean development”; the design does not downgrade it to a conjecture or a merely asserted result.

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

**Beyond the filed text.** The substantive additions are §2.8(e), finite subadditivity at one table under LocalCore, and §4.15(d), the moderate-displacement estimate preceding the tiny case. Both were checked inside the cited formal proofs. The design adds explicit witnesses and Checks, ownership comparisons and supplier-number translations. R01 and R02 concern two of these added Checks; neither repairs a departure from the filed text. The Summary carries the filed three end goals through Parts IV and V, without claiming to prove them here.

**Wording, arrangement and scope.** The 16 target passages were compared against their formal locators, and the seven manuscript comparisons against the cited definitions/laws. Five further passages were compared: S1, the two rules R1/R2, the blend route of §1.1(d), and the ternary route of §4.16(e). No non-mathematical source sentence or copied example list was found. There is no Lean declaration copied into the deliverable. The words shared with code definitions chiefly name the mathematical data and formulas.

The formal source has files and an import graph, not a chapter table of contents. Its Press module organization was compared with all four layers: the four layers group the constructions by the residue, entropy, variable and price interfaces. Dependencies force rates before fare, fare before records/entropy, entropy before admissibility, and admissibility and shifts before substitution. In particular §§2.5, 2.7, 2.8, 3.12, 3.13 and 4.16 supply this chain; §3.10 supplies the independent ordinary stitching inputs for Layer 4. The manuscript's contents, printed p. 15, put the whole subject inside §10, between the height constructions and sampling; its §§10.2.1–10.2.3 are not the four roadmap layers. No source-chapter reorganization is required.

Source independence: 21 passages compared with two sources; no copied prose found; largest share OAI26lib, 16 of 23 target-level source citations. Its module organization and dependency graph were compared, and OAI26TSF's contents and §10.2 were read: the mathematical dependency grouping is independent of the manuscript's contents.

Research link: OpenAI (2026), OAI26TSF §§10.2.2–10.2.3, uses test-value deletion and substitution toward Theorem 10.14 on categories of global and local registers. This roadmap's formal price inequalities feed the market/motor and delivery constructions in Parts IV–V; the README distinguishes this route from the manuscript's stronger substitution equality.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed openai/math formal development carrying these definitions and inequalities. The field is mathematics: ordered residues, entropy-type inequalities and additive tests. OAI26lib supplies the headlines; OAI26TSF §10.2 supplies their research connection. Native finite sets and additive groups meet the lowest ordinary layer, with the internal universe supplied by the HyperfiniteLengthCategories family.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; say so in the report). No Lean build or one-tactic elaboration was run. No `Suggested.lean` is a deliverable of this design review.
- The external OAI26lib development was inspected at the named commit, not rebuilt; the check of closed proof terms does not certify its entire dependency tree. The design's filed formal-proof status has been preserved.
- The three ultimate arithmetic statements are motivation and downstream consumers, not theorems proved by this part or verified by this review.

Automatic checks set aside as false positives: the unresolved-name leads for HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV are resolved by their existing board design READMEs, whose cited sections were opened. Neither executed dependency gate reports a defect.

All cited source texts were readable from the authors' recorded repository. There are no outstanding reference requests. The original README, plan, filed text and source-manifest entries were preserved.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b7ab0a2901f8d86385865568d677dbc703807593", "job": "REV-DESIGN-GlobalAndLocalRegistersPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
