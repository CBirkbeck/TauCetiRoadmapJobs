<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45892#issuecomment-8081889538 -->
Review (codex) of bf6613a

Verdict: needs_changes

**Source independence:** 20 selected passages compared with 2 sources (the fifteen target comparisons and five additional conventions/routes/comparison passages); no copied prose passage identified. OAI26lib has the largest share, appearing in all 16 target locator paragraphs (OAI26TSF appears in 15). Its module imports, rather than a chapter table of contents, force the main construction dependencies; the six layers group multiple modules by their mathematical outputs. The manuscript's §§10.2.1–10.3 do not map one-to-one to these layers.

**Research link:** the README and OAI26TSF (OpenAI, 2026), Theorem 10.14 and §10.3, connect register length categories and local reduction to the stated arithmetic assembly. OAI26lib FQ/Finish.lean supplies the delivery used by that programme. This review verifies that interface, not the ultimate arithmetic conclusions.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the OpenAI formal collection carries the kiln constructions, the gauge, depth completeness and delivery. It covers the unrefereed-source, personal-mathematics and fit tests here. The field is mathematics: length categories, valuations and internal families; the lowest specialized interfaces are the named supplier designs, with R02 still blocking three of them.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The bare supplier references suppress dependencies that this design needs.

   The scheduling graph cannot certify the supply direction represented by this README. In the numbering convention of `packages/GlobalAndLocalRegistersPartV/design/README.md`, line 49 explicitly prescribes omitting section signs for every supplier except SimultaneousFeasibilityOfPrices. This occurs throughout the Needs lines: for example, 1.2, line 110, uses `GlobalAndLocalRegistersPartIII 2.7`, and 3.8, line 286, uses `GlobalAndLocalRegistersPartII 5.16`. These are substantive prerequisites (the cold bound and the rolling action), not background comparisons. The section check's output below reads only SimultaneousFeasibilityOfPrices as an external supplier; it therefore does not certify these edges.

   Write each such reference with the full roadmap name and §, or §§ for a list, on all Needs lines and in Dependencies paragraphs, and replace the convention at line 49 accordingly. For example, use `GlobalAndLocalRegistersPartIII §2.7`. Keep all existing mathematical dependencies. Re-run the two gates with those edges visible; a clean result obtained by leaving them invisible does not resolve this finding.

2. **F02** (P1) Parts II–IV do not yet supply the sections on which the construction depends.

   An implementer cannot resolve the model, the reads or the labs as roadmap suppliers at the heads available for review. Section 1.1(a), line 69, consumes GlobalAndLocalRegistersPartII §5.14 and GlobalAndLocalRegistersPartIV §§3.9–3.10; 1.2(a), line 95, consumes GlobalAndLocalRegistersPartIII §2.6. The corresponding supplier contracts at the end require these and many further sections as existing inputs. The three package directories contain `filed.md`, `target.md`, `sources.toml` and reports, but no design README. Their target files describe proposed section schemes; these are not sections of supplier roadmaps. None of the three names is in `merge-order/ORDER.txt`, on main, or among the supplied open roadmap heads. The board package index contains no alternative head for them. By contrast, GlobalAndLocalRegisters itself has a design and appears at line 622 of the order. The plan explicitly calls Parts II–IV board targets with triage ids, and has an empty `gaps` list.

   Retain their ownership and the filed citations. Resolve this design against the three suppliers' actual designs after those are available and ordered earlier, updating the citations to their actual ids. Do not duplicate their theory in Part V or replace the missing interfaces by a reference to the external Lean source: that source establishes mathematical provenance, not a roadmap dependency. If a particular needed statement is absent once a supplier is available, plan that statement using the design-stage addition mechanism. This finding concerns unavailable supplier sections, not Part V's own absence from the order.

**Summary.** The design needs changes because its dependency notation hides supplier edges and three essential suppliers have only filed targets, not the cited design sections or an earlier merge position. The sampled source declarations support the construction and its principal inequalities; no mathematical counterexample was found in the computations below. There is one small correction and no format notes.

## C01 — The leakage witness substitutes the wrong variable.

In the convention at line 56 of `packages/GlobalAndLocalRegistersPartV/design/README.md`, setting U = ⊥ in the displayed change bound gives `0 ≤ ht(V) + lip·dim V`, whereas the sentence claims it gives the upper bound for ht(V). Set V = ⊥ instead and rename the remaining variable V, or say explicitly that the arguments are exchanged. The claimed upper bound is true; only its indicated substitution is wrong. For the scalar substitution ht(V) = h and dim(V) = r, the two expressions are respectively `0 ≤ h + lip·r` and `h ≤ lip·r`.

## Verified sound

The review read the six layers, their sixteen numbered targets, all Needs lines, the plan, the two manifest entries, the seventeen numbered sections of the filed text, and the mathematical comparison after Layer 6. There was no earlier review and no maintainer note to resolve. The design contains no Lean data admitted with sorry, no set_option command, and no executable implementation. The internal recursion of 4.13 is a mathematical existence argument on internal stamps, not an executable algorithm deliverable. The names in the OAI26lib locator lists are explicitly source names, not declarations promised in a Suggested.lean file.

The four headlines are delivery (6.16), stamp presentation (1.3(d)), the gauge and graded inequality (2.4–3.8), and depth completeness (4.13(d)). The construction of the delivery is unconditional as a term of the delivery class: each input already carries ready. OAI26lib FQ/Finish.lean, extraction lines 40–45, defines FQ.delivery with gives, the compiler pairing, budget = rfl and Forge.chute, with no additional argument. KL/Plant.lean, extraction lines 19–65, fills the mill, plant and chute fields. Particle/Ready.lean, extraction lines 93–94, also supplies the claimed closed declaration Oracle.ready. No claim is made here that this separately verifies the three ultimate arithmetic theorems.

### Adversarial computations

Values in the scalar diagnostics test algebraic signs and constants; they are not assertions that a rational discount such as 1/10 occurs in an input whose discount is infinitesimal. Likewise the ordinary vector-space checks test the lattice identities, not a realization theorem for arbitrary numerical data as a kiln input.

| Statement | Instances tried | Computed values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 readiness and depth | Empty batch, depth threshold −1 and 0 | depth = count = 0; at −1 both `0 ≤ −1` and `0 ≤ −1 ∧ ∀ tokens…` are false; at 0 both true; rate and duet entropy 0 | Empty maximum and readiness criterion agree | None |
| 1.2 panes and pairs | Rates 2 and 3, cold mode; hot mode D = 0 | Cold product dimension 2+3 = 5; hot product dimension 0·5 = 0+0 = 0; zero arrow entropy = image dimension = 0 | Dimensions, pairing and zero-arrow rule agree | None |
| 1.3 graph, split, presentation | U a line, f = id; f = 0; empty batch | Graph of id has fst image dimension 1 but kernel of snd dimension 0; split dimensions 0+1 = 1; for zero arrow 1+0 = 1; empty split 0+0 = 0, depth 0+1 = 1 | Excludes replacing low by first projection; mint adds 1+1 = 2 depth | None |
| 2.4 leakage and height | U = ⊥; equal U,V; two transverse lines | leak(⊥,V)=0, leak(V,⊥)=dim V; equal panes have distance 0+0; distinct lines give 2−1 = 1 = 1−0 in each direction | Height independence follows by bounds in both directions | C01 corrects which argument is zero |
| 2.5 split with rebate | Parts total 5, whole 6, rebate 1.4, discount .1 | Earn inequality .9·5+1.4 = 5.9 ≤ 6; resulting 5+1.4 = 6.4 ≤ 6.6; wrong sign gives 6.4 ≤ 5.4 | Correct factor 1+disc | None |
| 3.6 rolling and silences | D = 2, mass 3, ticks 0,1,2,3; zero/identity commands | Rolled dimensions 6,3,0,0 = max(2−d,0)·3; zero command colength 6−6 = 0; identity command colength 6−0 = 6 | Direction and truncation agree | None |
| 3.7 reduction | Two places of weight 1/2, D = 2, dim U = 3; off-mark label | Integral 6/2+6/2 = 6 = 2·3; unweighted answer 12 differs; off marks both reduction and dimension 0 | Mark and weight hypotheses necessary | None |
| 3.8 gauge and projection gap | f = 0 or id; no marks; duplicate-group negative control | Each rebate for 0 is 0−0 = 0, for id D·dim U−D·dim U = 0; empty sum 0; two identical groups with deficit 3 give 6 versus gap integral 3 | Disjointness prevents double counting; signs agree | None |
| 3.9 hush | Empty mask, full mask; off marks | Split `(W ∩ R) ∪ (W ∩ 0)` = W ∪ 0 = W for W≤R; off marks both sides 0 | Validity and W≤R retained | None |
| 3.10 primitive zones and mute | Empty fine bundle; off-mark singleton group with positive local colength c | Empty cap=rate=dim=height=0; off marks dim red−dim mute = 0−0 = 0, whereas a group of weight 1 reads c>0 | Price equation correctly restricted to marks | None |
| 3.11 cash | L=2, rate=3, charge=1, S=1, d=.5, wallet=.8, slack=0 | Honest: (6−4−1)/1.5 = 2/3 ≤ .8; cleared expression 6−4−1.5·.8 = .8 ≤ 1; missing factor gives 1.2>1 | Cash normalization agrees | None |
| 4.12 enumeration | P empty; pad at budget 0; invalid stamp of depth 1 at budget 0 | N=0 and empty map satisfy zero equations; ensure(0,pad)=pad, zone=0; ensure(0,s)=pad for depth(s)=1 | Total definition and threshold agree | None |
| 4.13 programs and depth completeness | N=0; c=2A, step cost 1, N=A | Schedule at 0 is 2A, at A is 3A≼A; replacing step cost by A gives 2A+A², ratio to A = 2+A, unbounded for infinite A | Standard-size step cost is essential | None |
| 4.14 compilers | Zero budget; window V=U=W=⊥; hot budgets 0 and e | Valid seed gives its zone, invalid code gives 0; window endpoints 0≤0≤0; hot predicate has identical value at both budgets | Budget, window and reset clauses agree | None |
| 5.15 chute | Trivial zoom; zero zone; product of lines | drop(U)=U, dimension difference 0, height difference 0; drop(0)=0; product dimensions 1+1=2 on both sides | Direction high-to-low and identity case agree | None |
| 6.16 delivery | Given input with budget A; proposed budget 2A | Chosen yield budget equation A=A; altered equation 2A=A fails since A≥1; chute endpoints are the two chosen yields | Budget field cannot be omitted | None |

The empty averaging denominator is excluded: SimultaneousFeasibilityOfPrices §1.6(a), at open pull request 8975, makes the roll finite and nonempty. GlobalAndLocalRegisters §5.13, lines 467 and 491 of its design README, transfers this and requires smallness, so res(|Ω|ₕ)>0. For a two-point roll, mean(c)=(c+c)/2=c. Characteristic-two graph reflection also works: applying (u,v)↦(u,f(u)−v) twice gives v in any abelian signal group. A nonabelian signal group is outside the grid hypotheses, rather than an overlooked generality.

### Source sample and locators

Both cited works were available in the legal cache. OAI26lib is pinned in the manifest at 25d68c0. The cached source family includes all 36 cited Kiln files at that commit; no new manifest entry or fetch was needed. The following are the key declarations actually opened for the fifteen seeded targets; the statements retain readiness, mark membership, legality, smallness and testability where these declarations require them.

| Target | OAI26lib locator inspected | What was verified |
| --- | --- | --- |
| 1.1 | KL/Ready.lean, dmax_le, Batch.ready, Ready.count/active/fits/depth; Sing.lean, Clear.sings | Empty depth convention, three readiness conditions and clear-to-singing implication |
| 1.2 | KL/Pane.lean, pane_dim, scan_eq; Pair.lean, pane_pair; Edge.lean, pane_le/pane_eq | All eyes and modes, product and comparison direction |
| 1.3 | KL/Cut.lean, dim_split/high_eq; Graph.lean, pane_chart; Range.lean, present_stamp, vol_bound | Kernel/image split, graph at every mode, testable legal presentation and volume bound |
| 2.4 | KL/Reset.lean, wallet_reads, change_le, ht_change, ht_prod | Boundedness via pad; sum of both leakages; product law |
| 3.6 | KL/Glass.lean, pane_roll, molten_reads, molten_wait, molten_exact, molten_blind | Tick nonnegativity and moderateness; clear/valid hypotheses |
| 3.7 | KL/Red.lean, red_carries; Collect.lean, red_roll, free_red | Arrow direction, marks only for freeness and roll dimension |
| 3.8 | KL/GradeRed.lean, gap_ge, gap_sum, ht_grade | Gap measured at B, loss at D; image after reduction; positive discount on whole height |
| 3.9 | KL/Hush.lean, hush_zero/add/stereo/wait/tap/split | Intersection law and split restricted to W≤red |
| 3.10 | KL/Ore.lean, stock_ready/stock_fine, stock_rate, stock_clear, ht_ingot; Mute.lean, mute_price and laws | Fine iff ready, cost comparison, mark hypothesis for price |
| 3.11 | KL/Cash.lean, cash | Small roll, fine noise, acceptance, coefficient 2 and factor 1+disc |
| 4.12 | KL/Browse.lean, encode, of_number, bound, enum_all | Standard N uniform over a probe, internal codes, no specified off-range inverse |
| 4.13 | KL/Calls.lean, present; Program.lean, Runs; Compile.lean, compile, idc | Testable presentation, bounded per-step increment, N≼A |
| 4.14 | KL/Window.lean, window; Slow.lean, coldCompiler; Hot.lean, hotCompiler; FQ/Finish.lean, compiler | Window endpoints and legality, A=z.A, hot budget ignored, reduction and price fields |
| 5.15 | KL/Drop.lean, ready_sink, present, dim_top, drop and preservation laws | Stamp readiness descends, batches need not; comparison at original scale; product fold |
| 6.16 | KL/Plant.lean, mill, plant, chute; FQ/Finish.lean, FQ.delivery | Actual assembly and budget field, rather than an assumed delivery |

OAI26TSF's printed pp. 273, 278–283 and 290 were opened: Definition 10.4 (the boosted score and its upper table), Definition 10.10 (the two expression bounds), Definition 10.13 and its following inequalities, Theorem 10.14, the token presentation and shear paragraphs, projection of linear-equation solutions, Definitions 10.15, 10.19 and 10.20, and the conclusion of Theorem 10.14. They support the distinctions in the manuscript comparison: abelian categories versus this length-category construction; up to five depth levels in the manuscript versus two graph splits here; and the deficit at the larger depth. The manuscript is a comparison source, not a substitute proof of cash, compilers or chutes.

### Duplication and supplier interfaces

Opened at the pins: `Mathlib/Basic/Countable/Defs.lean`, line 44, Countable.exists_injective_nat; `Mathlib/Logic/Function/Basic.lean`, lines 521 and 546, Function.invFun and Function.leftInverse_invFun. The inverse requires Nonempty and uses arbitrary choice off the range; the roadmap supplies nonemptiness by pad. These existing facts are cited rather than planned again. Searches by stamp, stockpile, compiler, depth completeness and delivery found no pinned Tau Ceti implementation of the specialized construction. General submodule kernel/image identities are not a second implementation of zones in these length categories.

The supplier designs opened include GlobalAndLocalRegisters §§1.3, 2.5, 4.11–5.15; HyperfiniteLengthCategories §§3.8 and 4.12; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartIII §§2.6–2.8, 3.9, 3.14 and 4.15–4.17; HyperfiniteLengthCategoriesPartV §§1.2–1.4 and 3.11; and RestrictionSpacesOfStations §§2.8–2.9 and 5.17. In particular the leakage formula really is in §2.7(d), the residue scale direction in §1.2 is correct, and the base delivery class in GlobalAndLocalRegisters §5.15(d) has the endpoints used here. Parts II–IV cannot be resolved as design sections (R02).

At pull request 8975, `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/README.md`, §§1.1–1.7 were read for shapes, tokens, the inverse's finiteness premise, palettes, rolls and the contract. In §1.7(e), reset's inputs/outputs, the split payout 1−disc and the cash payoff denominator 1+disc match the uses here. Its §3.11 wallets and stamps are different objects. The closest open scopes were also read at their heads: pull requests 8496, 8736, 9112 and 9109. None owns the kiln's panes, reductions or delivery assembly. No second copy of this roadmap on main, changed supplier id or competing revision was found.

Overlap check: read SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, RestrictionSpacesOfStationsPartIII, SamplingFromExpandingNetsPartII; tokens, palettes and inventory contract belong to SimultaneousFeasibilityOfPrices; the inventory theorem belongs to its PartII and expedition wallets to PartIII; station plates belong to the RestrictionSpacesOfStations family, sampling rigs and their theorem to SamplingFromExpandingNets and PartII; kiln panes, heights and delivery assembly belong here. The other two closest-roadmap lists contain no entries.

### Gate results

The dependency command completed with:

```text
candidate: GlobalAndLocalRegistersPartV is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 140 roadmaps, 697 edges, 0 problem(s)
```

The section command completed with:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
sections: 0 finding(s) against 179c54176f6d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither output is an assurance about the omitted edges in R01. No UPWARD or CYCLE line was emitted. The internal layer order is consistent: presentation precedes heights, heights and reductions precede the gauge, presentation precedes enumeration and compilers, and the chute and compilers precede assembly. This does not settle the missing external prerequisites.

Downstream use: delivery, 4 clauses: input → GlobalAndLocalRegisters §2.5; yield for every input → 6.16(a)–(c) with 4.14; budget exactly A → 4.14(b) and 6.16(c); chute for every zoom between the chosen yields → 5.15 and 6.16(d). The model/read/lab prerequisites are blocked by R02.

Downstream use: gauge, 5 clauses: cold/hot categories and rolls → 1.1 (supplier interfaces blocked by R02); reduction transport and free bars for marks → 3.7; weight → 2.5; Lipschitz bound → 2.4; graded bound including all mark rebates → 3.8.

Downstream use: depth completeness, 4 clauses: object and hull → HyperfiniteLengthCategoriesPartIII §3.9; lattice program → GlobalAndLocalRegisters §4.11; uniform calling stamps → 4.13(a), 4.12; legal recursion for every N≼A → 4.13(c)–(d).

### Filed text and additions

The following compares the numbered sections of the filed text of board issue 41571. No mathematical statement or proved status was found to have been dropped or replaced; the citation availability problem is reported separately in R02.

| Filed section | Design location | Disposition |
| --- | --- | --- |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; depth +2 made explicit |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded |
| §6 | 3.6 | reworded; raw-plan identification explicit |
| §7 | 3.7 | reworded |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded; validity of zero, taps and blinds explained |
| §11 | 3.11 | reworded |
| §12 | 4.12 | reworded |
| §13 | 4.13 | reworded |
| §14 | 4.14 | reworded |
| §15 | 5.15 | reworded |
| §16 | 6.16 | reworded; unconditional construction retained |
| §17 | Relation to the manuscript | moved; nine comparisons retained |

Filed text: 17 sections compared; departures: none.

## Beyond the filed text

The design adds the explicit convention witnesses, extra boundary and negative-control Checks, the expanded derivations and named supplier contracts, the numbering translation tables, and a four-headline overview. The all-mode graph statement and depth +2 agree with Graph.pane_chart and the two split constructions. None of these additions authorizes changing the filed status of the delivery.

Source independence: 20 selected passages compared with 2 sources (the fifteen target comparisons and five additional conventions/routes/comparison passages); no copied prose passage identified. OAI26lib has the largest share, appearing in all 16 target locator paragraphs (OAI26TSF appears in 15). Its module imports, rather than a chapter table of contents, force the main construction dependencies; the six layers group multiple modules by their mathematical outputs. The manuscript's §§10.2.1–10.3 do not map one-to-one to these layers.

Research link: the README and OAI26TSF (OpenAI, 2026), Theorem 10.14 and §10.3, connect register length categories and local reduction to the stated arithmetic assembly. OAI26lib FQ/Finish.lean supplies the delivery used by that programme. This review verifies that interface, not the ultimate arithmetic conclusions.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the OpenAI formal collection carries the kiln constructions, the gauge, depth completeness and delivery. It covers the unrefereed-source, personal-mathematics and fit tests here. The field is mathematics: length categories, valuations and internal families; the lowest specialized interfaces are the named supplier designs, with R02 still blocking three of them.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; say so in the report). No Lean command was run. There is no Suggested.lean in this design; a one-tactic probe and #check binder audit have no declarations to test. This is not a missing-file finding at the design stage. The eventual docstring should address all four headlines, whose specialized carriers are absent at the pins, rather than only 6.16(d).
- The present-tense reference to a companion Lean file at README line 61 describes an eventual package file, not a file available to inspect in this design.
- Parts II–IV's future design numbering and precise supplier sections cannot be verified before those designs exist. Their filed specifications name the intended subjects, but do not establish an available supplier interface.
- Source proof terms were read as text, not independently rebuilt or audited transitively for axioms. The source's use of set_option is not a command in this design and is not charged as a design defect.
- Exact source licence coverage was not independently checked against the repository licence files; the manifest records Apache-2.0. No source code was copied into a Lean deliverable.

## Source issues

- none

## For the human reviewers

- OAI26lib and OAI26TSF are recorded as Apache-2.0 in `packages/GlobalAndLocalRegistersPartV/sources.toml`; repository licence files were not independently inspected. The design translates mathematical statements into prose and contains no copied Lean declarations.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "bf6613af1da16c631a232bb13a64bae2eee7192d", "job": "REV-DESIGN-GlobalAndLocalRegistersPartV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
