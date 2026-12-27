<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47376#issuecomment-8109445562 -->
Review (claude) of 5ea9f45

Verdict: accepted

**Source independence:** 31 passages compared with 3 sources (22 files of OAI26lib, statements and docstrings; 8 passages of OAI26TSF; 1 of OAI26BSD), none reproduced; the longest shared run is 6 words of forced vocabulary ("the coarse interval has positive length", OAI26TSF line 16433, in the Comparison of 4.13); largest share OAI26lib, 18 of 18 section locators (OAI26TSF and OAI26BSD are comparisons only); contents compared with OAI26TSF Section 12 and Section 18 (OAI26lib is a set of files with no table of contents): independent, the manuscript's Section 12 running functor, slack, tight cuts, interval category, quotient, obstruction, where the layers here run length, plate, compilation, mixing, each section resting on earlier ones by its Dependencies line.

**Research link:** 4.18 is the library form of Theorem 12.3 "Vertical flux" of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", used there and in OpenAI (2026) on Birch–Swinnerton-Dyer; the mixing uses Blackwell approachability (Blackwell 1956, as RegretMinimizationAndEquilibria §1.5 cites it). Rests on the README's Comparison lines and OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance for the reduction, tight strata, the compiled action and the mixing, carried by OAI26lib (Flux/Main.lean `reduction` and 25 further files, read at commit 25d68c0). Field: mathematics. No source author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: no finding. Every one of the fifteen sampled targets, and the three sections outside the sample that I also opened, agrees with its declaration in the collection's Lean development; every supplier section that has a roadmap text states what is used; the eighteen filed sections are carried with their statuses and citations; and the planned addition to RegretMinimizationAndEquilibria is true, general and stated nowhere else. There are three small corrections and two format notes, none blocking. Two suppliers (VerticalFluxReductionPartII and SimultaneousArithmeticRealization) have a filed text and no roadmap text yet, so their citations were checked against the filed texts only.

Source independence: 31 passages compared with 3 sources (22 files of OAI26lib, statements and docstrings; 8 passages of OAI26TSF; 1 of OAI26BSD), none reproduced; the longest shared run is 6 words of forced vocabulary ("the coarse interval has positive length", OAI26TSF line 16433, in the Comparison of 4.13); largest share OAI26lib, 18 of 18 section locators (OAI26TSF and OAI26BSD are comparisons only); contents compared with OAI26TSF Section 12 and Section 18 (OAI26lib is a set of files with no table of contents): independent, the manuscript's Section 12 running functor, slack, tight cuts, interval category, quotient, obstruction, where the layers here run length, plate, compilation, mixing, each section resting on earlier ones by its Dependencies line.

Research link: 4.18 is the library form of Theorem 12.3 "Vertical flux" of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", used there and in OpenAI (2026) on Birch–Swinnerton-Dyer; the mixing uses Blackwell approachability (Blackwell 1956, as RegretMinimizationAndEquilibria §1.5 cites it). Rests on the README's Comparison lines and OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance for the reduction, tight strata, the compiled action and the mixing, carried by OAI26lib (Flux/Main.lean `reduction` and 25 further files, read at commit 25d68c0). Field: mathematics. No source author matches the pull request's author.

## C01 — The heading of 3.11 calls the compiled operator a ring homomorphism, but its domain is only shown closed under sums and composites

A reader who takes the heading at its word will look for compile(−f) = −compile(f) and for a ring of mobile endomorphisms, and neither is stated. What 3.11(d) proves is compile(id) = id, compile(0) = 0, compile(f + g) = compile(f) + compile(g) and compile(f∘g) = compile(f)∘compile(g), for mobile f, g. The mobile endomorphisms are the moves base → base, and the supplier's statement of moves (the filed text of VerticalFluxReductionPartII, §9(c)) gives identities, 0, composites and sums of moves, not negatives; the Lean development has the same four closure facts (OAI26lib, Flux/Seat.lean: `Moves.id`, `Moves.zero`, `Moves.comp`; Flux/Moves.lean: `Moves.add`; neither file has a negation). So compile is a homomorphism of semirings from the mobile endomorphisms of V to the endomorphisms of the stone.

The smallest change is in the heading of 3.11 and the title of the plan's target: "the compiled operator is additive, multiplicative and unital" (the Summary already says exactly this), or "a semiring homomorphism". If −f is a move whenever f is, say so with its reason and the heading can stay.

## C02 — The Classification of 1.2 says its meet-and-join clause is needed before 2.9 builds the slack band, but that band exists as soon as 1.1 is proved

The sentence reads as if ExtractionOfGaussianFlags §2.3(d) could not be applied until a strictification is in hand. A band in the sense of ExtractionOfGaussianFlags §2.3(a) is only a legal slack with two sectors south ≤ north such that val min(slack, 0) is tiny at the coarse scale, slack is submodular and slack(south), slack(north) are tiny; it asks for no map pass and no coarse object. For I small at EjS_5 these are 1.1(a) (legality), 1.1(d) (0 ≤ₐ slack at EjS_5), 1.1(c) (submodularity, slack(n^I) = 0) and 1.1(d) again (s^I is tight), at the scales EjS_5 ≤ G. So (slack, s^I, n^I) is a band at EjS_5 on V^I directly after 1.1, its tight sectors are the tight sectors of 1.1, and "meets and joins of tight sectors are tight" in 1.2(c) is ExtractionOfGaussianFlags §2.3(d) for that band.

Nothing stated becomes false: 1.2(c) also follows from the exchange clause, which this roadmap needs anyway for moves between different powers and for crisp sectors outside [s^I, n^I]. The smallest change is to the Classification: "For I small at EjS_5, (slack, s^I, n^I) is a band at EjS_5 on V^I by 1.1, and the meet-and-join clause of (c) for tight sectors is ExtractionOfGaussianFlags §2.3(d) for it; the exchange clause, which covers moves between different powers and crisp sectors, is this roadmap's." ExtractionOfGaussianFlagsPartII §2.3(d) (joins of legal families of tight sectors of a vertical arrow) is the neighbour of 2.5(d) and could be named there as a comparison in the same way.

## C03 — Three routes use sections that their Dependencies lines do not list

The Dependencies paragraphs are read section by section, so an implementer of one of these sections is not told about an input its route names. In each case the missing section is reached through another listed section, so no order changes.

- 4.13: the route of (a) uses 1.1(b) ("by 1.1(b) and (Z1)") and the facts (Z1) and (Z2), which are HyperfiniteLengthCategoriesPartII §5.14; the *Needs:* line and the Dependencies of Layer 4 list neither 1.1 nor that section for 4.13 (they list 1.2, 1.3, 2.6, 2.9, 3.12).
- 4.16: the route of (a) uses validity ("nonempty by validity") and the bound on the tests of (Z2), which are VerticalFluxReductionPartII §1.2(a); the Dependencies list §4.16 of that roadmap only.
- 1.3: the absorption step compares Ej_8^(−j)·2·Ej_6^3 across scales, which is (Z1), HyperfiniteLengthCategoriesPartII §5.14; the Dependencies list §§1.2 and 2.6 of that roadmap.

2.9, 3.12, 4.15 and 4.17 do list §5.14 when they use the same facts. Add the three items to the Dependencies of Layers 1 and 4 (and 1.1 to the *Needs:* line of 4.13), and to the prerequisites of the plan's targets 1.3, 4.13 and 4.16.

## N01 — Two phrases describe the state of another roadmap's text

"VerticalFluxReductionPartII is cited at the numbering of its filed text, L being the layer of its plan" (Conventions, "How the suppliers are cited") and "At the numbering of its filed text" (Exact supplier contracts) speak of a text a reader of the repository cannot open. Once that roadmap has headings, cite them as the other suppliers are cited and drop the two phrases.

## N02 — In the route of 4.17(c), "the criterion of 4.14(b)" is the criterion of 4.14(a) applied to warn of 4.14(b)

One word: "by (b), the criterion of 4.14(a) and the definition of warn (4.14(b))".

## Questions for the author

- Is −f a move when f is one (the graph of −f is the image of the graph of f under id × (−id))? If it is, the mobile endomorphisms form a ring and C01 is settled by one sentence. I could not check it: cleanness is defined in VerticalFluxReductionPartII, which has no roadmap text.
- The ids VerticalFluxReductionPartII §L.N and SimultaneousArithmeticRealization §1.N are forecasts from those roadmaps' filed layers. Will the package stage resolve each again once those roadmaps have headings? What stopped me: neither has a README on main, at an open head or in a package I can read.

## Verified sound

**Sources (step 2).** I read the whole of Flux/Stratum, StratumOps, Width and the statements of Unwrap, Meet, UnwrapMatrix, Plate, Pass, Vertical, Track, Trace, Fork, Compile, Law, Action, Delivery, Delivers, Trial, Yield, Sessions, Game, Answer, Main, Target and Request at commit 25d68c0 (no `sorry`, `admit` or `axiom` in the 25 files of the README's locators that I counted). All fifteen sampled targets (1.2, 1.3, 2.4, 2.5, 2.6, 2.7, 2.9, 3.10, 3.11, 3.12, 4.13, 4.15, 4.16, 4.17, 4.18) and also 1.1, 2.8 and the planned addition agree with the declarations named, hypotheses included: and every declaration name in the eighteen locator lines of the README, those of 4.14 included, exists in the file named (181 names, matched mechanically). The comparison locators of OAI26TSF (Theorem 10.7 p. 274, Theorem 12.3 p. 329 with its two paragraphs p. 330, Definition 12.4 p. 331, (12.1) p. 332, Definitions 12.5 and 12.6 and "Additivity of flux on intervals" p. 333, Definition 12.7 p. 334, "The quotient by objects of flux zero" p. 335, Theorem 12.9 p. 338, Proposition 18.3 p. 477, Theorem 18.5 and §18.4 p. 484) and of OAI26BSD (Theorem 3.65 and §3.7.2 p. 88, Definition 3.66 p. 91) are at the pages given (17 of 17). No locator was flagged as unverified by the author.

**Adversarial pass (step 3).**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(c) conservation, level(n^I) | I = ∅, pt, [2]; x = s^I, n^I | I = ∅: all three 0; pt: level(n) = 1; [2]: 2; at n^I: rival(n^I) = slack(s^I) − res\|I\|ₕ | holds; Lean `conservation`, `level_n` | none |
| 1.1(b) step ≥ Ej_6^(−3) | dim V ≥ Ej_5^(−k), mass n ≥ mass s | Ej_5^(−k)/(40·Ej_6) ≥ Ej_6^(−1)·Ej_6^(−1)·Ej_6^(−1), as Ej_5^k ≤ Ej_6 and 40 ≤ Ej_6 | holds | none |
| 1.2(b) exchange bound | lattice exchange at x = w = n^I | defect in [0, 0 + 0 − 0 − 0] = {0} | holds; Lean `Exchange.balance` | none |
| 1.2(d) length | s^I, n^pt, n^[2] | 0, 1, 2; length(s^I) = res 0 = 0 with no smallness | holds; Lean `length_s` (omits the smallness), `length_n` | none |
| 1.3(a) bank identity | w = (y.lo ⊓ x.hi, y.lo ⊔ x.hi) | pot(w) − pot(x) = left(y.lo ⊓ x.hi) + left(y.lo ⊔ x.hi) − left(x.lo) − left(x.hi) + excess, using right − left = mprice − 2·dim | holds; Lean `compete_left` | none |
| 1.3(a) D(n.lo, s.hi) ≤ 16·unit | s ≤ n | D(n.lo, s.hi) ≤ D(n.lo, s.lo) ≤ tl(n, s) = mass n − mass s ≤ 8·step | holds; Lean `bound` | none |
| 1.3(b) width, cash, absorption | x = y; x ≤ y with y.lo = x.lo | x = y: 0 ≤ₐ 0/unit; equal lower cuts: D = 0, length(y) ≤ length(x) ≤ length(y) | holds | C03 (Dependencies) |
| 2.4 the tray | step > 0; I = ∅ | dim tray = mass n − mass s ≥ dim n.lo − dim s.lo > 0; tray^∅ = 0, ⊥ = ⊤ | holds | none |
| 2.5(b)–(c) | α = 0, α = id | α = 0: image ⊥ codes s^J, kernel part U codes x, identity length(x) + 0 = length(x); α = id: 0 + length(x) | holds; Lean `Codes.image`, `Codes.ker`, `Valid.split` | none |
| 2.6(b) plate axioms | each field against VerticalFluxReduction §3.7(a) | the 17 fields of the Lean `plate` matched to the bullets of 3.7(a); ℓ(⊥) = 0, ℓ(⊤) at A = res\|A\|ₕ | holds | none |
| 2.7(c) post(x) ≤ post(y) | pair (x ⊓ y, x) in absorption | D(x.lo, x.lo ⊓ y.lo) = dim x.lo − dim(x.lo ⊓ y.lo) = D(x.lo, y.lo) | holds; Lean `receive` | none |
| 2.9(b), (d) against ExtractionOfGaussianFlags §§2.3, 2.5 | the three scales | control ledgerD ≤ coarse EjS_5 < actual G; types small at ledgerD and at EjS_5; bound in [0, 16·res\|A\|ₕ] | every clause of 2.3(a)–(b) and 2.5(b) met; Lean `vertical`, `equipped` | none |
| 3.10(a) return | f = 0 | f(x) = 0 ∈ y.lo for all x; dim ker 0 = dim V not tiny at EjS_5, hence not at EjS_8 (tiny at EjS_8 would give tiny at EjS_5) | hypothesis needed | none |
| 3.10(a) D(P, y.lo) | P = f⁻¹(y.lo) | dim P − dim(P ⊓ y.lo) ≤ dim ker f + dim y.lo − (dim y.lo − D(y.lo, P)) | holds | none |
| 3.10 Checks | eye, 0 | track(eye) = n^pt, trace = ⊤; track(0) = s^A, trace = ⊥ | hold | none |
| 3.11(d) | f = 0, id, c·id; f∘g through pair(pair(eye, eye∘g), eye∘f∘g) | compile(0) = 0 from trace(0) = ⊥; compile(id) = id from act(fst − snd) = act(fst) − act(snd); compile(2·id) = id + id | holds on sums and composites; no negation | C01 |
| 3.12(b)–(c) | zero action; identity + identity; the clock | zero gate has kernel ⊤ ≠ ⊥ on dimension 1; entry 2 > 1; q_c^(2^20) = Ej_0, 2^20 = 1048576 | holds; Lean `action` (including its square law), `active`, `noPort` | none |
| 4.13(a) size | val λ ≥ Ej_0^(−k) | unit·(val λ − ε) ≥ (Ej_6^(−3)/2)·(Ej_0^(−k)/2) > 2/Ej_7 iff Ej_7 > 8·Ej_6^3·Ej_0^k | holds | C03 |
| 4.15(a) fair from loss ≤ 1/tier_9 | the five comparisons | 1/Ej_7 − 1/Ej_9 ≥ 1/(2·Ej_7) ≥ 1/Ej_8; (1/Ej_7 − 1/Ej_9)/100 ≥ 1/Ej_9 iff 101·Ej_7 ≤ Ej_9 | holds; Lean `fair` | none |
| 4.15(c) | a delivery | sales ≤ (2 − 6)·width·denom ≤ −4·tier_19·Ej_5^(−k)/tier_7 ≤ −tier_11 | holds; Lean `yields` | none |
| 4.16(c) | R = Ej_8 | (Ej_10/Ej_9 − 1)² ≥ Ej_10·\|tests\|·Ej_8² iff Ej_10 − 2·Ej_9 + Ej_9²/Ej_10 ≥ \|tests\|·Ej_8²·Ej_9² | holds; Lean `rounds` | none |
| 4.16(a) count of histograms | exponents | 2·\|tests\|·log Ej_19 ≤ Slack^k·2·Qbits^20 ≤ Slack_550000000^(k+21) ≤ Slack_2 | holds; Lean `few` | none |
| 4.17(a)–(c) | thresholds | 2·Ej_10·Ej_15 ≤ Ej_16; Ej_16·Ej_19/Ej_21 tiny at EjS_17; 4·Ej_5^(−k)·Ej_10/Ej_8 ≥ Ej_10/Ej_9; 6 + 4 = 10 | holds; Lean `mix`, `clear`, `answer` | N02 |
| 4.18 | (P) with no regime; (A) | Lean `Theorem` is the conjunction, `reduction : Plate.Theorem → Solver → Theorem`; `Answer` has 10·target, 1 ≤ dim, penalty ≤ dim/100 | statement as in the README | none |
| planned addition (i) | K = 0; n = 1, u = ±1; C = {c}, u = 1, K = 2 | 0 ≤ 0; 0 ≤ K; 4n ≤ 2n false with the hypothesis false; step: max(a + y, 0)² ≤ max(a, 0)² + 2·max(a, 0)·y + y² in the three sign cases | holds | none |
| planned addition (ii) | w = 0; w ≠ 0; M = 0 | number of points raised = Σ(μw − ⌊μw⌋) < n; μ·Σw·u ≤ Σh·u + n·R ≤ 0; M = 0 forces R = 0, u = 0 | holds | none |

**Library declarations opened at the pin.** `TauCeti.max_add_sq_sub_bounds` (TauCeti/Algebra/Order/Ring/PosPart/Sq.lean): both bounds as the README states them. `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.isMinOn_sup_inf` (TauCeti/Order/Lattice/Submodular.lean). No backticked name of the README is presented as this roadmap's own.

**Duplication (step 4).** The planned statement is not in Mathlib or Tau Ceti (the only approachability or Blackwell declarations at the pin are the renewal theorem's; TauCeti/GameTheory/Regret/Matching.lean bounds the regret-matching strategy, not pure responses from a set) and in no roadmap but RegretMinimizationAndEquilibria §1.5, which is the mixed, expected-payoff form. No open roadmap or package adds a section to Layer 1 of that roadmap (two packages add a §2.3 to its Layer 2). No open roadmap states the reduction, tight codes, the plate of a band, the compiled action or fair slips; the suppliers' consumer lists name this roadmap for them.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlagsPartVI, ObstructionToMixingPartIII (no roadmap on main and none by results is listed); shared: the sublattice of tight sectors of a band, owner ExtractionOfGaussianFlags §2.3(d), cited here as a comparison (C02); nothing else shared.

**Suppliers (step 5).** Dependency check:

    candidate: VerticalFluxReductionPartIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlaces (the intake inserts it when its design is accepted)
    depcheck: 166 roadmaps, 947 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixingPartII (#9331 at d6a9503); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
    sections: 0 finding(s) against 2f154c490e8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Resolved and read at the text, each stating what is used: VerticalFluxReduction §§1.1(c)–(d), 1.2(a) and (c), 2.5(a)–(d), 3.7(a)–(d) and 5.13 (design in the board's packages); ExtractionOfGaussianFlags §§1.1(a) and (d), 2.3(a)–(d) with its Checks, 2.5(a)–(c), 2.6(b), 2.8, 2.9(a) and its constants; ExtractionOfGaussianFlagsPartVI §5.17; RestrictionSpacesOfStations §3.13(a)–(b); InterpolationAtRetainedPlaces §6.21; GlobalAndLocalRegisters §§2.5, 4.11, 5.13(ii)–(iii) and Layer 5; ObstructionToMixingPartII §§1.1, 1.2(c)–(d); ObstructionToMixingPartIII §§6.20(a)–(b), 6.21(a)–(b); SamplingFromExpandingNets §§1.1, 1.6; HyperfiniteLengthCategories §§2.5, 3.8(d), 4.9–4.12; HyperfiniteLengthCategoriesPartII §§1.2(d), 2.6, 2.7(b) and (d), 3.8(e)–(f), 4.12, 4.13(c), 5.14(b)–(e); HyperfiniteLengthCategoriesPartIII §§1.1, 2.7(a), (b), (d), 3.9(d), 3.12(c)–(d), 3.14(a), 4.15, 4.17(c)–(d); HyperfiniteLengthCategoriesPartVI §4.14(a); RegretMinimizationAndEquilibria §1.5 and its Check on regret matching (main); ActivationOfProjectedProductsPartII §4.14 and DimensionModulesAndDefinableSubspacesPartII §12.1 (headings). No upward citation and no cycle: VerticalFluxReductionPartII names this roadmap in its scope only.

**The planned addition.** One `gaps` entry, `pure-response-orthant-approachability`: its supplier RegretMinimizationAndEquilibria is on main; "Layer 1: online learning over the simplex" is a heading it has, ending at §1.5, and it names no §1.6; the statement is general (any set of responses, any finite nonempty X, any R), true (table above) and stated nowhere; the README lists it under that supplier as a section the package adds; 4.16 names it by layer and description; no `gap:` token without an entry and no "must provide" line.

**Completeness (step 6).** 18 sections, each with hypotheses, a route, a *Needs:* line, a status and a locator; 45 Checks, each recomputed where it computes (rows above) and none passed by every candidate. The layers are named by their mathematics and their order is forced: 1.2 needs 1.1, 2.4 needs 1.1–1.2, 2.6 needs 2.4–2.5, 2.9 needs 2.7, 3.10 needs 2.7–2.8, 3.12 needs 2.9 and 3.11, 4.13 needs 3.12, 4.17 needs 4.14–4.16, 4.18 needs 4.13 and 4.17. No machine path, pull-request number or LaTeX delimiter in the README. This lane does not elaborate, and a design has no Lean file: nothing was elaborated.

**Headlines (step 7).** The reduction (4.18), the modular length (1.2(d)), the compiled action (3.11, 3.12), deliveries and mixing (4.13(b), 4.17). None is statable at the pins: plates, strictifications, length categories, bands, templates and stocks are in neither pinned library (searched), as the README's "Formal statements" says with the carriers each lacks.

Downstream use: the vertical flux reduction 4.18 (the filed headline, and what RestrictionToSynchronizedIntervalsPartII and PartVIII take as a hypothesis of their arrangement), 12 clauses: every plate has a strictification → VerticalFluxReduction §3.7(c); the extraction theorem → ExtractionOfGaussianFlags §2.8; input, mill → GlobalAndLocalRegisters §§2.5, 5.13; pool, paint, Prediction → InterpolationAtRetainedPlaces §6.21; regime → VerticalFluxReductionPartII §1.1(a); request, valid, setup → VerticalFluxReductionPartII §§1.1(c), 1.2(a)–(b); template, emit, penalty → ExtractionOfGaussianFlags §2.9(a); sector, obj, up → HyperfiniteLengthCategoriesPartVI §4.14; V^Big, synchronised, price_j, target_j → VerticalFluxReductionPartII §1.1(c)–(d); legal table → HyperfiniteLengthCategories §4.9; the flux theorem as a proposition → VerticalFluxReductionPartII §1.3(b); the proof → 4.13(b) and 4.17(c). The clauses provided by VerticalFluxReductionPartII were read in its filed text (below).

Downstream use: deliveries for every menu 4.13(b), 6 clauses: a band of the menu → VerticalFluxReductionPartII §5.19(e); the plate of the band → 2.6; a strictification → the first hypothesis; no port → 3.12(c); equipment → 2.9(d); Output(Deliver_K) and the lift → ExtractionOfGaussianFlags §§2.8, 2.9(a).

Filed text: 26 sections compared (Scope, Statuses, Owned elsewhere, Sizes, Standing data, §§1–18, the addition, Why it matters, Known sources); departures: none. Carried with a change of route or of place, not of statement: 2.7(a) cites VerticalFluxReduction §3.7(d) for joins and order where the filed route of §7 derives them; the addition is a new section after RegretMinimizationAndEquilibria §1.5, not text inside §1.5; its route says fewer than n points are raised where the filed text says at most n (both true). The end goal of "Why it matters" is the opening of the Summary.

## Not verifiable

- VerticalFluxReductionPartII (11 sections cited, among them the flux theorem that 4.18 concludes) has a filed text on the board and no design, README or line in the merge order. I compared every clause the design uses with that filed text (§§1(a), (c), (d), 2(a)–(b), 3(a)–(b), 8, 9(a)–(c), 10(a), (d), (f), 11(a)–(d), 12(a), (b), (e), 16(a), (c), (d), 18(a), 19(e)): each is stated there as used, and its five layers hold the sections as the Conventions say. The ids §L.N cannot be resolved against headings until that roadmap is written.
- SimultaneousArithmeticRealization §§1.1 and 1.2 likewise: a filed text and submitted designs, no README I can open; ObstructionToMixingPartIII §6.21 cites the same ids for the same notions.
- The statements of 4.14 (Alarm, Slip, Reel) were not compared with their declarations, whose names exist: 4.14 is outside the sample.
- That the proofs of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness apply the reduction rests on the filed texts of this roadmap and of RestrictionToSynchronizedIntervalsPartVIII; the assemblies themselves were not opened.

## Source issues

- none

## For the human reviewers

- Licence: the plan's proposed names (`Band.slack`, `Band.Valid.split`, `Band.Port.noPort`, `Job.yields`, `reduction`) follow the declaration names of openai/math, lean/OAI/NumberTheory/EllipticRank/Flux (Apache-2.0, files without a copyright line); packages/VerticalFluxReductionPartIII/design/plan.json.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5ea9f45dc0cd40ef0d7f3678887235dc6016f205", "job": "REV-DESIGN-VerticalFluxReductionPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
