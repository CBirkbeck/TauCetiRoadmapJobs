<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46209#issuecomment-8087723672 -->
Review (codex) of 4195d2e

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The field is mathematics. The formal forge constructions in OpenAI's 2026 openai/math repository fall under maintainers' decision 1 despite their unrefereed venue. The additional headline 3.10(d), arbitrary-measure averaging of markets, is explicitly absent from that formal source; no refereed source for it is cited or found in the supplied source set. Whether this added headline is covered requires human review. Its route is ordinary positive-linear averaging, but that does not establish the specified publication criterion.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 2 sources (the 15 sampled sections, the five other numbered sections, and the manuscript comparison); no copied prose passage identified. OAI26lib has the largest share: 20 of 21 target/comparison locator blocks, counting each block once. Its Forge module sequence and the manuscript's §§10.2.1–10.2.3 were compared with the design: the layer chain is forced by 1.1→2.3→3.10→4.11→5.15→6.18, with 5.16 needed by 6.20. No source-chapter layer names or independent expository sequence were found. The source code has a module dependency graph rather than a book table of contents; the design groups 24 modules into six mathematical layers.

**Research link:** The README connects the forge to the delivery used by OpenAI (2026) in arithmetic assemblies. OAI26lib FQ/Finish.lean constructs that delivery and Ambient/Perform.lean consumes it. OAI26TSF Theorem 10.14 and Definition 10.18 connect length categories and projected observations to the manuscript's Tate–Shafarevich finiteness programme.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Six indispensable supplier contracts have no available supplying sections.

   An implementer cannot obtain the alphabet, beds, price inequalities, residue integration or length-category model needed to state and prove the headline results. In `packages/GlobalAndLocalRegistersPartIV/design/README.md`, the contracts at lines 694–734 cite GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII, HyperfiniteLengthCategories and its Parts II, III and V as suppliers. For example, 2.5(c) uses Part III §4.16(d) for the inequality after substitution (line 196), and 4.11(a) uses Part II §5.14 for the model (line 366). None of those six roadmaps has a README on main or at an indexed open content pull-request head; none has an entry in the supplied board-package index or a readable package here. The HyperfiniteLengthCategories names occur in `merge-order/ORDER.txt`, but an order entry supplies no statement. In `design/plan.json`, lines 1153 and 1171 explicitly describe the two register suppliers as having no roadmap text, while line 1263 declares an empty `gaps` list. The source's `Forge/Charge.lean`, `Free.max`, really uses `Song.dpi`; its existence in OAI26lib does not supply a Tau Ceti roadmap contract.

   Resolve these imports to actual earlier supplier sections, preserving the filed ownership and statements. If an available owner lacks a needed statement, plan that addition in `gaps` and identify it in the corresponding supplier contract; do not write supplier units during this design review. If these suppliers are being prepared separately, their readable designs and a valid supply order must be available before this design can be accepted. Rechecking the two examples above must locate the substitution theorem and model construction, with their hypotheses; merely changing the numbering or retaining their names in the merge order will not repair the defect. The same check is needed for transfer, legality, residue integration, leakage and reader evaluation in the four HyperfiniteLengthCategories contracts.

**Summary.** Possibly out of scope: the added averaged-market headline has neither a located formal declaration nor a refereed source. The design needs changes because six indispensable suppliers have no available roadmap text at the permitted heads, and no planned additions cover their contracts. The sampled formal statements agree with the source declarations inspected; the arithmetic and structural checks below found no counterexample. There is one blocking finding, no small corrections and no format notes.

## Beyond the filed text

The substantial additional target is 3.10(d), averaging any jointly legal family of markets by an internal measure of moderate mass, with the analogous motor statement. The plan includes it as `market_average`. Additional material consists of the negative controls and worked Checks, explicit native-library contracts, the translation of supplier numbering, vocabulary disambiguation and fuller proof routes. The filed lab constructions remain targets alongside the generalisation.

## Verified sound

The review read all 20 numbered design sections and the manuscript comparison, their routes and Checks, and compared all 21 numbered sections of the filed text. No previous review or maintainer note was supplied. This is a design, not a package: no `Suggested.lean` is among its deliverables. Elaboration: **not available (this lane does not elaborate)**. Consequently no passing build, elaborated binder audit or one-tactic probe is claimed. There are no sorried Lean targets here to probe and no roadmap-owned backticked declaration catalogue to reconcile. The four headline groups are free maximum (2.5), markets and motors (3.10, including the added average), scene length and uniqueness (5.16), and smelting (6.20). Their statement carriers depend on the missing suppliers in R01; no stand-in Lean statements should be substituted for them.

The source sample was checked as text, not by executing or building the downloaded Lean. All 24 Forge files were obtained from the authors' repository at commit 25d68c0 through the sources service. The transient failure for Picture.lean cleared on retry. The source files contain proof terms for the cited declarations; this observation does not certify their transitive axiom dependencies or their build against the project's pins. Source `set_option` commands were read as data and were not introduced into roadmap files.

| sampled target | source locator opened | hypotheses and conclusion checked |
| --- | --- | --- |
| 1.2 | OAI26lib Forge/Render.lean, Assign, inner_outer, render_pre, render_map, render_post, render_cut, render_peek; Panel.lean, panel_le, panel_union, panel_load, panel_move | Additive assignments on the variable group; support agreement; syntactic panel union gives equivalent tests, not equality of multisets. |
| 2.3 | Forge/Stock.lean, stock, layout, route_faithful | Source tags require active shape and flatness at every eye and moderate time; pools are whole; faithfulness uses a small index and legal register family. |
| 2.4 | Forge/Firing.lean, gap_cases, good_panel, Ok, Free | Ready bed and admissible guard for goodness; freeness includes flatness, admissibility and lifts of every admissible firing. |
| 2.5 | Forge/Rack.lean, free_rack; Charge.lean, Free.max, Free.charge_eq, compare | Fitting footprint, admissible competing firing and guard, containment of roots. The source inequality has the stated direction. |
| 3.6 | Forge/Slide.lean, like, Ok.stepIn, Ok.stepOut, move | Readiness, equal target stages, marginality and timeliness implication; move requires moderate delay, not positive delay. |
| 3.7 | Forge/Exchange.lean, tern_le, Ok.cross, shear_plus, shear_minus | Three admissible firings; cross and shear inequalities require nonnegative moderate delay. Neither shear theorem assumes apart sockets. |
| 3.9 | Forge/Method.lean, rain, ModMass instance, Method.apply, mono, add, sub, reads, Lab | Weights are nonnegative; legality is required for order and linearity; the all method integrates only the hot modes. |
| 3.10 | Forge/Motor.lean, Firing.close, Lab.market, Lab.motor | Tiny displacement in close; all market fields and the wire field are supplied for every lab. Arbitrary-measure averaging is an additional target, not a declaration in this file. |
| 4.11 | Forge/Plan.lean, Plan.pre, Lab.present, zone_map through zone_nil, planPi | Testable index for presentation; small index and legal families for products; pull uses the negative move followed by the stated kernel construction. |
| 4.12 | Forge/Collect.lean, length_reads, integrate, integrate_leak, ambient_le, ambient_eq | Same eye under integration; local inequalities at every place imply the ambient inequality, without claiming the converse. |
| 5.13 | Forge/Roots.lean, Free.down, Free.outside, Free.stitch | Restriction to a smaller footprint; renamed footprint for outside; apartness in stitch. |
| 5.16 | Forge/Unique.lean, Depicts.reads, Shows, Shows.sup, Shows.eq | One fixed eye and mode; the same scene shows both zones; proof compares joins, not just the original dimensions. OAI26TSF Definition 10.18, printed p. 282, is correctly labelled a counterpart. |
| 5.17 | Forge/Spark.lean, free_coal, good_single, sparks_knows | Open key, both guards admissible and rooted in that key; comparison after pullback by the naming code. |
| 6.18 | Forge/Batch.lean, hear_eye, hear_line, hear_mold, depicts_single, depicts_lost | Singing, root containment and equivalent glass test; lost uses a tick; the hot depth is D minus the delay. |
| 6.19 | Forge/Parcel.lean, label, ties, represent; Split.lean, active_src, active_test, ready_load, depicts | Enumerated finite products before transfer; plan admissibility and fitting footprint after transfer; cold depiction holds at every eye. |

The other five sections were also compared with Letters.lean, Join.lean, Mold.lean/MoldPair.lean, Picture.lean and Smelt.lean. In particular Smelt.lean, plus_inf and plus_pre retain knowledge at **every** precision, and molten_pre takes a tick with the nonnegativity needed by validity of waiting. The manuscript's Theorem 10.14 is on printed p. 280; Definitions 10.18 and 10.19 are on p. 282. Its four test-value laws occur on pp. 278–279, deleting an input and substitution on p. 283, and positive primitive formulas and their dimension on pp. 284–285. These page numbers were checked against running page numbers, not inferred from extraction positions.

The following are computed checks, not proofs of the universal statements. Formal expressions below retain their stated admissibility assumptions; a dimension example is a test of the lattice calculation, not an assertion that every abstract subspace is realised by an input.

| statement | instances tried | computed left side | computed right side | result; change |
| --- | --- | --- | --- | --- |
| 1.1 readings and shift | cold, e = 2; hot, D = 2, d = 1, sensor ex(0,id) | cold ex(1,fst); hot ex(3,snd) | cold shift by 0 is ex(1,fst); hot bound 2 + 1 = 3 | consistent; none |
| 1.2 inner/outer and peek | injection i(n)=n+1; p supported at store 0; x at store 1 | inner(outer p)=p; outer(inner p)(0)=0; peek rendering amp(c) | p(0)=id; wrong inner rendering at x is p(2)=0 | distinguishes direction; none |
| 1.2 union | g=h={c}, probe(c) one read | panel(g∪h) has 1 read | panel(g)+panel(h) has 2 equal reads; both impose the same determination condition | equivalence, not literal equality; none |
| 2.3 faithfulness | empty index; two coordinates | coefficient to zero target (0,0); coordinates of v=(a,b) are a,b | vanishing coordinates force a=b=0, hence v=0 | consistent; none |
| 2.4 gap and panel | d=−3; empty guard | hot gap −3, cold gap 0; empty panel 0 | absolute bound 3; empty bound 0 | sign hypothesis necessary; none |
| 2.5 free maximum | empty guard; zero firing on ready bed | price(empty panel)=0; price(zero-firing panel)=0 | charge(empty)=0; general charge c≥0 | 0=0 and 0≤c; none |
| 2.5 rack lift | s={j}, q(j)=f | pre(rack,f)(j)=id∘f=f | q(j)=f | lift agrees on s; none |
| 3.6 moving sockets | cold, d=−3; g empty | gap=0, late(x,0)=x; charge(move empty)=0 | unchanged bed x; charge(empty)=0 | negative delay allowed; none |
| 3.7 shear | f=i, d=0, x supported on range i | minus expression x−x=0; plus expression x+x=2x | charge(minus)=0≤c; additive determination bounds plus by original test | apartness unnecessary here; none |
| 3.8 separation | repeat one guard of symbolic charge c>0 | charge(g∪g)=c | charge(g)+charge(g)=2c | fails without complementary support, as stated; none |
| 3.9 modes and mass | H=2,n=0; two weights 1/2; φ=3 | mode bound 1+1=2; weighted value 3/2+3/2=3 | H^(n+1)=2; mass·3=1·3=3 | consistent; unweighted value would be 6 |
| 3.9 cold exclusion | φ(cold)=1, φ(hot i)=0 | apply(all,φ)=0 | apply(single(cold),φ)=1 | methods differ; none |
| 3.10 market average | zero measure; weights 1/2,1/2 and market-law sides A_v≤B_v | zero measure gives cost 0; average left (A_1+A_2)/2 | zero on every law side; average right (B_1+B_2)/2 | inequalities preserved by positive linear combination; general residue integration still needs R01 |
| 4.11 pre and nil | tick 0; E=nil | U∩(V+0)=U∩V; dim(nil)=0−0=0 | pull(U,0,V)=U∩V; dim bottom=0 | signs agree; none |
| 4.12 integration | constant local length 3, weights 1/2,1/2; U=0,V a line | integral 3; leak(0,V)=0 | total mass·3=3; reverse leak(V,0)=1 | weights and direction agree; none |
| 5.13 stitch | stores even/odd, p(j)(a)=a, q(k)(b)=b | stitch at relocated j on (a,b) is a; at relocated k is b | requested independent coordinates a,b | with coincident sockets second value is a instead of b; apartness matters |
| 5.14 printOut and kernel | pair of readings (0,1); kernel by zero map | cold output 0, hot output 1; stamped test T+ex(hurdle,0) | outputs 0,1; stamped test equivalent to T | correct channel and trivial kernel constraint; none |
| 5.15 depiction | nil and empty rack | footprint ∅; shoot output 0 and test 0 | nil=(empty guard,0); its scene invoice reads 0 | consistent; none |
| 5.16 uniqueness | U=span(e₁), W=span(e₂) in K² | dim U=dim W=1; dim(U+W)=2 | dim(W+W)=1 | equality of lengths alone insufficient; join argument excludes the wrong model |
| 5.17 spark | two keys j≠k, value 1 at j; empty target guard | spark(j)(1)=1, spark(k)(1)=0; target panel 0 | id(1)=1, zero(1)=0; 0≤panel(g) | support and empty knowledge correct; none |
| 6.18 naming and lost | Z/2 named in Z by representatives 0,1; D=2,d=1 | cast(code 1)=1; code(1+1)=0; lost depth hot 1, cold 1 | label 1; code(1)+code(1)=2; D−d=1, hurdle(cold)=1 | code need not be additive; none |
| 6.19 parcels | two repeated coordinate reads e; empty footprint | tuple (e,e) and duplicate test; empty probe/read 0 | e determines (e,e) and first projection recovers e; empty product maps 0 | both determination directions; none |
| 6.20 smelting | t=0; u=0; tick 0 | molten(0)=U; molten(t+0)=V; wait(t,0)=t | U; V∩U=V because V≤U; pull(U,0,V)=U∩V=V | compatible with all three laws; none |

Native declarations opened at the pins: `Mathlib/Data/DFinsupp/Defs.lean`, single at line 447 and DFinsupp.induction at line 734; `Mathlib/Data/DFinsupp/BigOperators.lean`, sumAddHom at line 275 and sumAddHom_single at line 286; `Mathlib/Algebra/Module/Pi.lean`, LinearMap.pi at line 88 and LinearMap.proj at line 116; `Mathlib/Algebra/Group/Prod.lean`, additive prod and prodMap generated by the to_additive declarations at lines 405–408 and 442–443; `Mathlib/Algebra/Group/Hom/Defs.lean`, AddMonoidHom at line 145; `Mathlib/Algebra/Notation/Pi/Basic.lean`, Pi.single generated from mulSingle at line 33. These provide additive maps, support sums and coordinate operations, not internal universes, admissibility, market models or reader evaluation. Searches of the pinned Tau Ceti and of main/open roadmaps for free-rack, scene-uniqueness and molten-zone objects found no second owner of those constructions. There is no second copy of this roadmap on main.

The available direct suppliers were read at their open heads: GlobalAndLocalRegisters (pull request 9167, 53ac7d2), PressureLawsAndTaggedPackets (7656, 4300cfd), PressureLawsAndTaggedPacketsPartIV (8422, 9924448), SimultaneousFeasibilityOfPrices (8975, a3ca37f), and RestrictionSpacesOfStations (9131, 6d21986). Their resolved contracts respectively provide inputs and registers (§§1.2, 1.3, 2.5, 3.7–3.10), tests (§1.6), the order calculus (§1.1(o)), shapes/blocks/reindexing/weights (§§1.1, 1.3, 1.4, 1.6, 1.7, 2.9), and rolling actions (§2.8). Their dependence on the unavailable foundational family is not an independent proof of those foundations. The comparisons with EntropyAndSourceCoding §1.1 and ProbabilisticAndMetricNumberTheory §5.1a concern entropy laws, not imported market models.

Overlap check: read GlobalAndLocalRegisters, RestrictionSpacesOfStations, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, ActivationOfProjectedProducts; inputs/registers/namings belong to GlobalAndLocalRegisters, rolling actions to RestrictionSpacesOfStations, common shapes and blocks to SimultaneousFeasibilityOfPrices, common tests to PressureLawsAndTaggedPackets. The expedition stages and production panels of the two feasibility Parts and the trace prices of ActivationOfProjectedProducts are different objects from beds, guard panels and lab costs here. No competing owner of this forge was found; the main-vocabulary and results/heading lists contained no further roadmap.

Dependency check output:

```text
candidate: GlobalAndLocalRegistersPartIV is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 792 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStations (#9131 at 6d21986)
sections: 0 finding(s) against e7d1205e7b65 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE was reported. These outputs do not resolve R01: the section output lists only five available suppliers, and the README explicitly distributes the other prerequisites into its Dependencies paragraphs (line 34). No tool was changed and no false-positive output was set aside.

Downstream use: markets and motors for every input, 5 clauses: input → GlobalAndLocalRegisters §2.5; stock/layout → 2.3; charge and its maximum → 2.5; market laws → 3.6–3.10(b); wiring → 3.10(c). The definitions of the receiving market and motor types require GlobalAndLocalRegistersPartII §2.4, unresolved in R01.

Downstream use: a scene reads a length and determines its zone, 5 clauses: plan/model → 4.11; length → 4.12; depiction → 5.15; invoice equality → 5.16(a); uniqueness → 5.16(b)–(c), through joins and vanishing leakage. The length-category and reader inputs are exactly the missing contracts in R01, not additional unstated hypotheses.

Downstream use: smelting for a singing batch, 6 clauses: batch/naming → 6.18 and GlobalAndLocalRegisters §3.10; singing → 6.18(b); valid command → GlobalAndLocalRegisters §3.10; smelt and charm → 6.20(b); containment and meet → 6.20(c); wait/pull → 6.20(a),(c) and RestrictionSpacesOfStations §2.8. The model/knowledge interfaces require Part II as recorded in R01. OAI26lib FQ/Kiln/Pane.lean, C, H, Batch.plan, Batch.shows and Batch.zone_rawPlan explicitly consume these constructions; FQ/Finish.lean, FQ.delivery constructs the delivery, and Ambient/Perform.lean, perform takes a delivery argument.

Filed text: 21 sections compared; departures: none.

The comparison is with the filed text of board issue 41569: §§1–2 map to 1.1–1.2, §§3–5 to 2.3–2.5, §§6–10 to 3.6–3.10, §§11–12 to 4.11–4.12, §§13–17 to 5.13–5.17, §§18–20 to 6.18–6.20, and §21 to Relation to the manuscript. All are reworded with clause letters and T1/construction statuses retained. Source locators are converted from file line numbers to declaration names. The added averaging clause does not replace the filed construction. Supplier-name translations retain the filed intended owners; their unavailability is R01, not a claimed departure from the filing.

Source independence: 21 passages compared with 2 sources (the 15 sampled sections, the five other numbered sections, and the manuscript comparison); no copied prose passage identified. OAI26lib has the largest share: 20 of 21 target/comparison locator blocks, counting each block once. Its Forge module sequence and the manuscript's §§10.2.1–10.2.3 were compared with the design: the layer chain is forced by 1.1→2.3→3.10→4.11→5.15→6.18, with 5.16 needed by 6.20. No source-chapter layer names or independent expository sequence were found. The source code has a module dependency graph rather than a book table of contents; the design groups 24 modules into six mathematical layers.

Research link: The README connects the forge to the delivery used by OpenAI (2026) in arithmetic assemblies. OAI26lib FQ/Finish.lean constructs that delivery and Ambient/Perform.lean consumes it. OAI26TSF Theorem 10.14 and Definition 10.18 connect length categories and projected observations to the manuscript's Tate–Shafarevich finiteness programme.

Scope: POSSIBLY OUT OF SCOPE — The field is mathematics. The formal forge constructions in OpenAI's 2026 openai/math repository fall under maintainers' decision 1 despite their unrefereed venue. The additional headline 3.10(d), arbitrary-measure averaging of markets, is explicitly absent from that formal source; no refereed source for it is cited or found in the supplied source set. Whether this added headline is covered requires human review. Its route is ordinary positive-linear averaging, but that does not establish the specified publication criterion.

## Not verifiable

- The six supplier roadmaps in R01: no readable section text at the permitted repository heads. This prevents a complete contract and transitive proof-route audit, even though the corresponding formal-source declarations can be read.
- General residue integration in 3.10(d): its algebraic route preserves linear laws, but the promised slimness, joint legality and plot theorem cannot be checked in the cited HyperfiniteLengthCategoriesPartII sections while that supplier is unavailable.
- Lean elaboration, elaborated binder types and transitive formal-source proof verification: unavailable in this lane. The literal presence of closed source terms is not a substitute for those checks.
- The entire downstream arithmetic assembly was not independently verified. The delivery construction and its use were read, including Production.lean, production, and Main.lean, arithmetic; the transient HTTP 503 cleared on retry. This review does not certify the three arithmetic conclusions named as end goals.
- No pull-request author identity was supplied for a personal-authorship comparison. Both cited mathematical sources identify OpenAI as author; their formalised forge material is covered by the maintainers' scope decision.

## Source issues

- none

## For the human reviewers

- README 3.10(d), lines 330–343, adds an averaged-market headline not stated in Forge/Motor.lean. The formalised lab specialisations fall under decision 1; the addition has no refereed source in the supplied bibliography. Decide its scope coverage.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "4195d2e24b05b7d3c26a44dad1e16fcce05b6b4a", "job": "REV-DESIGN-GlobalAndLocalRegistersPartIV", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
