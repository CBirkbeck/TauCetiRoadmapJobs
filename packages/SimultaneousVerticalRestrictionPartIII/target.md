Verdict: part-ii
Name: SimultaneousVerticalRestrictionPartIII
Base: SimultaneousVerticalRestriction
Owner: none

# Simultaneous vertical restriction, Part III: reduction to the setup mesh, exact mesh minimisers, rounded response cores and the output of a core with eleven of the twelve laws

Filed as board issue #46491. The design reads the whole filed text in
`packages/SimultaneousVerticalRestrictionPartIII/filed.md`. This brief records the verdict and binds the design to the
conventions C1–C12 and the general statements G1–G4 below. The report
(`reports/TARGET-SimultaneousVerticalRestrictionPartIII.md`) records the searches and the checks.

The most important items:
- **Verdict.** This is Part III of the family SimultaneousVerticalRestriction. Part I (#46177) holds the tools. Part II
  (#46287) states vertical restriction (Part II 1.7, Definition (4)), the regions and the rail contract. This part
  opens the proof, as Part II's brief assigns. Part IV (#46554) completes it: it proves (D4) and assembles the
  statement, citing this part by filed id. Nothing on main, at an open head, in a board package or in either pinned
  library owns these objects.
- **C1. Keep the filed numbering.** Part IV cites 28 distinct filed ids of this part, down to clauses (§§1(a), 6(f), 12(e),
  15(b), (d), 16(c), 17(a)–(g), 18(b), 19(c), 20(b), (e)). Ids are `L.k`, with k the filed number:
  Layer 1 = 1.1–1.8, Layer 2 = 2.9–2.16, Layer 3 = 3.17–3.20.
- **Three headlines, as filed.** H1 = 1.6(f) (reduction to admissible inputs on the setup mesh). H2 = 2.15(b)–(d)
  (rounded response cores, and a near-minimiser at every slot of the low palette). H3 = Layer 3: the output of a
  rounded core satisfies (D1)–(D3), (D5)–(D12) and (P2).
- **G1, G2. The hypotheses are discharged elsewhere.** The class of place data holds (LocalDifferentsThroughEmbeddings
  §3.8(g)). Soundness holds (SpecializationToCommonQuotientsPartIII §4.2). Tight holds given Soundness
  (SpecializationToCommonQuotientsPartIV §6.2). The joint optimum holds given both (InterpolationByReferenceFlagsPartVI
  §11(d), filed id). So H2 and H3 hold with no hypothesis. The filed conditional forms stay final targets.
- **G3, G4. Two lattice statements at the pins** (new clauses 1.2(e), 1.5(c)). G3 is the square identity of 1.2(d)
  for any modular function on a lattice. G4 says that a submodular function minus c times the square of a modular one
  satisfies the submodular inequality with the gain c·δ²/2 on pairs where the modular one takes equal values.
  `Suggested.lean` states both.
- **R1.** Most suppliers are board briefs or blocked designs and are outside the merge order. One is
  InterpolationByReferenceFlagsPartVI (#46420), whose triage is under way, so its ids are not fixed yet. None of them
  cites this part, so there is no cycle.

| Supplier | Board / PR | Order | Used here (filed form; README ids by C3) |
| --- | --- | --- | --- |
| SimultaneousVerticalRestriction (Part I, base) | target #46177, brief on board main; design #47932 blocked | not in ORDER | §6, Definition (5), (b) |
| SimultaneousVerticalRestrictionPartII | target #46287, brief on board main; design #47947 blocked | not in ORDER | §§1(2), 2, 3(3)–(6), (a), (c), (d), 4, 5, 5(4), 6(a), (c), 7(1)–(4), 8(b), 9, 9(4), (b), (c), 10(a), (c)–(f), (h), 11(a), (e), (f), 12(h), 13(d), (e), 14(b), 18 |
| HyperfiniteLengthCategories | accepted design | 530 | §§8–10 |
| HyperfiniteLengthCategoriesPartII | accepted design | 528 | §§1, 2(c), (d), 6(a), (b), 12(b), (c), 14(b), (c) |
| HyperfiniteLengthCategoriesPartIII | accepted design | 531 | §14(b) |
| HyperfiniteLengthCategoriesPartIV | accepted design | 532 | §§2, 3, 3(b), 4(d), 5(f), 6(a), 7, 10(a), 12(a) |
| HyperfiniteLengthCategoriesPartV | accepted design | 533 | §§8(b), 10(f), 11(a), 13(b), 14(c), 16(a)–(d) |
| HyperfiniteLengthCategoriesPartVI | accepted design | 534 | §§1–2, 2(b), 6(e), 9(a), 10 |
| ExtractionOfGaussianFlags | PR #9330 | 627 | §10, (b), (c) |
| RestrictionSpacesOfStations | PR #9131 | 625 | §§6(a), (b), 7(b)–(d) |
| RestrictionSpacesOfStationsPartII | PR #9230 | 636 | §§1(b), (c), 2(a)–(c), 7, 9 (1), (8), (9), 11 (6), (15), 15 (4), (12) |
| RestrictionSpacesOfStationsPartIII | PR #9112 | 637 | §2(a), (b) |
| LocalDifferentsThroughEmbeddings | PR #9539 | 638 | §8(b); and its §3.8(g) for G1 |
| RestrictionToSynchronizedIntervals | PR #9486 | 644 | §§1(c), 8(a)–(c), 9(c), 12(b), (c) |
| RestrictionToSynchronizedIntervalsPartII | board package | 656 | §§2, 9(b), 10(a), 11(c) |
| SlotBundlesOfStations | design #45331, blocked | not in ORDER | §§6(b), 14(c), 23(d) |
| HorizontalLengthAndPrimeStencils | design #47802, blocked | not in ORDER | §3(a), (b) |
| InternalWeakCurves, its PartII | designs #43396, #43399, blocked | not in ORDER | I §§4(a), 10, 12(a), (b), 13, 21; II §12 |
| SpecializationToCommonQuotientsPartII | design #47855, blocked | not in ORDER | §§1(a)–(f), 2(b), 3(i), (iii), 4(a)–(d) with Tight (1)–(7), 5(a)(i), (iii), (b)(iii), (iv), (c), (d) |
| SpecializationToCommonQuotientsPartIII, PartIV | designs #47884, #47885, blocked | not in ORDER | III §4(b), IV §6(b): for G2 only |
| InterpolationByReferenceFlags | design #47862, blocked | not in ORDER | §§1(b)(1), 8(c), (d)(2), 9, 9(a), (b), 11(a), (b)(1), (c), 12(c)(5), (7), 14(a)(1), (3), (b), 16(b)(5) |
| InterpolationByReferenceFlagsPartVI | target #46420, claimed; no brief yet | not in ORDER | §10 (trios, teams, responses, the joint optimum); §11(d) for G2 |
| GraphConnectivityAndFlows | main | — | §4.1 (comparison in 1.5; home of G3–G4) |

## Scope

**Why `part-ii`.**
- The filing is the third of four parts of the roadmap SimultaneousVerticalRestriction. The base is Part I (board
  issue #46177, triaged `design`, brief at `packages/SimultaneousVerticalRestriction/target.md`). Part II (#46287,
  triaged `part-ii`, brief at `packages/SimultaneousVerticalRestrictionPartII/target.md`) states the theorem (1.7,
  Definition (4)). Its brief (Boundaries; C6) puts the proof in Parts III–IV. This part starts where Part II stops
  and supplies in the same direction. It uses Part II's statement, outputs, laws, costs, admissible inputs, regions and
  the Lemma of 3.18, and Part I's low palette and s₀ (Part I 1.6). Part IV uses this part. Neither Part I nor Part II
  uses it.
- The base is named as in the family's other later parts (the Part I name, as the Part II brief and the other
  Part III briefs on the board do).
- The filed name is free. No roadmap on main, no open roadmap pull request and no other board package uses it.

**Not a duplicate.** I searched main, every open head (`roadmaps grep`, 17 phrases), the board packages, the filed
texts of the open targets and both pinned libraries, by object (report, §2):
- nearness of flags at a scale, the tilted squared distance, the corrected cost, the setup mesh;
- exact mesh minimisers, admissible mesh inputs, runs, the balance of a run, fuel;
- shifted cores, jumps, cell costs, rounded cores, tracking, rounded response cores, crossing mass;
- the output of a core, fees, purses and pockets, the twisted entry maps, heights on sections.
None is owned elsewhere. The near objects are owned elsewhere and cited here, or compared (C11).

**No merge.** I compared the target with every open target and design on the board by object, reading the issue
bodies as data (report, §1):
- **SimultaneousVerticalRestrictionPartIV** (#46554) is the next part of this roadmap. It proves the spectator law
  (D4) by short units and a descent, and it assembles 1.7, Definition (4) of Part II. It cites this part's sections
  and restates none of them.
- **InterpolationByReferenceFlagsPartVI** (#46420) owns trios, teams, responses and the joint optimum. This part cites
  them (2.9–2.11, 2.15). Parts VII–VIII of that roadmap (#46490, #46622) have exact reference minimisers on a grid
  and their nearness, for another objective in another setting (C11).
- **SmoothedRampStatesPartIII** (#47025) §2 files nearness ≈_g for points of an arena object (library
  RC/Flags/Near.lean). The flag relation of 1.1 (library Hazy, through nd) is its reading at unit points. The two are
  separate declarations in the collection, and neither route uses the other. The overlap is one relation: a
  comparison, not a shared theory (C11).
- **SpecializationToCommonQuotients II–IV, InterpolationByReferenceFlags, SlotBundlesOfStations,
  HorizontalLengthAndPrimeStencils, InternalWeakCurves I–II, Parts I–II** are suppliers. Their briefs list this part
  as a consumer, or the filing cites them by section.
- **CalibrationOfShiftedHeightPartII** (#47029) cites Part IV §13(b), the theorem, and nothing of this part.

**What this part owns.** Three layers, as filed. The order inside each is the one the dependencies force.
- **Layer 1, from the setup mesh to near-minimisers (1.1–1.8).**
  - 1.1 nearness ≈_g of flags.
  - 1.2 the tilted squared distance gc_r on arenas and on flags (G3 is 1.2(e)).
  - 1.3 charges under meet and join; the floor of a charge.
  - 1.4 g₀, the setup mesh M(z) = grid(A) of vf, and rounding at g₀ and at mist.
  - 1.5 the corrected cost Ψ and its approximate submodularity with gain (G4 is 1.5(c)).
  - 1.6 reduction to admissible mesh inputs, **H1 = 1.6(f)**.
  - 1.7 exact mesh minimisers: legal families of them, and their bounds and payment.
  - 1.8 from an exact mesh minimiser to a near-minimiser on the score grid.
- **Layer 2, the joint response and its rounding (2.9–2.16).**
  - 2.9 pairs of low slots and their trio τ_p.
  - 2.10 runs and fuel.
  - 2.11 the balance of a run.
  - 2.12 shifted cores X⁺, the jump, the cell cost, rounding.
  - 2.13 rounded cores (K1)–(K4).
  - 2.14 tracking, and the comparison of two rounded cores.
  - 2.15 rounded response cores, **H2 = 2.15(b)–(d)**.
  - 2.16 crossing mass and rounded cuts.
- **Layer 3, the output of a rounded core (3.17–3.20), H3.**
  - 3.17 out(Z), with (D1), (D2), (D3), (D5), (D6), (D9), (D10), (D11).
  - 3.18 fees, purses, pocket(s), with (D7).
  - 3.19 the twisted entry maps e_(s,p) and the leakage allowances, with (D8).
  - 3.20 heights on sections, with (D12) and (P2).

**Boundaries.**
- Not here: (D4), the assembly of Part II 1.7, Definition (4), and the theorem that it holds. They are Part IV, named
  only (C6).
- Not here: Soundness, Tight and the joint optimum, and their proofs. They are definitions of
  SpecializationToCommonQuotientsPartII (4.2, 4.4) and of InterpolationByReferenceFlagsPartVI (§10), and their proofs
  are SpecializationToCommonQuotientsPartIII 4.2, SpecializationToCommonQuotientsPartIV 6.2 and
  InterpolationByReferenceFlagsPartVI §11(d). This part takes them as hypotheses, as filed (G2).
- This part restates no law of a flag, a grain, a pick, an arena, a pool, a portrait, a setup or a region. It cites
  them.
- M1 Theorem 4.14 and its §5.1 are comparisons, never route inputs (C2).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Number the sections `### L.k`, with the filed number k as minor id: 1.1–1.8 (filed §§1–8), 2.9–2.16 (§§9–16),
    3.17–3.20 (§§17–20).
  - Keep every clause letter, every numbered definition and every named condition: (K1)–(K4) of 2.13; Part II's
    (A1)–(A3), (F1)–(F4), (P1)–(P2), (D1)–(D12), (J1)–(J4) by their Part II names. So filed §6(f) is 1.6(f), §15(d) is
    2.15(d) and §17(e) is 3.17(e).
  - New clauses take the next free letter: G3 is 1.2(e) and G4 is 1.5(c). G1 and G2 add no id. Each is a sentence in
    the Status of the sections it lifts.
  - The Conventions of the README carry the table filed §k ↦ L.k once, so that Part IV's design can translate.
- **C2. Locators.**
  - M1 (key OAI26BSD) is cited by printed number and printed page, never by a filed "l." number (those are lines of
    the filer's own extraction). Pages, read from the running heads:
    - Theorem 4.14, (R) pp. 123–124, (G) and its clause (2) p. 124;
    - §5.1, the proof of Theorem 4.14, pp. 299–316: §5.1.2.5 (rounding the input by a common threshold; groups of slots
      and masks) p. 310; Definitions 5.8 and 5.9 p. 312; the average at a fixed competitor p. 313; resampling one
      group and bounded differences p. 314; §5.1.2.6, heights of the induced filtrations, pp. 314–316.
  - The filed paragraph "Relation to the manuscript" becomes Comparison paragraphs of 1.6, 1.7, 2.10, 2.12, 2.15,
    2.16, 3.17, 3.19 and 3.20, one claim each, with these pages.
  - The library (key OAI26lib, openai/math at commit 25d68c0, folder lean/OAI/NumberTheory/RankCircuits) is cited by
    file path and declaration name, names unbackticked, lines never README locators. All 154 filed `:line` locators
    land on declarations (report, §4). The final-targets table names them.
- **C3. Supplier ids.** Each family supplier keeps its filed number as minor id. I checked this against their designs'
  headings or their briefs' C1/C2. Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`:
  - HyperfiniteLengthCategories: §§8–10 = 3.8, 4.9, 4.10.
  - HyperfiniteLengthCategoriesPartII: §1 = 1.1, §2(c), (d) = 1.2(c), (d), §6 = 2.6, §12 = 4.12, §14 = 5.14.
  - HyperfiniteLengthCategoriesPartIII: §14(b) = 3.14(b).
  - HyperfiniteLengthCategoriesPartIV:
    - §2 = 1.2 (flags, legal families of grains);
    - §3 = 1.3 (cut maps; (b) box maps);
    - §4(d) = 1.4(d) (shift, clip);
    - §5(f) = 2.5(f) (levelwise comparison of integrals);
    - §6(a) = 2.6(a) (lifts);
    - §7 = 2.7 (tr, over, d₁, leaks);
    - §10(a) = 3.10(a);
    - §12(a) = 4.12(a) (fitting a scale).
  - HyperfiniteLengthCategoriesPartV:
    - §8(b) = 2.8(b); §10(f) = 2.10(f) (tangents);
    - §11(a) = 3.11(a); §13(b) = 3.13(b); §14(c) = 3.14(c);
    - §16(a)–(d) = 4.16(a)–(d) (rich flags).
  - HyperfiniteLengthCategoriesPartVI:
    - §§1–2 = 1.1–1.2, with §2(b) = 1.2(b) (the joint calculus);
    - §6(e) = 2.6(e) (sorting);
    - §9(a) = 3.9(a) (projection of rich families);
    - §10 = 3.10 (volume views, unit points, nd, ntr, the volume unit).
  - ExtractionOfGaussianFlags ("EGF I"): §10 = 3.10. Its (b) gives cells and integrals, (c) picks, rounding, fineness and
    minimising picks, and (d) meshes and line(a, r, n).
  - RestrictionSpacesOfStations: §6 = 1.6; §7 = 1.7.
  - RestrictionSpacesOfStationsPartII: §1 = 1.1; §2 = 1.2; §7 = 2.7; §9 = 3.9; §11 = 3.11; §15 = 3.15. Page items keep
    their numbers: §9 (8) is 3.9 (8), §11 (15) is 3.11 (15), §15 (12) is 3.15 (12).
  - RestrictionSpacesOfStationsPartIII: §2(a), (b) = 1.2(a), (b).
  - LocalDifferentsThroughEmbeddings ("LDE I"): §8(b) = 3.8(b); the class holds = 3.8(g) (C5).
  - RestrictionToSynchronizedIntervals: §1(c) = 1.1(c); §8 = 3.8; §9(c) = 3.9(c); §12 = 4.12.
    Its PartII: §2 = 1.2 (fixed sizes, anchorFreq); §9(b) = 3.9(b); §10(a) = 3.10(a); §11(c) = 3.11(c).
  - SlotBundlesOfStations: §6 = 2.6; §14 = 3.14; §23 = 5.23.
  - HorizontalLengthAndPrimeStencils ("HPS I"): §3 = 3.3.
  - InternalWeakCurves: §4 = 1.4, §10 = 2.10, §12 = 3.12, §13 = 3.13, §21 = 4.21. Its PartII: §12 = 2.12.
  - SpecializationToCommonQuotientsPartII. Its brief's C2 is §N(x) = N.m, with x the m-th letter:
    - Layer 1: §1(a)–(f) = 1.1–1.6;
    - §2(b) = 2.2; §3 = 3.1, with (i)–(iii);
    - Layer 4: §4(a) = 4.1, §4(b) = 4.2, §4(c) = 4.3, §4(d) = 4.4, with Tight's (1)–(7);
    - Layer 5: §5(a) = 5.1, §5(b) = 5.2, §5(c) = 5.3, §5(d) = 5.4, sub-items kept.
    The filed whole-section "SCQ II §1" (Needs of §§14, 20) is narrowed to what the routes use. That is 1.2 (dim space
    = res(len), T ≤ len) and 1.1 (the scales).
  - SpecializationToCommonQuotientsPartIII: §4(b) = 4.2. SpecializationToCommonQuotientsPartIV: §6(b) = 6.2. Both
    briefs' C1.
  - InterpolationByReferenceFlags ("RFL I"). Its brief's C1 is L.k = filed §k:
    - §1 = 1.1; §8 = 2.8; §§9, 11, 12, 14 = 3.9, 3.11, 3.12, 3.14; §16 = 4.16.
    - So §14(a)(3) is 3.14(a)(3), §12(c)(7) is 3.12(c)(7) and §16(b)(5) is 4.16(b)(5).
  - InterpolationByReferenceFlagsPartVI ("RFL VI"): filed ids §10 and §11(d) until its brief fixes a scheme (R2).
  - Part I: §6 = 1.6, its Definition (5) (s₀) and (b) (Good at QS_20000000).
  - Part II: L.k by its brief's C1. §1(2) = 1.1, Definition (2) (vf); §§2–8 = 1.2–1.8; §§9–15 = 2.9–2.15;
    §18 = 3.18. So §7(4) is 1.7, Definition (4), §12(h) is 2.12(h), and §18 (R2) is Theorem 2 of 3.18 at (R2).
  - Suppliers that are board designs or briefs only are cited in the form the gate accepts at design time, as the
    sibling designs do. That is the bare `Name id` on *Needs:* lines and the signed form in Dependencies.
- **C4. P(1/2), never bare P.** The filed "archive carrying the effective prime count (RSI II §§10(a), 11(c))" is
  P(1/2) of RankAndOrderOfVanishing §4.1, carried as data (RestrictionToSynchronizedIntervalsPartII §3.10(a)), as Part
  II's C4 has it. It is never a separate hypothesis. No statement imports RankAndOrderOfVanishing 4.1(c).
- **C5. The class of place data.** The filed "LocalDifferentsThroughEmbeddings §8(b) and Remark" is corrected as in Part
  II's C5:
  - §3.8(b) defines the class;
  - §3.8(g) proves that it holds (T1, `placeAPI`);
  - the Remark of §3.8 compares statements and states no closed term.
  The class enters only through vf (Part II 1.1). Every VF/Forge file except Hazy, GlazeCost and Crossing has
  `[PlaceAPI]` as an instance argument (report, §4). Hazy, GlazeCost and Crossing are general results on flags and
  arenas, and need no class. G1 records the discharge.
- **C6. Part IV is named only.** Part IV proves (D4) and assembles Part II 1.7, Definition (4). Name it in the Summary
  and under Downstream consumers only, never on a *Needs:* line or in Dependencies. The filed sentence "The
  continuation proves spectator invariance (D4) and assembles Part II §7(4)" goes to the Summary.
  SpecializationToCommonQuotientsPartIII 4.2, SpecializationToCommonQuotientsPartIV 6.2 and
  InterpolationByReferenceFlagsPartVI §11(d) appear only in the G2 sentences of the Status lines and in the Scope
  sentence that names them. They are real suppliers of the G2 forms (no cycle: report, §3).
- **C7. Statuses as filed.**
  - Definitions: 1.1, 1.2, 1.4 (M(z)), 1.5 (Ψ), 1.6 (admissible mesh input), 1.7 (exact mesh minimiser), 2.9 (pair,
    constants, τ_p), 2.10 (run, fuel), 2.11 (gap_i), 2.12 (lag, ridge, X⁺, jump, cell cost), 2.13 (rounded core), 2.14
    (tracks), 2.15 (rounded response core), 3.17 (out), 3.18 (fee, purse, pocket), 3.19 (t₀, e_(s,p), red_p) and 3.20
    (γ).
  - T1: every filed statement, each cited section taken at the status it has in its own part. Write the filed list of
    outlines (T2) there once, with ids:
    - HyperfiniteLengthCategoriesPartV 4.16 and Part II 3.18 (the Lemma, and the image step of (R2)) in 1.7(a);
    - RFL I 3.9(a), (b) in 1.1, 1.2, 2.16; RFL I 4.16(b) in 1.5, 1.6; RFL I 3.14(b) in 1.7(c);
    - RFL I 3.11(b), (c) in 2.10–2.14; RFL I 2.8(d) and 3.12(c) in 2.14;
    - SpecializationToCommonQuotientsPartII 1.4 in 3.17, 3.19; its 5.1–5.4, except 5.1(i), in 2.13, 3.17, 3.20;
    - HyperfiniteLengthCategoriesPartVI 3.9(a) (1.7(a)) and InternalWeakCurvesPartII 2.12 (3.19, 3.20), which are T1
      there given clauses that are outlines.
  - The filed meanings of T1 and T2 are written once in the Conventions. So is "every theorem restated here has a
    declaration with a closed term at its Source line; the class of place data, Passage, Soundness, Tight and the joint
    optimum are instance arguments there". The joint optimum is the class VFSweep of SQ/Trio.
- **C8. One word, one object** (Notation, once):
  - *≈_g* (1.1) is a relation on flags. RestrictionSpacesOfStationsPartIII's "x ≈_G y" is =ₐ at v(G) on numbers.
    SmoothedRampStatesPartIII §2's ≈_g is on points of an arena (C11).
  - *pair*: a pair of low slots (2.9) is not HyperfiniteLengthCategoriesPartIV 3.10(c)'s pairing pair(X, Y). Never
    write pair(·, ·) for the former.
  - *p*: the filing writes p for a pick (EGF I 3.10(c)), for a pair of low slots (2.9) and for an internal prime
    (3.18–3.19). Give the pick and the pair letters distinct from primes.
  - *u*: a pick of the score grid (2.12, 2.15, 2.16) is not the station scale u (RSS I 1.7(c)). Rename the pick.
  - *W*: the width scale W of vf is not the flags W of 1.1(b), 2.12 (jump(W, X)) and 2.15(a). Rename the flags.
  - Scales against other objects, kept as filed and written once:
    - *T*: the scale T, against competitor and response flags T;
    - *h*: the scale h, against the legal function h of 1.8(a);
    - *d*: the scale d, against the clipped degree d(a; U), the arena distance d and the fineness d of 1.1(c);
    - *C*: C = Q_4100 (Layer 3), against C_τ (2.9) and the cold category C.
  - *δ*: Part I 1.6's number δ = wick^(1/10) (2.9) is not the discrepancy δ(V, U) (3.20(c)).
  - *run* (2.10) is not SpecializationToCommonQuotientsPartIV 5.2's runs of gates.
  - *tracks* (2.14) is a predicate, not MinimalCostLifts' tracks and tubes.
  - *pocket(s)* (3.18) is a number, not a pocket scale (RestrictionToSynchronizedIntervals 4.12(a)).
  - *sound*: a sound weak curve (InternalWeakCurves 1.4, used in 3.19(b)) is not Soundness
    (SpecializationToCommonQuotientsPartII 4.2).
  - *live*: a live slot (RestrictionSpacesOfStationsPartII 1.1) is not a live coefficient. A live coefficient is a
    unit at g (RFL I 3.14(a)(1)), the sense of the trio fields of RFL VI §10.
  - *hi, lo*: the high slot hi, the regions hi(s), lo(s) (Part II 2.9), the ends hi s, lo s of a grain
    (HyperfiniteLengthCategoriesPartIV 1.1) and the lens maps hiOn, loOn are different objects.
  - *mesh*: the setup mesh M(z) (1.4) is a grain. "s has mesh (a, b, d, e)" (EGF I 3.10(d)) is a property.
  - *output*: Part II 1.2's outputs, not the output of a sweep of RFL VI–VIII.
  - *u_V* is HyperfiniteLengthCategoriesPartVI 3.10's volume unit, cited, not defined anew (the filed "New here" says u_V
    "is" it).
  - Library names, written once. The README uses the filed words:
    - inputs = Wind, flags on X(s) = Snow, poolLow = rise, poolHigh = fall;
    - Φ = outlook, Ψ = proxy, g₀ = gust, M(z) = wheel;
    - admissible mesh input = Sleet, exact mesh minimiser = Frost;
    - X⁺ = bump, the cell cost = strike;
    - rounded core = Kindled, tracking = Ash, rounded response core = Fired;
    - out = extract, γ = globalHeat;
    - t₀ = twist, e_(s,p) = glint, red_p = gleam;
    - the score grid = dial, the joint optimum = VFSweep.
- **C9. The acceptance test.**
  - None of H1–H3 is statable at the pins. Archives, flags, cores, outputs, setups and legality are board objects, in
    neither Mathlib nor Tau Ceti. The module docstring says so.
  - `Suggested.lean` states G3 and G4 at the pins, with `sorry`:
    1. G3: K a field with (2 : K) ≠ 0 (or a linearly ordered field), L a lattice, t : L → K with
       t (a ⊔ b) + t (a ⊓ b) = t a + t b for all a, b. If t a = t b, then
       t (a ⊓ b)² + t (a ⊔ b)² = t a² + t b² + (t (a ⊔ b) − t (a ⊓ b))²/2.
    2. G4: K a linearly ordered field, L a lattice, φ : L → K with `TauCeti.IsSubmodular φ`, t as in G3 and c : K. Put
       Ψ = φ − c·t². If t a = t b, then Ψ (a ⊓ b) + Ψ (a ⊔ b) + c·(t (a ⊔ b) − t (a ⊓ b))²/2 ≤ Ψ a + Ψ b.
  - Optional: the pointwise form of 1.2(b). For r, a, b, c in a linearly ordered field with |a|, |b|, |c| ≤ r and
    b ≤ c: 0 ≤ ((c − a)² − (b − a)²)/2 + 2r(c − b) ≤ 4r(c − b).
  - Imports: `TauCeti.Order.Lattice.Submodular` and the Mathlib modules used (ordered fields, lattices), never all of
    Mathlib. No sorry'd data, no `set_option`.
- **C10. Wording for unmerged suppliers.** For suppliers with only a triage brief, a blocked design or no brief, write
  "plans" or "is planned to state", never present-tense ownership. The accepted HyperfiniteLengthCategories designs,
  the open roadmap pull requests and the RestrictionToSynchronizedIntervalsPartII package are in the merge order: cite
  them by name and id.
- **C11. Near objects: compared, not restated, not merged.**
  - SmoothedRampStatesPartIII §2 (filed; library RC/Flags/Near.lean) relates points of an arena object when val d
    is tiny at g. The relation of 1.1 is its reading at unit points: nd is d of unit points (HLC VI 3.10).
    1.1(a), (b) are then the cases of its (a) and (c).
    - 1.1 keeps the filed route, through HyperfiniteLengthCategoriesPartVI only. Hazy and Near are separate
      declarations, and Hazy does not import Near.
    - A Comparison sentence names SmoothedRampStatesPartIII §2.
    - If that roadmap is earlier in the merge order when this design is written, 1.1(a), (b) may cite its §2(a), (c)
      at unit points instead.
  - InterpolationByReferenceFlagsPartVII §10 (references: exact minimisers of another objective on a grid S₁₀) and
    InterpolationByReferenceFlagsPartVIII §6 (their nearness) are instances of the same pattern for tableaux, not of
    1.7 or 1.1. InterpolationByReferenceFlagsPartVI §7(c) (rounding a target without raising energy) is another
    rounding. 1.6(c), 2.12(c) and 2.15(a) take their minimising
    picks from EGF I 3.10(c) directly.
  - The exact submodular inequality on a lattice (GraphConnectivityAndFlows §4.1; `TauCeti.IsSubmodular`) is compared
    in 1.5, as filed. 1.5(a) is approximate, restricted to paid flags of equal normalised trace, and carries a gain. It
    is not an instance. G4 is the exact lattice statement behind its route.
- **C12. Instances, not restatements.** These filed statements are instances of supplier statements, and the routes
  say so:
  - 1.6(c), 2.12(c), 2.15(a) of the minimising-pick clause of EGF I 3.10(c);
  - 1.8(a) of RestrictionToSynchronizedIntervals 3.8(b), with the mass floor res(A/Q_3500) of the score grid;
  - 2.16(a), (b) of its 3.8(c), (a).
  They stay own clauses, because they carry this part's constants.

## Final targets

Notation as in the filing (its "Notation" paragraph), with the ids of C1 and C3. z is an archive
(RestrictionToSynchronizedIntervalsPartII §3.11(c)), carrying P(1/2) (C4). main(z), hi, wick, the menu, X(s), V(x) and
the scales are those of main(z). vf is the setup of Part II 1.1, with scales g < f < W. A = Q_1100 is the amplitude.
mist < gS < brisk < pin < g₀ = QS_35000000 < g. An input is a flag on X(hi), and a core is a flag on space(vf).

**H1 — reduction to the setup mesh (1.6(f); filed §6(f)).** Suppose that, for every archive z and every testable
internal type I of the lowest universe (HyperfiniteLengthCategories §3.8), every legal family (X_i) of inputs has a
legal family (o_i) of outputs (Part II 1.2), with o_i produced from X_i (Part II 1.7 (3)) whenever X_i is an
*admissible mesh input*: an admissible input (Part II 1.5 (4)) that lies on the setup mesh M(z) = grid(A) of vf (RFL I
3.14(a)(3)). Then simultaneous vertical restriction (Part II 1.7, Definition (4)) holds.
- Route: 1.6(d), (e) and the minimising picks of EGF I 3.10(c) over M(z) ∪ r_i.
- Library: VF/Forge/Cool.lean (Sleet, cool_high, cool_produced, producer_of_sleet).
- Status: T1. No Passage, Soundness, Tight or joint optimum is used; the class of place data only through vf (G1).

**H2 — rounded response cores and near-minimisers at every low slot (2.15(b)–(d); filed §15).** I is a testable
internal type of the lowest universe.
- (b) Given Soundness and the joint optimum: every legal family (X_j) of inputs over I has a legal family (Z_j) of
  cores, with Z_j a rounded response core for X_j whenever X_j is an admissible mesh input. A *rounded response core*
  for X is round_u Z for a run (X, Y, Z, R, T) of a pair of low slots (2.10) and a pick u of the score grid
  minimising the cell cost c_(Z,R) on every cell (2.12). It is a rounded core (2.13(a)).
- (c) Given also Tight: for slots s, t of the low palette, an admissible mesh input X and exact mesh minimisers F at s
  and F′ at t for X (1.7), some rounded core for X tracks F at s and F′ at t (2.14).
- (d) Given Soundness, Tight and the joint optimum: let Z be a rounded response core for X, o an output and s a slot of
  the low palette with (Z, Y_s) a portrait at s (RFL I 3.12). Then there is a near-minimiser on the score grid for X, o
  and s (Part II 1.7 (2)). With 3.17(e), which makes (Z, Y_s) a portrait for o = out(Z), this is (P1) of Part II
  1.7 (3) at every slot of the low palette.
- Library: VF/Forge/Fired.lean (Fired, Fired.kindled, strike_pick, fire, fuse, Fired.forecast).
- Status: T1 (C7).

**H3 — eleven laws and the height clause for the output of a rounded core (Layer 3; filed §§17–20).** Let Z be a
rounded core for X (2.13; (K1)–(K4)) and (Y, K) = out(Z). Here Y_s and K_x are the box maps between −A and A of Z under
loose(s, ·) and source(x, ·) (HyperfiniteLengthCategoriesPartIV 1.3(b)). Given Soundness and Tight, out(Z) satisfies
these laws of Part II 1.4, Definition 2, and (P2) of Part II 1.7 (3):

| Law | Section |
| --- | --- |
| (D1), (D2) | 3.17(a) (no hypothesis) |
| (D3), (D6), (D10) | 3.17(f) |
| (D5) | 3.17(c) (no hypothesis) |
| (D7) | 3.18(b) |
| (D8) | 3.19(c): the purses of Z are a system of leakage allowances |
| (D9) | 3.17(d) (no hypothesis) |
| (D11) | 3.17(g) |
| (D12) | 3.20(b) |
| (P2) | 3.20(e): height_x(K_x) ≤ₐ energy(X) at mist for every Wide x |

(D4) is Part IV's (C6). Library: VF/Forge/{Extract, Pocket, Sheen, Up}.lean. Status: T1 (C7).

**The other filed items** are final targets at the filed generality and status (C7). The filed text states them; they
are not repeated here. Every library locator below was checked (report, §4).

| Id | Filed | Content | Status | Library (RankCircuits/VF/Forge) |
| --- | --- | --- | --- | --- |
| 1.1 | §1 | ≈_g; (a) equivalence, weakening, nd₁; (b) squares; (c) rounding on a fine grain; (d) leaks | definition; T1 | Hazy (Hazy, refl, symm, trans, weaken, nd₁, eq, ndsq, round, leak) |
| 1.2 | §2 | gc_r on arenas and flags; (a) sorting, (b) bounds, (c) through a cut map, (d) trace squares; G3 as (e) | definitions; T1 | GlazeCost (glazeCost, glazeCost_sort, glazeCost_mono, glazeCost_tr, Flag.glazeCost, CutMap.glazeCost_sort, Flag.ntr_sq_sort) |
| 1.3 | §3 | (a), (b) charges under ⊓, ⊔; (c) floor of a charge, given Passage | T1 | ChargeSort (cap_brisk, charge_rebate, charge_sort, forge_expense, forge_nonneg, forge_floor) |
| 1.4 | §4 | g₀; M(z); (a) sizes and boxes; (b) rounding at g₀; (c) at mist | definition; T1 | Temperatures (gust, pin_gust, wheel, wheel_hazy, box_dial, dial_hazy) |
| 1.5 | §5 | Ψ and its identity; (a) approximate submodularity with gain; (b) Ψ =ₐ Φ at gS; G4 as (c) | definition; T1 | Proxy (Wind, Snow, rise, fall, proxy, proxy_eq, proxy_sort, rise_ntr, proxy_close) |
| 1.6 | §6 | admissible mesh inputs; (a)–(e); H1 = (f) | definition; T1 | Cool (outlook_round, outlook_cool, cool_low, Sleet, cool_high, cool_produced, producer_of_sleet) |
| 1.7 | §7 | exact mesh minimisers; (a) legal families; (b) bounds; (c) payment, given Soundness | definition; T1 | Frost (Frost, exists_frost, box, outlook_mesh, optimal, height, paid_mesh, Sleet.paid, Frost.paid) |
| 1.8 | §8 | (a) cut bound from a lift; (b), (c) given Passage: expenses, a near-minimiser | T1 | Forecast (dial_extract, dial_expense, Frost.forecast) |
| 2.9 | §9 | pairs, constants alpha_H, alpha(s), kappa, lever; τ_p; (a) a trio; (b) C ≤ Q_4100; (c) err/wick tiny at mist | definitions; T1 | Pair (Pair, αH, weight, αL, tilt, lever, trio, trio_C, error_small) |
| 2.10 | §10 | runs, fuel; (a) given Soundness and the joint optimum; (b) given Passage; (c) given Tight | definitions; T1 | Run (Core, Run, sweep, fuel, high_floor, lever_nonneg, high_fuel) |
| 2.11 | §11 | gap_i; (a)–(c) balance; (d) T_i ≈_mist Y_i, given Passage and Tight | definition; T1 | Sublimate (gap, finance, melt, balance, gap_ge, gain, fuel_le, low_hazy) |
| 2.12 | §12 | lag, ridge, X⁺, jump, cell cost; (a)–(e) | definitions; T1 | Reload (lag, ridge, bump, bump_box, bump_cut, jump, bump_jump, strike, round_less, round_clean, round_portrait, round_gain, round_fuel, round_jump) |
| 2.13 | §13 | rounded cores (K1)–(K4); (a); (b) debt bounds, given Passage and Tight | definition; T1 | Kindled (spark, Kindled, Run.kindled, box, scaled, debt) |
| 2.14 | §14 | tracks; (a) clean bound, heights; (b), (c) given Soundness; (d) given Soundness and Tight | definition; T1 | Ash (clean_cut_bound, Kindled.height_mod, Ash, Kindled.glue, ash_forward, Run.ash) |
| 2.15 | §15 | rounded response cores; (a) legal picks; H2 = (b)–(d) | definition; T1 | Fired |
| 2.16 | §16 | (a)–(c) crossing mass and rounded cuts | T1 | Crossing (cross_lag, jump_cut, crossing) |
| 3.17 | §17 | out(Z); (a)–(d); (e)–(g) given Tight (and Soundness) | definition; T1 | Extract (extract, onY, onK, cutY, cutK, res, vx, portrait, stable31, ev, lengthY, loss_bound, lengthK) |
| 3.18 | §18 | fee, purse, pocket; (a); (b), (c) given Tight and Soundness | definitions; T1 | Pocket (flipSum, fee, purse, pocket, fee_le, budget_pair, sum_purse) |
| 3.19 | §19 | t₀, e_(s,p), red_p; (a); (b) given Tight; (c) given Tight and Soundness | definitions; T1 | Sheen (twist, glint, gleam, glint_pair, glint_fee, glint_bot, Kindled.junction) |
| 3.20 | §20 | γ; (a); (b)–(e) given Tight and Soundness | definition; T1 | Up (globalHeat, globalHeat_bound, section_upper, budgetK, high_delta, high_global, section_high, critical_cost, height) |

Located only: SQ/Trio.lean (Trio, Team, Response, the class VFSweep: the joint optimum) and SQ/Clean.lean (clean
subobjects).

### General statements beside the filed ones (principle 3)

- **G1. The class of place data holds.** LocalDifferentsThroughEmbeddings §3.8(g) proves the nine statements of its
  §3.8(b) (T1). With Part II's G1, vf, M(z), the score grid and every object of this part are defined for every
  archive. No statement here needs the class. Each Status line where the Lean has `[PlaceAPI]` says so (C5).
- **G2. Soundness, Tight and the joint optimum hold, so H2 and H3 hold outright.**
  - Discharges:
    - SpecializationToCommonQuotientsPartIII §4.2 proves Soundness (with Passage) for every station and every setup
      (its brief's headline 7, T1).
    - SpecializationToCommonQuotientsPartIV §6.2 proves Tight given Soundness (its headline, T1).
    - InterpolationByReferenceFlagsPartVI §11(d) (filed id) proves the joint optimum given Soundness and Tight.
  - Hence every filed statement "given Passage / Soundness / Tight / the joint optimum" holds with no hypothesis:
    - Layer 1: 1.3(c), 1.7(c), 1.8(b), (c);
    - Layer 2: 2.10(a)–(c), 2.11(d), 2.12(e), 2.13(b), 2.14(b)–(d), 2.15(b)–(d);
    - Layer 3: 3.17(e)–(g), 3.18(b), (c), 3.19(b), (c), 3.20(b)–(e).
  - In particular:
    - every legal family of inputs has a legal family of rounded response cores (2.15(b));
    - for o = out(Z) of a rounded response core Z, every slot of the low palette has a near-minimiser on the score grid
      for (X, o, s) (2.15(d), 3.17(e));
    - out(Z) of every rounded core satisfies (D1)–(D3), (D5)–(D12) and (P2).
  - Route: the filed routes, with the hypotheses discharged.
  - Form: one sentence in each Status line ("the filed form takes X as a hypothesis; Y discharges it"). The filed forms
    stay final targets as filed. If one of the three discharges is dropped by its design, the corresponding part of G2
    lapses (R4).
- **G3. Squares of a modular function on a lattice (new clause 1.2(e)).**
  - Statement: let L be a lattice, K a field with 2 ≠ 0 (every ordered field, R_G among them) and t : L → K modular,
    t(a ⊔ b) + t(a ⊓ b) = t(a) + t(b). If t(a) = t(b), then t(a ⊓ b)² + t(a ⊔ b)² = t(a)² + t(b)² + δ²/2, with
    δ = t(a ⊔ b) − t(a ⊓ b).
  - Route (T1): with p = t(a ⊓ b), q = t(a ⊔ b) and s = t(a) = t(b): p + q = 2s, so p² + q² = ((p + q)² + (q − p)²)/2
    = 2s² + δ²/2.
  - Filed 1.2(d) is the case L = flags on V, t = ntr. ntr is modular by HyperfiniteLengthCategoriesPartIV 2.7(a) and
    HLC VI 3.10(c), and nd₁(X, Y) = ntr(X ⊔ Y) − ntr(X ⊓ Y).
- **G4. Submodular minus a modular square gains (new clause 1.5(c)).**
  - Statement: let L be a lattice, K a linearly ordered field, φ : L → K submodular (`TauCeti.IsSubmodular φ`), t as in
    G3 and c ∈ K. Then Ψ = φ − c·t² satisfies Ψ(a ⊓ b) + Ψ(a ⊔ b) + c·δ²/2 ≤ Ψ(a) + Ψ(b) whenever t(a) = t(b).
  - Route (T1): submodularity of φ, and G3 for the squares. No sign of c is needed.
  - This is the exact lattice statement behind the route of 1.5(a). There, φ is the corrected sum of 1.3(b) and
    1.2(c), which is submodular only approximately, at f, on paid flags of box A. Hence 1.5(a) is not an instance
    (C11).
  - G3 and G4 belong naturally to GraphConnectivityAndFlows §4.1 (submodularity). They stay own clauses here: the
    filing asks no supplier for an addition. Each carries one sentence saying where it would belong.

No other filed statement is a special case of a more general one that the sources support:
- 1.1(c), (d), 1.2(a)–(c) and 2.16 are already stated for any length category or arena at its scale.
- 1.3–1.8 and Layers 2–3 concern one archive's named sizes and setup, and their generality is the archive's.
- 1.6(c), 1.8(a), 2.12(c), 2.15(a) and 2.16(a), (b) are instances of general supplier statements (C12).
- The arena form of 1.1 is SmoothedRampStatesPartIII §2's (C11).

## Suppliers

Ids by C3. All the suppliers are on the board or in an open pull request, except GraphConnectivityAndFlows, which is on
main.
- **SimultaneousVerticalRestriction** (Part I, base; brief on board main): 1.6, Definition (5) (s₀) and (b), with its
  Definitions (1)–(4) (δ, the low palette).
- **SimultaneousVerticalRestrictionPartII** (brief on board main):
  - 1.1, Definition (2) (vf); 1.2 outputs; 1.3 (3)–(6), (a), (c), (d) (the score grid, Sized, Wide, the allowance);
  - 1.4 the twelve laws and leakage allowances; 1.5 energy, costs, admissible inputs (A1)–(A3);
  - 1.6(a), (c) pool crossings and the unit of X(s); 1.7 (1)–(4) Φ, near-minimisers, produced outputs, the statement;
  - 1.8(b) budgets;
  - 2.9 (4), (b), (c) regions, charges as lifts; 2.10(a), (c)–(f), (h) scales and geometry;
  - 2.11(a), (e), (f) the expense; 2.12(h) lengths through the pool; 2.13(d), (e) the unit of Pool(s);
  - 2.14(b) rebates;
  - 3.18, the Lemma and Theorem 2 at (R2) (penalties and richness, in 1.7(a)).
- **HyperfiniteLengthCategories I–VI** (accepted designs; ORDER 528–534):
  - I: 3.8 testable types, 4.9–4.10 legality.
  - II: 1.1, 1.2(c), (d) magnitudes and scales; 2.6(a), (b) R_G, val, res; 4.12(b), (c) residue sums; 5.14(b), (c)
    Q_i, QS_i.
  - III: 3.14(b) relative rank.
  - IV:
    - 1.2 flags and grains; 1.3, (b) cut maps and box maps; 1.4(d) shift and clip;
    - 2.5(f) levelwise comparison; 2.6(a) lifts; 2.7 tr, over, d₁, leaks;
    - 3.10(a) lifts of shifts; 4.12(a) fitting.
  - V: 2.8(b), 2.10(f) rewards and tangents; 3.11(a) petit; 3.13(b) penalty-like; 3.14(c) full stock; 4.16(a)–(d) rich
    flags.
  - VI: 1.1–1.2, (b) arenas and the joint calculus; 2.6(e) sorting; 3.9(a) projection of rich families; 3.10 volume
    views, unit points, nd, nd₁, ntr, nnorm, nowe, the volume unit.
- **ExtractionOfGaussianFlags** (PR #9330; ORDER 627): 3.10(b) cells, (c) picks, rounding, fineness, minimising picks, (d) meshes.
- **RestrictionSpacesOfStations I–III** (PRs #9131, #9230, #9112):
  - I: 1.6(a), (b) slots, μ/b ≤ ν ≤ μ/a; 1.7(b)–(d) the station scales.
  - II: 1.1(b), (c) live slots and widths; 1.2(a)–(c) matrices, price, scalar, Pass; 2.7 printings; 3.9 (1), (8), (9)
    the cold page; 3.11 (6), (15) the hot page; 3.15 (4), (12) the lens page.
  - III: 1.2(a), (b) integrality and coherence of vertical families.
- **LocalDifferentsThroughEmbeddings** (PR #9539): 3.8(b) the class; 3.8(g) for G1.
- **RestrictionToSynchronizedIntervals** (PR #9486):
  - 1.1(c) rich and two-way families in arenas; 3.8(a)–(c) cut bounds from a mass floor; 3.9(c) minimisation of
    penalty-like functions on a grain; 4.12(b), (c) solvent stations.
  - Its PartII (board package, ORDER 656): 1.2 fixed sizes (anchorFreq = Q_2000000); 3.9(b) wick and the high slot;
    3.10(a) filings with P(1/2); 3.11(c) archives.
- **SlotBundlesOfStations** (blocked design): 2.6(b); 3.14(c) the paint; 5.23(d) beams of lenses.
- **HorizontalLengthAndPrimeStencils** (blocked design): 3.3(a), (b) stable subobjects.
- **InternalWeakCurves I–II** (blocked designs):
  - I: 1.4(a) soundness of weak curves; 2.10 specialization; 3.12(a), (b) refunds; 3.13 grading; 4.21 pole budgets.
  - II: 2.12 the station curve is graded.
- **SpecializationToCommonQuotientsPartII** (blocked design):
  - 1.1–1.6 setups, the global slot, remote primes, base and coat, tax′, two tools;
  - 2.2 paying primes; 3.1 (i), (iii) Passage;
  - 4.1 space, globalSec; 4.2 Soundness (a definition); 4.3 sources, loss, debt, regular, clean;
  - 4.4 Tight (1)–(7) (a definition);
  - 5.1(i), (iii), 5.2(iii), (iv), 5.3, 5.4 the calculus.
- **SpecializationToCommonQuotientsPartIII, PartIV** (blocked designs): III 4.2 (Soundness holds), IV 6.2 (Tight given
  Soundness), for G2 only.
- **InterpolationByReferenceFlags** (blocked design):
  - 1.1(b)(1) far cuts; 2.8(c), (d)(2) the weave;
  - 3.9, (a), (b) normalised functionals; 3.11(a), (b)(1), (c) paid, clean and fixed flags, deficit, energy;
  - 3.12(c)(5), (7) portraits; 3.14(a)(1), (3), (b) units at g, grid(A), pitch, payment on a grid;
  - 4.16(b)(5) the volume unit of the pool.
- **InterpolationByReferenceFlagsPartVI** (target #46420, claimed; filed ids, R2): §10 trios, teams, responses, C_τ,
  err_τ, the joint optimum (a definition); §11(d) for G2.
- **On main:** GraphConnectivityAndFlows §4.1 (comparison in 1.5; G3–G4's natural home).
- **Mathlib** (pinned; checked): `Lattice`, `Field`, `LinearOrder`, `IsStrictOrderedRing`, for G3–G4. Neither library
  has a notion of a modular (valuation-type) function on a lattice; G3–G4 state modularity as a hypothesis.
- **Tau Ceti** (pinned; checked): `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean, defined for
  `[Add K] [LE K] [Lattice L]`) for G4 and the comparison in 1.5; `TauCeti.IsSubmodular.isSublattice_minimizers` is a
  different statement. Neither library has any object of this part.
- **Additions.** None. The filing asks no supplier for an addition.
- **Order and cycles.** This roadmap comes after every supplier above, after Parts I and II, and, for G2, after
  SpecializationToCommonQuotientsPartIII, PartIV and InterpolationByReferenceFlagsPartVI. None of them cites this part,
  except to list it as a consumer. I checked their filings and briefs, and the filed text of #46420. So there is no
  cycle.

## Consumers

One open board target cites this part by filed id: **SimultaneousVerticalRestrictionPartIV** (#46554), as "Part III".
It cites §§1(a), (b), 4(a), 5, 5(a), 6, 6(f), 7, 7(c), 9, 10, 12, 12(e), 15, 15(b), (d), 16(c), 17, 17(a), (c)–(g),
18(b), 19(c), 20(b), (e). Every one exists in the filed text (checked). Its design translates by C1. It is a filed
target only: write "is planned to cite" (C10).
- Through Part IV: CalibrationOfShiftedHeightPartII (#47029) cites Part IV §13(b), the theorem that vertical
  restriction holds.
- The family's end goals are the collection's statements on zeros and ranks (ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing), named only.
- G1–G4 change none of these citations: the filed forms remain, and the G forms specialise to them.
- The suppliers' briefs already list this part as a consumer: SpecializationToCommonQuotientsPartII–IV and
  InterpolationByReferenceFlags. InterpolationByReferenceFlags' brief omits 3.14(a), which 1.4 and 2.9 use (report,
  §7).

## Sources

| Key | Work | Locators | Licence, status |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, December 19, 2026 edition (M1); openai/math at commit 25d68c0, `preprints/…/paper.pdf` | Theorem 4.14 (R) pp. 123–124, (G) and (G)(2) p. 124; §5.1 pp. 299–316 (§5.1.2.5 p. 310; Definitions 5.8, 5.9 p. 312; pp. 313–314; §5.1.2.6 pp. 314–316) | author-page (Apache-2.0 repository of the authors), certified |
| OAI26lib | OpenAI, the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits at commit 25d68c0 | VF/Forge/{Hazy, GlazeCost, ChargeSort, Temperatures, Proxy, Cool, Frost, Forecast, Pair, Run, Sublimate, Reload, Kindled, Ash, Fired, Crossing, Extract, Pocket, Sheen, Up}; located only: SQ/Trio, SQ/Clean | author-page, certified |

Both are recorded in `packages/SimultaneousVerticalRestrictionPartIII/sources.toml` (0 problems under `sources
check`), under the keys the sibling manifests use. OAI26BSD has the same URL and sha256 as in Parts I–II. Every text
needed was read legally, and nothing is requested. M1 and the library are machine-written and unrefereed. M1 is a
comparison only (C2). G3 and G4 need no source: each route is two lines.

## Risks

- **R1. Merge order.** These suppliers are board-only and not in ORDER.txt: Parts I–II, SlotBundlesOfStations,
  HorizontalLengthAndPrimeStencils, InternalWeakCurves I–II, SpecializationToCommonQuotientsPartII,
  InterpolationByReferenceFlags and InterpolationByReferenceFlagsPartVI. For G2, add SpecializationToCommonQuotientsPartIII–IV.
  - This roadmap can enter the merge order only after them.
  - Until they are roadmap pull requests, the section check reports their citations as UNRESOLVED. That is sequencing,
    not a defect (C3 house form).
  - Layer 1 needs Parts I–II, SpecializationToCommonQuotientsPartII and InterpolationByReferenceFlags (1.3, 1.7, 1.8).
  - Layer 2 adds InterpolationByReferenceFlagsPartVI.
  - Layer 3 adds SlotBundlesOfStations, HorizontalLengthAndPrimeStencils and InternalWeakCurves I–II.
- **R2. InterpolationByReferenceFlagsPartVI has no brief yet.** Its triage (#46420) is under way. Its ids for §10 (the
  trio, the response clauses (1)–(4), C_τ, err_τ, the statement of the joint optimum) and §11(d) may change. The design
  rechecks them and translates by that brief.
- **R3. A thin acceptance test.** No headline is statable at the pins (C9). `Suggested.lean` states G3 and G4. If a gate
  refuses a test that states no headline, the docstring says why.
- **R4. G1 and G2 rest on other roadmaps.**
  - LocalDifferentsThroughEmbeddings §3.8(g) is T1 at #9539.
  - SpecializationToCommonQuotientsPartIII 4.2 and PartIV 6.2 are triage headlines whose designs are blocked.
  - InterpolationByReferenceFlagsPartVI §11(d) is filed only.
  - If any is dropped, the filed conditional forms remain the final targets, and that part of G1–G2 lapses.
- **R5. Supplier ids can move.** The board-only suppliers may renumber when they are designed. Recheck every id at
  design time, in particular:
  - Part II's numbered definitions;
  - SpecializationToCommonQuotientsPartII's N.m scheme;
  - SlotBundlesOfStations 5.23.
- **R6. T2 items.** The outlines listed in C7 stay outlines in their parts. This part's statements are T1 at the status
  of what they cite.
- **R7. P(1/2).** Archives carry P(1/2) as data (C4), a hypothesis of the strength of the Riemann hypothesis. This part
  never proves that an archive exists, and it imports no statement of P(1/2).
- **R8. Source quality and size.** M1 and the library are machine-written and unrefereed.
  - Every route goes through the cited roadmaps.
  - All 154 filed library locators land on declarations at commit 25d68c0. None of the 22 files read contains `sorry`,
    `admit`, an axiom or `native_decide`.
  - The part is dense: twenty sections, many explicit comparisons of Q_i (all from HyperfiniteLengthCategoriesPartII
    5.14 and RestrictionToSynchronizedIntervalsPartII 1.2). I spot-checked the numerical steps of 1.4, 2.9, 2.11–2.13,
    3.17, 3.18 and 3.20 and found no error (report, §6). The design should keep each comparison in its route.
- **R9. The shared nearness relation.** If SmoothedRampStatesPartIII's design claims the flag relation of 1.1 as well
  as the arena relation, one of the two designs must cite the other (C11).
