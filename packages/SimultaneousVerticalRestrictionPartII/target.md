Verdict: part-ii
Name: SimultaneousVerticalRestrictionPartII
Base: SimultaneousVerticalRestriction
Owner: none

# Simultaneous vertical restriction, Part II: the statement of vertical restriction, the regions of a slot of the low palette with their expense and maps to the pool, and the rail contract

Filed as board issue #46287. The design reads the whole filed text in
`packages/SimultaneousVerticalRestrictionPartII/filed.md`. This brief records the verdict and binds the design to the
corrections and conventions C1–C10 and the general statements G1–G4 below. The report
(`reports/TARGET-SimultaneousVerticalRestrictionPartII.md`) records the searches and the checks.

The most important items:
- **Verdict.** Part II of the family SimultaneousVerticalRestriction. Its base, Part I (#46177, brief on the board's
  main), holds the tools and states nothing of M1 Theorem 4.14. This part starts there: it states the collection's form
  of that theorem as a definition (1.7, Definition (4)) and proves the rail contract (3.18, Theorem 2). Parts III and IV
  (#46491, #46554) prove the statement and cite this part by filed id. Nothing on main, at an open head, in a board
  package or in either pinned library owns these objects.
- **C1. Keep the filed numbering.** Five open targets cite this part down to numbered definitions and named laws
  (§7(4), §17(5), §4 (Definition 2), (D8), §18 Theorem 2, the Lemma of §18). Ids are `L.k` with k the filed number:
  Layer 1 = 1.1–1.8, Layer 2 = 2.9–2.15, Layer 3 = 3.16–3.18.
- **G1. The class of place data holds** (LocalDifferentsThroughEmbeddings §3.8(g), T1). So every item filed "given the
  class of place data" holds outright, the fixture, the setups and vf exist for every archive, and Theorem 2 needs
  Passage alone.
- **G2. Passage holds** (SpecializationToCommonQuotientsPartIII §4.2 proves Soundness, which contains Passage). With G1,
  the rail contract is a theorem with no hypothesis.
- **G3. A tolerant sublattice lemma for submodular functions** (new clause 2.11(i)). Filed 2.11(g) is its instance in
  R_G. G3 is statable at the pins, and `Suggested.lean` states it.
- **G4.** Section 1.8 holds for bare fixtures (SpecializationToCommonQuotientsPartII's G1): its route never reads
  P(1/2).
- **R1.** Eleven suppliers are board-only, outside the merge order: Part I, MinimalCostLifts I–II, SpecializationToCommonQuotients
  I–III, InterpolationByReferenceFlags, SlotBundlesOfStations, HorizontalLengthAndPrimeStencils and InternalWeakCurves
  I–II. None cites this part, so there is no cycle.

| Supplier | Board / PR | Order | Used here (filed form → README id, C3) |
| --- | --- | --- | --- |
| SimultaneousVerticalRestriction (Part I, base) | target #46177, brief on board main | not in ORDER | §§1(2), 2(2), 4(a)–(d), 6(1)–(3), (a)–(b) |
| HyperfiniteLengthCategories | accepted design | 530 | §§5, 8, 9–12 |
| HyperfiniteLengthCategoriesPartII | accepted design | 528 | §§1, 2, 6, 12, 14 |
| HyperfiniteLengthCategoriesPartIII | accepted design | 531 | §§7(d), 14(b) |
| HyperfiniteLengthCategoriesPartIV | accepted design | 532 | §§1, 2, 6(b), 7, 12 |
| HyperfiniteLengthCategoriesPartV | accepted design | 533 | §§5(c), 8(b), 11(a), 12(c), 13(b), 14(a), (c), 16(c) |
| HyperfiniteLengthCategoriesPartVI | accepted design | 534 | §10 |
| ExtractionOfGaussianFlags | PR #9330 | 627 | §10(d) |
| RestrictionSpacesOfStations | PR #9131 | 625 | §§5(a)–(b), 6(a)–(b), 7(b)–(c), 12 |
| RestrictionSpacesOfStationsPartII | PR #9230 | 636 | §§1(b)–(c), 2(b)–(c), 4(b), 7, 9(1) |
| RestrictionSpacesOfStationsPartIII | PR #9112 | 637 | §2(d) |
| LocalDifferentsThroughEmbeddings | PR #9539 | 638 | §8(b) item 7; and its §3.8(g) for G1 |
| RestrictionToSynchronizedIntervals | PR #9486 | 644 | §12(b)–(c) |
| RestrictionToSynchronizedIntervalsPartII | board package #47588 | 656 | §§2, 8(a)–(b), 9(a)–(b), 10(a)–(b), 11(c) |
| EllipticCurveEnvironments | PR #9292 | 93 | §§12, 13(b)–(c) |
| SlotBundlesOfStations | design #45331, blocked | not in ORDER | §§6, 13(d), 14(c), 15(a)–(f) |
| HorizontalLengthAndPrimeStencils | design #47802, blocked | not in ORDER | §§1(c), 3(a)–(b) |
| InternalWeakCurves, its PartII | designs #43396, #43399, blocked | not in ORDER | I §§6, 12, 13(c)–(d), 21; II §12 |
| SpecializationToCommonQuotients | design #47856, blocked | not in ORDER | §2(a), (c)(v) |
| SpecializationToCommonQuotientsPartII | design #47855, blocked | not in ORDER | §§1(a), (c)–(e), 2(b), (f), (h)(vii), (i)(ii), (iv), 3, 4(b), (d) |
| SpecializationToCommonQuotientsPartIII | design #47884, blocked | not in ORDER | its §4.2, for G2 only |
| InterpolationByReferenceFlags | design #47862, blocked | not in ORDER | §§2(a), (c)(3)–(4), 9, 11(a), 14(a)(1), (3), 15(a), (c), (d), 16(a)–(c), 17(a)–(b), 18(a)–(c) |
| MinimalCostLifts, its PartII | designs #47009 (blocked), #47010 | not in ORDER | I §§2(a), 5(a), 6(a)–(b), 7(b)–(d); II §§3(b), 4(c) |
| GraphConnectivityAndFlows, OptimalTransport | main | — | §4.1 (submodularity, 2.11); §10.4 (comparison in 1.7) |

## Scope

**Why `part-ii`.**
- The filing is the second of four parts of the roadmap SimultaneousVerticalRestriction. Its base, Part I (board issue
  #46177, triaged as `design`, brief at `packages/SimultaneousVerticalRestriction/target.md`), holds block matrices,
  clones, the archive's main lift and low palette, focused places, cabs, the lens drive, tethers and convoys. Part I's
  brief says that it "states nothing of Theorem 4.14" and assigns the statement, regions and the rails to Part II
  (its Boundaries).
- This part starts where Part I stops and supplies in the same direction: it uses Part I's main station, P ⊗ 1, Test(E,
  p) and the low palette (Part I 1.1, 1.2, 1.4, 1.6), and its own statement is consumed by Parts III–IV. Part I does not
  use this part.
- The filed name is free: no roadmap on main, no open roadmap pull request and no other board package uses it.

**Not a duplicate.** I searched main, every open head (`roadmaps grep`, 13 phrases), the board packages, the filed texts
of the open targets and both pinned libraries by object (report, §2):
- outputs on all slots and sections, the twelve laws, systems of leakage allowances;
- the score grid, Sized and Wide widths, the allowance;
- admissible inputs, the penalised cost with its pool penalty, near-minimisers on a grid, produced outputs and the
  statement of vertical restriction;
- regions with their expense, charge and bar, and the rail contract.

None is owned elsewhere. The near objects are owned, and this part cites them:
- bars, good bars (G1)–(G7), ready families, tubes (MinimalCostLifts §§4.5–4.7);
- refinements and drops of views (MinimalCostLiftsPartII §§1.3–1.4);
- pools, poolLow, poolHigh, their ratios and lengths, energy, hEnergy, grid(A) (InterpolationByReferenceFlags §§3.11,
  3.14, 4.15–4.18);
- fixtures, setups, body, coat, Passage, Soundness, Tight (SpecializationToCommonQuotientsPartII);
- the class of place data (LocalDifferentsThroughEmbeddings §3.8(b));
- Moreau–Yosida resolvents (OptimalTransport §10.4; Tau Ceti `TauCeti.moreauYosida`), compared only in 1.7;
- submodularity (GraphConnectivityAndFlows §4.1; Tau Ceti `TauCeti.IsSubmodular`), cited in 2.11.

**No merge.** I compared the target with every open target and design on the board by object, reading issue bodies as
data (report, §1):
- **Parts III and IV** (#46491, #46554) are the later parts of this roadmap. They prove 1.7, Definition (4), through
  rounded response cores, and cite this part by filed id. Neither restates it.
- **SimultaneousTranslatedFlagsPartVI** (#46808), **SmoothedRampStatesPartIII** (#47025) and
  **CalibrationOfShiftedHeightPartII** (#47029) cite this part's outputs, laws, setups, views and rail contract. They
  are consumers.
- **MinimalCostLifts I–II, InterpolationByReferenceFlags, SpecializationToCommonQuotients I–III** are suppliers. Their
  briefs list this part as a consumer.
- **InterpolationByReferenceFlagsPartVI–VIII** (#46420, #46490, #46622) have an *output of a sweep*, a triple
  (x, π, Z). It is another object with the same word (C8). **PreparationAtComplexPlacesPartIII**'s brief lists this
  part's *near-minimiser* as a near word (its C8).

**What this part owns.** Three layers, as filed. The order inside each is the one the dependencies force:
- **Layer 1, the statement (1.1–1.8).**
  - 1.1 (§1): the different bound diff(p) ≼ 1 off q; standard primes; the fixture fix(z); setup_m(z), torque, vb, vf.
  - 1.2 (§2): outputs (Y, K), their law and the zero output.
  - 1.3 (§3): the amplitude A, mist, pin, the score grid with its mesh, Sized and Wide widths, the allowance.
  - 1.4 (§4): leakage allowances (J1)–(J4); compatible outputs (D1)–(D12); stability and boxes.
  - 1.5 (§5): height on a section, energy, the scaled cost, admissible inputs (A1)–(A3).
  - 1.6 (§6): Pool(s) and the pool crossing of a slot of the low palette, its hits, paying primes and coat.
  - 1.7 (§7): the penalised cost Φ, near-minimisers (F1)–(F4), produced outputs (P1)–(P2), and **the statement of
    simultaneous vertical restriction** (Definition (4)).
  - 1.8 (§8): budgets between a section and a base slot, at any station and fixture.
- **Layer 2, regions (2.9–2.15).** Regions, expense, charge (2.9); comparisons of scales and the geometry of a region
  (2.10); submodularity and bounds of the expense, brisk subobjects (2.11, with G3 as 2.11(i)); the pool's unit and
  ratios (2.12); lengths (2.13), rebates and relative ranks (2.14) under the two maps to the pool; vertical maps (2.15).
- **Layer 3, the rails (3.16–3.18).** The views of the slots (3.16); the bar of a region and the rail contract (3.17);
  **Theorem 1 (bars are good), Theorem 2 (the rail contract holds)** and the Lemma on charges of rich families (3.18).

**Boundaries.**
- Not here: the proof of 1.7, Definition (4). It is Parts III–IV, and through them InterpolationByReferenceFlagsPartVI's
  joint optimum and SpecializationToCommonQuotientsPartII's Soundness and Tight (C6).
- This part restates no law of a bar, a view, a pool or a setup. It cites them.
- M1 Theorem 4.14, Definitions 5.10, 5.11, 5.13 and Proposition 5.14 are comparisons, never route inputs (C2).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Number the sections `### L.k` with the filed number k as minor id: 1.1–1.8 (filed §§1–8), 2.9–2.15 (§§9–15),
    3.16–3.18 (§§16–18).
  - Keep every clause letter, numbered definition and named law: §1 Definitions (1)–(2) and the clause (e) between them;
    §4 Definitions 1–2 with (J1)–(J4) and (D1)–(D12); §5 (1)–(4) with (A1)–(A3); §7 (1)–(4) with (F1)–(F4), (P1)–(P2);
    §9 (1)–(10); §16 (1)–(5); §17 (1)–(5) with (R1)–(R4); §18 Theorem 1, Theorem 2 and the Lemma. So §7(4) is 1.7,
    Definition (4); §17(5) is 3.17, Definition (5).
  - New clauses take the next free letter: G3 is 2.11(i). G1, G2 and G4 add no id: each is a sentence in the Status of
    the sections it lifts (C5).
  - The Conventions of the README carry the table filed §k ↦ L.k once, so that the consumers' designs can translate.
- **C2. Locators.**
  - M1 (key OAI26BSD) is cited by printed number and printed page, never by a filed "l." number (those are lines of the
    filer's own extraction). Pages, read from the running heads:
    - the standing hypotheses of Theorem 4.14, the paragraph before Definition 4.11 (p. 122; filed §§3, 5);
    - Theorem 4.14, head and (L) (p. 123), (R) (pp. 123–124), (G) (p. 124) (filed §§4, 7);
    - Definition 5.10 (p. 316; filed §12); Definitions 5.11 and 5.13 (p. 317) and Proposition 5.14 (p. 318) (filed §17).
  - The filed comparison paragraphs become Comparison paragraphs of 1.3, 1.4, 1.5, 1.7, 2.12 and 3.17.
  - The library (key OAI26lib, openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/RankCircuits) is cited by
    file path and declaration name, names unbackticked. All 142 filed `name :line` pairs land on their declarations
    (report, §4); lines are not README locators.
  - Private or unnamed declarations: VF/Setups diffJob and Tunnel/Stand's three lemmas on the change of scale are
    private; cite diffStaff and stand. The Law, Zero and Inhabited instances of VF/Output and the two Fact instances of
    Tunnel/Deck are cited as "the instances of" their file.
- **C3. Supplier ids.** Every family supplier keeps its filed number as minor id (their briefs' C1 or their designs'
  headings, checked). Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`:
  - HyperfiniteLengthCategories: §5 = 2.5, §8 = 3.8, §§9–12 = 4.9–4.12.
  - HyperfiniteLengthCategoriesPartII: §1 = 1.1, §2 = 1.2, §6 = 2.6, §12 = 4.12, §14 = 5.14.
  - HyperfiniteLengthCategoriesPartIII: §7(d) = 2.7(d) (D(U, V) = dim(U ⊔ V) − dim V for zones), §14(b) = 3.14(b) (D on
    subobjects); "subobjects, dim" = 3.9.
  - HyperfiniteLengthCategoriesPartIV: §1 = 1.1, §2 = 1.2, §6 = 2.6, §7 = 2.7, §12 = 4.12.
  - HyperfiniteLengthCategoriesPartV: §5 = 2.5, §8 = 2.8, §11 = 3.11, §12 = 3.12, §13 = 3.13, §14 = 3.14, §16 = 4.16.
  - HyperfiniteLengthCategoriesPartVI: §10 = 3.10.
  - ExtractionOfGaussianFlags ("EGF I"): §10 = 3.10.
  - RestrictionSpacesOfStations: §5 = 1.5, §6 = 1.6, §7 = 1.7, §12 = 3.12.
  - RestrictionSpacesOfStationsPartII: §1 = 1.1, §2 = 1.2, §4(b) = 1.4(b) (V(x) and X(s) = V(μ_s)), §7 = 2.7, §9 = 3.9
    (clause (1) kept: "§9(1)" is 3.9 (1)).
  - RestrictionSpacesOfStationsPartIII: §2(d) = 1.2(d).
  - RestrictionToSynchronizedIntervals: §12 = 4.12. Its PartII: §2 = 1.2, §8 = 3.8, §9 = 3.9, §10 = 3.10, §11 = 3.11.
  - EllipticCurveEnvironments: §12 = 4.12, §13 = 4.13.
  - LocalDifferentsThroughEmbeddings ("LDE I"): §8(b) = 3.8(b); its statement 7 is the different bound.
  - SlotBundlesOfStations: §6 = 2.6, §13 = 3.13, §14 = 3.14, §15 = 4.15.
  - HorizontalLengthAndPrimeStencils: §1 = 1.1, §3 = 3.3.
  - InternalWeakCurves: §6 = 2.6, §12 = 3.12, §13 = 3.13, §21 = 4.21. Its PartII: §12 = 2.12.
  - SpecializationToCommonQuotients: §2 = 2.2 (so §2(c)(v) is 2.2(c)(v)).
  - SpecializationToCommonQuotientsPartII (its C2: §N(x) = N.m, x the m-th letter): §1(a) = 1.1, §1(c) = 1.3,
    §1(d) = 1.4, §1(e) = 1.5 (with (iii)), §2(b) = 2.2, §2(f) = 2.6, §2(h)(vii) = 2.8(vii), §2(i)(ii), (iv) =
    2.9(ii), (iv), §3 = 3.1 (with (i)–(iii)), §4(b) = 4.2, §4(d) = 4.4.
  - InterpolationByReferenceFlags ("RFL I"): §2 = 1.2, §9 = 3.9, §11 = 3.11, §14 = 3.14, §§15–18 = 4.15–4.18.
  - MinimalCostLifts: §2 = 2.2, §5 = 4.5, §6 = 4.6, §7 = 4.7. Its PartII: §3 = 1.3, §4 = 1.4.
  - Part I: §1(2) = 1.1, Definition (2); §2(2) = 1.2, Definition (2); §4 = 1.4; §6(1)–(3) = 1.6, Definitions (1)–(3);
    §6(a)–(b) = 1.6(a)–(b).
  - GraphConnectivityAndFlows §4.1 and OptimalTransport §10.4 are on main, as filed.
  - Suppliers that are board designs or briefs only are cited in the house form the gate accepts at design time
    (bare `Name id` on *Needs:* lines, signed in Dependencies), as the sibling designs do.
- **C4. P(1/2), never bare P.** The filed "effective prime count P" is P(1/2) of RankAndOrderOfVanishing §4.1 (PR #7620),
  as SpecializationToCommonQuotientsPartII's C1 and InterpolationByReferenceFlags' C2 correct. An archive carries it as
  data (RestrictionToSynchronizedIntervalsPartII §3.10(a)), and so does a fixture (SpecializationToCommonQuotientsPartII
  §1.1). So, as filed, it is never a separate hypothesis. No statement imports RankAndOrderOfVanishing 4.1(c); a remark
  may say that P(1/2) has the strength of the Riemann hypothesis.
- **C5. The class of place data and Passage.**
  - Correction: the filed "closed term for the class (the Remark of LocalDifferentsThroughEmbeddings §8)" is its
    §3.8(g), "the class holds" (T1, `placeAPI`). The Remark of §3.8 compares statements; it states no closed term.
  - 1.1(a) uses statement 7 of §3.8(b) only (the different bound). The design may cite LocalDifferentsThroughEmbeddings
    §3.8(b) statement 7 through §3.8(g).
  - G1 and G2 are written in the Status lines: "the filed form takes the class (Passage) as a hypothesis; §3.8(g)
    (SpecializationToCommonQuotientsPartIII §4.2) discharges it". The collection's Lean takes both as instance
    arguments (VF files: `variable [PlaceAPI]`; Tunnel/Stand: `[PlaceAPI] [SQ.Passage]`).
- **C6. Later parts are named only.** Parts III–IV prove 1.7, Definition (4). Soundness and Tight
  (SpecializationToCommonQuotientsPartII §§4.2, 4.4) and the joint optimum for one high and two low slots
  (InterpolationByReferenceFlagsPartVI) are inputs of their proofs. Name them in the Summary and under Downstream
  consumers only, never on a *Needs:* line or in Dependencies. The filed Scope sentence "The proof of this statement
  proceeds … from Soundness and Tight … and a response statement" goes to the Summary. This is
  SpecializationToCommonQuotientsPartII's C6: a later part named as proving something reads as a supplier edge.
- **C7. Statuses as filed.**
  - Definitions: 1.2, 1.3 (1)–(6), 1.4 Definitions 1–2, 1.5 (1)–(4), 1.6 Definition, 1.7 (1)–(4), 2.9 (1)–(10),
    3.16 (1)–(5), 3.17 (1)–(5). 1.7, Definition (4) is a Prop-valued statement; its Status says "a definition; its
    proof is in a later part of this roadmap" (C6).
  - T1: every filed statement, except Theorem 2 of 3.18 at (R2) and the Lemma of 3.18, which are T2 (the definability
    calculus: HyperfiniteLengthCategoriesPartV §4.16 gives outlines).
  - The filed T1/T2 meanings are written once in the Conventions.
- **C8. One word, one object** (Notation, once):
  - *output* (1.2) is not the output of a sweep of InterpolationByReferenceFlagsPartVI–VIII, a triple (x, π, Z);
  - *admissible input* (1.5 (4)) is the library's Ready; a *ready family* (MinimalCostLifts §4.6(b)) and HLC V's
    *ready* are other notions;
  - *bar* (3.17) is MinimalCostLifts' bar; not the free bars of RestrictionSpacesOfStationsPartII §1.5;
  - *charge*: χ_r (2.9 (9)) equals the charge of the bar of r (3.17(a)); HyperfiniteLengthCategoriesPartVI §4.14's
    charge_s is another notion;
  - *D* is the relative rank (leakage) of HyperfiniteLengthCategoriesPartIII; Part I's lens drive is also written D
    (Part I 2.12): use another letter for one of them if both appear;
  - *hi* is the high slot; the lens map hiOn, and hi′ in (J4), are other objects; lo(s), hi(s) are the two regions;
  - *r* is a region from 2.9 on and the scale r of main(z) among scales, as filed; *d* is the scale of main(z) and
    d(a; U) the clipped degree, as filed;
  - *allowance(s)* (1.3 (6)) is a number; *leakage allowances* b(s, p) (1.4, Definition 1) are a system;
  - *budget* only for maps between bundles (InternalWeakCurves 4.21); the library's field name budget in Dawn is (D7);
  - *tax′* is the fixture's tax (SpecializationToCommonQuotientsPartII §1.5), *tax* that of SlotBundlesOfStations §4.15;
  - *pool(s, hi)* is an object (InterpolationByReferenceFlags §4.16(a)), *Pool(s)* its volume view (1.6);
  - *near-minimiser* (1.7 (2)) is a predicate; PreparationAtComplexPlacesPartIII's near word is another object;
  - *brisk* is a precision (2.9 (1)) and a predicate on subobjects (2.9 (10)), as filed;
  - library names: the score grid is dial, a near-minimiser is Forecast, compatible is Dawn, the rail contract is Rails,
    the test on P is Tune, the action on the high slot is hear. The README uses the filed words.
- **C9. The acceptance test.**
  - Neither headline is statable at the pins: archives, flags, outputs, views, bars and legality are board objects, in
    neither Mathlib nor Tau Ceti. The module docstring says so.
  - `Suggested.lean` states G3 (2.11(i)) at the pins, with `sorry`:
    1. the tolerant form: L a lattice; K with `[AddCommGroup K] [LinearOrder K] [IsOrderedAddMonoid K]`; T ≤ M two
       `AddSubgroup K` with `(T : Set K).OrdConnected` and `(M : Set K).OrdConnected`; f : L → K with, for all a, b,
       some t ∈ T with 0 ≤ f a + t and some t ∈ T with f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b + t; then f a, f b ∈ M imply
       f (a ⊔ b) ∈ M and f (a ⊓ b) ∈ M;
    2. the exact form: for `TauCeti.IsSubmodular f` with 0 ≤ f, f (a ⊔ b) ≤ f a + f b and f (a ⊓ b) ≤ f a + f b.
  - Optional, as a check of the filed computation of 1.3(a)–(c) over ℝ: for A > 0 and N ≥ 1, the points −A + k·(A/N)
    with k ≤ 2N lie in [−A, A]; k = N gives 0 and k = 2N gives A.
  - Imports: the Mathlib modules used (Algebra/Group/Subgroup/Defs, Order/Interval/Set/Defs, Algebra/Order/Monoid/Defs
    or what elaboration needs) and `TauCeti.Order.Lattice.Submodular`, never all of Mathlib; no sorry'd data, no
    `set_option`.
- **C10. Wording for unmerged suppliers.** For suppliers with only a triage brief or a blocked design, write "plans" or
  "is planned to state", never present-tense ownership. The accepted HyperfiniteLengthCategories designs and the
  RestrictionToSynchronizedIntervalsPartII package are in the merge order: cite them by name and id.

## Final targets

Notation as in the filing (its "Notation" paragraph), with the ids of C1 and C3. z is an archive
(RestrictionToSynchronizedIntervalsPartII §3.11(c)); main(z), hi, wick, the menu, X(s), V(x), the printing and the
scales G, u, r, h, d are those of main(z); f = QS_40000001 is the scale of vf. Filed §N(x) = L.N(x). The library
locators are files of OAI26lib under RankCircuits; every one was checked (C2).

**Headline H1 — the statement of simultaneous vertical restriction (1.7, Definition (4); filed §7(4)).** Given the class
of place data (outright by G1), it is the proposition: for every archive z, every testable internal type I of the lowest
universe (HyperfiniteLengthCategories §3.8) and every legal family (X_i)_(i∈I) of flags on X(hi), there is a legal
family (o_i)_(i∈I) of outputs for z (1.2) such that o_i is produced from X_i for every i for which X_i is an admissible
input. Its clauses, all defined in this part:
- *admissible input* (1.5 (4)): X has box A = Q_1100; energy(X) ≤ res(Q_3000) (energy of InterpolationByReferenceFlags
  §3.11(a) for vf); for every OK spectator matrix P with ht(P)/n ≤ 1/Q_38000000 and P ⊗ 1 Full, the integrated leak
  val leak_w(X, X) along w = ver(hi, P ⊗ 1) is tiny at QS_35000000;
- *produced* (1.7 (3)): o is compatible, and (P1) every slot s of the low palette has a near-minimiser on the score grid
  for (X, o, s), and (P2) height_x(K_x) ≤ₐ energy(X) at mist for every Wide x;
- *compatible* (1.4, Definition 2): the twelve laws (D1)–(D12), with one system of leakage allowances (J1)–(J4) for (D8)
  common to all levels;
- *near-minimiser on the score grid* (1.7 (2)): (F1) on the score grid; (F2) every cut has scaled cost at most
  res(Q_4200); (F3) nd(F, Y_s) =ₐ 0 at mist; (F4) Φ_(s,X)(F) ≤ₐ Φ_(s,X)(T) at mist for every flag T of box A, with
  Φ_(s,X)(T) = cost_s(T) + nd(poolLow(T), poolHigh(X))²/2 (1.7 (1)).

Library: VF/Producer.lean (outlook, Forecast, Produced, the class Producer), VF/Dawn.lean, VF/Cost.lean. Status: a
definition; its proof is in a later part of this roadmap (C6). Comparison: M1 Theorem 4.14 (pp. 123–124).

**Headline H2 — the rail contract holds (3.18, Theorem 2; filed §18).** Given the class of place data and Passage
(SpecializationToCommonQuotientsPartII §3.1):
- (R1) for every archive z, the hot category of main(z) has wealth (HyperfiniteLengthCategoriesPartV §3.14(a));
- (R2) for every archive, side, probe I and legal family (r_i)_(i∈I) of regions of z on that side, the bars of the r_i
  form a ready family (MinimalCostLifts §4.6(b));
- (R3) the bar of every region is good (MinimalCostLifts §4.5(a)): this is Theorem 1, (G1)–(G7) at g = gS;
- (R4) for every region r, matrix A of main(z) with price(A) ≺ wick at gS and automorphism w of X(σ_r) with map
  ver(σ_r, A): ε_r(w(U)) =ₐ ε_r(U) at gS for every U ≤ X(σ_r).

Library: Tunnel/Tariff.lean (Region.bar, bar_charge, the class Rails), Tunnel/Stand.lean (stand, stood). Status: T1,
T2 at (R2). Only (R3) uses Passage.

**The other filed items** are final targets at the filed generality and status (C7). The filed text states them; they
are not repeated here.

| Id | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1 | diff(p) ≼ 1 off q; standard primes; fix(z); setup_m(z), (e); torque, vb, vf | definitions; T1 | VF/Setups (diffStaff, numStd, neMainQ, sepStd, fixture, logBound, squareAt, torque, vb, vf) |
| 1.2 | §2 | outputs, their law, legality of the constructor and projections, the zero | definitions; T1 | VF/Output (Output, legal_mk, legal_Y, legal_K, Y_zero, K_zero, the instances) |
| 1.3 | §3 | A, mist, pin, the score grid, (a)–(e), Sized, Wide, allowance | definitions; T1 | VF/Config (amplitude, mist, pin, dawnStep, dial, dial_mesh, dial_zero, dial_card, dial_box, Sized, Wide, Wide.sized, allowance) |
| 1.4 | §4 | the menu is light; leakage allowances; compatible outputs; (a), (b) | definitions; T1 | VF/Dawn (campLight, Junction, Dawn, Dawn.stable, boxY, boxK) |
| 1.5 | §5 | height on a section, energy, scaled cost, admissible inputs; Remark | definitions | VF/Cost (sectionCost, highCost, lowCost, Ready) |
| 1.6 | §6 | Pool(s); (a)–(f): error, hits, crossing, tests, paying primes, coat | definition; T1 | VF/Pool (Pool, legal_Pool, pool_error, pool_num, poolCross, pool_hits_num, pool_test, pool_pays, pool_coat); Lens/Stencil (Eligible) |
| 1.7 | §7 | Φ, near-minimisers, produced, H1 | definitions | VF/Producer |
| 1.8 | §8 | (a)–(c) budgets between sec(μ_s) and S(s, 0, base); μ_s·ν_s ≤ tax′(s) | T1 | VF/Entry (sec_base, base_sec, vol_tax) |
| 2.9 | §9 | brisk, regions, σ_r, υ_r, β_r, send_r, body, ε_r, χ_r, brisk for r; (a)–(c) | definitions; T1 | VF/Region (brisk, Flank, Region, slot, unit, slot_good, unit_ok, base, base_pos, send, body, expense, charge, charge_eq, Brisk, lReg, hReg) |
| 2.10 | §10 | (a)–(h): order of the precisions, scales of vf, the geometry (g1)–(g5), tax′ small | T1 | VF/Ranges |
| 2.11 | §11 | (a)–(h): ε(⊥) = 0, submodularity at f and brisk, brisk subobjects; G3 as (i) | T1; (e)–(h) given Passage | VF/Expense |
| 2.12 | §12 | (a)–(h): the pool's unit, weight, ratios, low lengths | T1 | VF/Ratio |
| 2.13 | §13 | (a)–(f): lengths under send_r | T1; (f) given Passage | VF/Length |
| 2.14 | §14 | (a)–(d): J ≤ rebate, the rebate as a gain, relative ranks | T1; (c), (d) given Passage | VF/Rebate (send_rebate, expense_rebate, Brisk.join, Brisk.leak) |
| 2.15 | §15 | (a), (b): automorphisms and vertical maps | T1 | VF/Sideways (expense_aut, expense_vertical) |
| 3.16 | §16 | gS, topS < G; Z(z), Z_g(z), the drop, view(s), view(hi) | definitions; T1 | Tunnel/Deck (the instances, Z, Zg, Zdrop, stageView, legal_stageView, High) |
| 3.17 | §17 | the bar of a region, spectator matrices, their action and test; (a); the rail contract | definitions; T1 | Tunnel/Tariff (Region.bar, legal_bar, bar_charge, SpectMat, hear, Tune, Rails) |
| 3.18 | §18 | Theorem 1, Theorem 2 (H2), the Lemma | Theorem 1 T1; Theorem 2 T2 at (R2); Lemma T2 | Tunnel/Stand (stand, stood); VF/RichRegion (rich_send, penalty_expense, penalty_charge) |

### General statements beside the filed ones (principle 3)

- **G1. The class of place data holds.** LocalDifferentsThroughEmbeddings §3.8(g) proves each of the nine statements of
  its §3.8(b) (T1; statement 7 through Tau Ceti's local different bound). Hence:
  - 1.1(a), (c) hold for every archive with no hypothesis; fix(z), setup_m(z) and vf are defined for every archive;
  - every statement of 1.3–1.7 and 2.9–3.18 filed "given the class of place data" holds without it;
  - 1.7, Definition (4) is a proposition with no hypothesis, and Theorem 2 of 3.18 needs Passage alone.
  The filed forms stay final targets as filed; each is the G1 form with one more hypothesis (C5).
- **G2. Passage holds, so the rail contract is a theorem.** SpecializationToCommonQuotientsPartIII §4.2 (the seventh headline
  of its brief, T1) proves, for every station and every setup over it, a carrier at every slot good at f and Passage, hence Soundness.
  With G1: 2.11(e)–(h), 2.13(f), 2.14(c)–(d) and Theorems 1 and 2 of 3.18 hold with no hypothesis, and the rail contract
  (3.17, Definition (5)) holds outright. Route: the filed routes, with the hypotheses discharged. If
  SpecializationToCommonQuotientsPartIII's design does not keep §4.2, G2 lapses and the filed forms stand.
- **G3. Tolerant sublattices of a submodular function (new clause 2.11(i)).** Let L be a lattice, K a linearly ordered
  additive commutative group and T ⊆ M two order-convex additive subgroups of K. Write x ≤_T y if x ≤ y + t for some
  t ∈ T. Let f : L → K with 0 ≤_T f(a) for every a and f(a ⊔ b) + f(a ⊓ b) ≤_T f(a) + f(b) for all a, b. Then
  {a : f(a) ∈ M} is closed under ⊔ and ⊓.
  - Route (T1): −t ≤ f(a ⊔ b) ≤ f(a) + f(b) − f(a ⊓ b) + t′ ≤ f(a) + f(b) + t′ + t″, both bounds lie in M, and M is
    order-convex; the same with ⊔ and ⊓ exchanged.
  - Exact case T = 0: a nonnegative f with `TauCeti.IsSubmodular f` has f(a ⊔ b), f(a ⊓ b) ≤ f(a) + f(b).
  - Filed 2.11(g) is the case K = R_G, M (resp. T) the elements whose value is moderate (resp. tiny) at brisk
    (HyperfiniteLengthCategoriesPartII §§1.1, 2.6), and f = ε_r, with 2.11(c′) and (e) as the two hypotheses.
  - Compare GraphConnectivityAndFlows §4.1 (`TauCeti.IsSubmodular.isSublattice_minimizers`: minimisers of a submodular
    function form a sublattice), another statement. The natural home of G3 is that section. It stays an own clause here
    (the filing asks for no addition), with one sentence saying where it would belong.
- **G4. 1.8 for bare fixtures.** SpecializationToCommonQuotientsPartII's G1 defines bare fixtures and setups (without
  P(1/2)). 1.8(a)–(c) hold for every bare fixture of every station by the filed route, which uses base, canon, extra and
  tax′ = tax + extra·self and never P(1/2). If that design does not adopt bare fixtures, G4 lapses.

No other filed statement is a special case of a more general one that the sources support:
- 1.1–1.6 and 2.9–2.15 are statements about one archive's named sizes; their generality is the archive's.
- 2.11(c), 2.14(b) and 2.15(a) are already instances of general laws they cite (InternalWeakCurves §§3.13(c)–(d), 4.21;
  SpecializationToCommonQuotientsPartII §2.9(iv)).
- 1.7 (1) has the form of a Moreau–Yosida penalty at time step 1 (OptimalTransport §10.4; `TauCeti.moreauYosida`), but
  its values lie in R_G and its distance is taken on images in the pool. The filing states no identification of the two,
  and none is needed. It stays a comparison.

## Suppliers

All are on the board or in an open pull request, except the two on main. Ids by C3.

- **SimultaneousVerticalRestriction** (Part I, base; brief on board main, no design yet): 1.1 Definition (2) (P ⊗ 1);
  1.2 Definition (2); 1.4(a)–(d) and Test(E, p); 1.6 Definitions (1)–(3), (a)–(b) (the low palette, δ, Good at
  QS_20000000).
- **HyperfiniteLengthCategories I–VI** (accepted designs; ORDER 528–534): I 2.5 transfer, 3.8 testable types and probes,
  4.9–4.12 laws, plots and legality; II 1.1 orders of magnitude, 1.2 scales, 2.6 R_G, val and res, 4.12 residue sums,
  5.14 Q_i and QS_i; III 2.7(d), 3.9, 3.14(b) dim and relative rank; IV 1.1–1.2 grains, flags and boxes, 2.6(b) lifts,
  2.7 the leak along a map, 4.12 fitting; V 2.5(c) penalties, 2.8(b), 3.11(a) petit, 3.12(c) rich, 3.13(b)
  penalty-like, 3.14(a), (c) wealth and full stock, 4.16(c) rich flags; VI 3.10 volume views and nd.
- **ExtractionOfGaussianFlags** (PR #9330): 3.10(d) line(a, r, n) and meshes.
- **RestrictionSpacesOfStations I–III** (PRs #9131, #9230, #9112): I 1.5(a)–(b) station fields, unnormalised ht and
  price, num and log; 1.6(a)–(b) slots; 1.7(b)–(c) self > 0, h < G; 3.12 ⊆ₐ. II 1.1(b)–(c) live slots and widths; 1.2(b)–(c)
  price, scalar, Pass; 1.4(b) V(x) and X(s) = V(μ_s); 2.7 the printing; 3.9 (1) ev(s, μ_s) = id. III 1.2(d) diff ≥ 0,
  and diff = 0 off Ram.
- **LocalDifferentsThroughEmbeddings** (PR #9539): 3.8(b) statement 7; 3.8(g) for G1.
- **RestrictionToSynchronizedIntervals** (PR #9486): 4.12(b)–(c) solvency, full stock, wealth, compact C. Its PartII
  (board package, ORDER 656): 1.2 gS, topS; 3.8(a)–(b) the staff and log dg; 3.9(a)–(b) the camp, the menu, wick, the
  high slot; 3.10(a)–(b) filings with P(1/2), lanes; 3.11(c) archives.
- **EllipticCurveEnvironments** (PR #9292): 4.12 (𝔅, ℓ, C, p ≤ C on 𝔅); 4.13(b)–(c) adequate fields, jobs.
- **SlotBundlesOfStations** (blocked design): 2.6 sec(x); 3.13(d); 3.14(c) paint; 4.15(a)–(f) width budgets, tax and
  the critical slot.
- **HorizontalLengthAndPrimeStencils** (blocked design): 1.1(c) the side lo, hits, E, vol, Reads; 3.3(a)–(b) stable
  subobjects.
- **InternalWeakCurves I–II** (blocked designs): I 2.6 clipped degree and speeds, 3.12 rebates, 3.13(c)–(d) grading,
  4.21 budgets; II 2.12 the station curve is graded.
- **SpecializationToCommonQuotients I–III** (blocked designs): I 2.2(a), 2.2(c)(v) the corrected roof and grading; II as
  in the table (fixtures, remote primes, base and coat, tax′, roof(k), body, budgets of vertical maps, ports and budgets
  in general, Passage with (i)–(iii)); III 4.2 for G2 only.
- **InterpolationByReferenceFlags** (blocked design): 1.2(a), (c)(3)–(4) dg and its laws; 3.9 nd; 3.11(a) energy,
  hEnergy; 3.14(a)(1), (3) units at a scale and grid(A); 4.15(a), (c), (d) hits and pool crossings (4.15(d) needs
  P(1/2), carried by the archive); 4.16(a)–(c) the pool, its maps, volume and ratios; 4.17(a)–(b) leak constants;
  4.18(a)–(c) lengths and rebates on the pool.
- **MinimalCostLifts I–II** (designs #47009 blocked, #47010 available): I 2.2(a) envelopes (comparison in 1.7), 4.5(a)
  bars, charges and good bars (G1)–(G7), 4.6(a)–(b) ready families, 4.7(b)–(d) tracks and tubes; II 1.3(b) drops, 1.4(c)
  refinement and its drop.
- **On main:** GraphConnectivityAndFlows §4.1 (submodularity); OptimalTransport §10.4 (comparison).
- **Mathlib** (pinned; checked): `AddSubgroup`, `Set.OrdConnected` (Order/Interval/Set/Defs), `IsOrderedAddMonoid`,
  `LinearOrder`, `Lattice` for G3. Mathlib has no convex-subgroup structure; G3 is phrased with `Set.OrdConnected`.
- **Tau Ceti** (pinned; checked): `TauCeti.IsSubmodular` (Order/Lattice/Submodular, defined for `[Add K] [LE K]`) for G3
  and 2.11; `TauCeti.moreauYosida` (Analysis/GradientFlow/MoreauYosida/Basic) as a comparison in 1.7. Neither library
  has G3 or any object of this part.
- **Additions.** None. The filing asks no supplier for an addition. G3's general home would be GraphConnectivityAndFlows
  §4.1; it stays an own clause (G3).
- **Order and cycles.** This roadmap comes after all the suppliers above, after Part I, and after
  SpecializationToCommonQuotientsPartIII if G2 is adopted. None of them cites this part except as a consumer (checked in
  their filings and briefs), so there is no cycle.

## Consumers

Five open board targets cite this part by filed id. Inside the family it is "Part II", outside it "SVR II". Their
designs translate by C1. All five are filed targets only: write "is planned to cite" (C10).
- **SimultaneousVerticalRestrictionPartIII** (#46491): §§3(3), (4), (5), (6), (a), (c), (d); 4; 5, 5(4); 6(a), (c);
  7, 7(1)–(4); 8(b); 9, 9(4), (b), (c); 10(a), (c)–(f), (h); 11, 11(a), (e), (f); 12(h); 13(d), (e); 14(b); 18 ((R2)
  and the Lemma).
- **SimultaneousVerticalRestrictionPartIV** (#46554): §§1(1), (2), (c); 2; 4 ((D4) and all twelve laws, (D8)); 5(3),
  (4); 6(b), (c), (d); 7(1)–(4); 11(c); 12(c); 15(b); 17(2). It proves 1.7, Definition (4) (its second headline).
- **SimultaneousTranslatedFlagsPartVI** (#46808): §§2–5, 3(3), 3(5), 4 (Definition 2), 5(1).
- **SmoothedRampStatesPartIII** (#47025): §16, Definition (1), and 16(a).
- **CalibrationOfShiftedHeightPartII** (#47029): §§1, 1 Definition (2) (torque), 2, 3, 4 Statement (b), 5, 7(4),
  17(5), 18 Theorem 2.

Every id they cite exists in the filed text (checked). Through Parts III–IV the family's end goals are the collection's
statements on zeros and ranks (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing), named only. G1 and G2 change none of
these citations: the filed forms remain, and the G forms specialise to them. CalibrationOfShiftedHeightPartII takes the
rail contract "given place data and Passage"; with G1–G2 its design may drop both hypotheses.

## Sources

| Key | Work | Locators | Licence, status |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, December 19, 2026 edition (M1); openai/math at commit 25d68c0, `preprints/…/paper.pdf` | standing hypotheses before Definition 4.11 (p. 122); Theorem 4.14, head and (L) (p. 123), (R) (pp. 123–124), (G) (p. 124); Definition 5.10 (p. 316); Definitions 5.11, 5.13 (p. 317); Proposition 5.14 (p. 318) | author-page (Apache-2.0 repository of the authors), certified |
| OAI26lib | OpenAI, the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits at commit 25d68c0 | VF/{Setups, Output, Config, Dawn, Cost, Pool, Producer, Entry, Region, Ranges, Expense, Ratio, Length, Rebate, Sideways, RichRegion}, Tunnel/{Deck, Tariff, Stand}; located only: VF/RichPool, Lens/Stencil, Trop/Defs | author-page, certified |

Both are recorded in `packages/SimultaneousVerticalRestrictionPartII/sources.toml` (0 problems under `sources check`),
under the keys the sibling manifests use. Every text needed was read legally; nothing is requested. M1 and the library
are machine-written and unrefereed. M1 is a comparison only (C2). G3 needs no source: its route is two lines.

## Risks

- **R1. Merge order.** Eleven suppliers are board-only and not in ORDER.txt: Part I, MinimalCostLifts I–II,
  SpecializationToCommonQuotients I–III, InterpolationByReferenceFlags, SlotBundlesOfStations,
  HorizontalLengthAndPrimeStencils and InternalWeakCurves I–II. This roadmap can enter the merge order only after them.
  Until they are roadmap pull requests, the section check reports their citations as UNRESOLVED: sequencing, not a
  defect (C3 house form). Layer 1 needs Part I, SpecializationToCommonQuotientsPartII, InterpolationByReferenceFlags,
  SlotBundlesOfStations, HorizontalLengthAndPrimeStencils and InternalWeakCurves I–II (MinimalCostLifts only as a
  comparison in 1.7); Layer 2 adds SpecializationToCommonQuotients (Part I); Layer 3 adds MinimalCostLifts I–II; G2 adds
  SpecializationToCommonQuotientsPartIII.
- **R2. A thin acceptance test.** Neither headline is statable at the pins (C9). `Suggested.lean` states G3 (and
  optionally the grid check). If a gate refuses a test that states no headline, the docstring says why.
- **R3. G1 and G2 rest on other roadmaps.** LocalDifferentsThroughEmbeddings §3.8(g) is T1 at the head of #9539 and in
  its board package. SpecializationToCommonQuotientsPartIII §4.2 is a triage headline only (its design is blocked).
  If either is dropped, the filed forms (given the class, given Passage) remain the final targets and G1 or G2 lapses.
- **R4. Supplier ids can move.** The board-only suppliers may renumber when designed (C3 follows their briefs' C1).
  RestrictionSpacesOfStationsPartII's 1.4 is "Motors, chassis and sheets", and the filed §4(b) is its clause (b), where
  V(x) and X(s) are defined (checked at #9230). Recheck every id at design time.
- **R5. T2 items.** Theorem 2 at (R2) and the Lemma of 3.18 rest on HyperfiniteLengthCategoriesPartV §4.16(c), whose
  routes are outlines there; they stay T2, as filed.
- **R6. P(1/2).** Archives carry P(1/2) as data (C4), a hypothesis of the strength of the Riemann hypothesis. This part
  never proves that an archive exists, and it imports no statement of P(1/2).
- **R7. Source quality.** M1 and the library are machine-written and unrefereed. Every route goes through the cited
  roadmaps. All 142 filed library locators land on their declarations at commit 25d68c0, and none of the 22 files read
  contains `sorry`, `admit` or an axiom.
