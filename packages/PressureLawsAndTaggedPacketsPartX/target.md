Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartX
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part X: tests at the stations of a desk, reports and the two gates on desks, the digit and layout supplies, and the proof of the gate step

This target was filed as board issue #40992. The filed text is in packages/PressureLawsAndTaggedPacketsPartX/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections G1–G10 below. The sections that matter most are:
- G1: the claims M1–M7 that Part V's brief moved to this part, and where they go;
- G2: the separation lemma of worlds stays in Part XI, so this part comes after Part XI;
- G6: chip systems without choice, which makes the constant of the gate step explicit.

## Scope

Part X belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. The parts and their state on 2026-12-22:
- Part I: roadmap pull request #7656 (head 4300cfd), position 61 of the merge order.
- Part II: design #42128 (submitted).
- Parts III and IV: designs #42514 and #42520 (available).
- Parts V and VI: targets #40909 and #40971, triaged (verdict part-ii; briefs `packages/PressureLawsAndTaggedPacketsPartV/target.md` and `packages/PressureLawsAndTaggedPacketsPartVI/target.md`), no design yet.
- Parts VII, VIII and IX: claimed targets #40973, #40984, #40990.
- Parts XI and XII: available targets #40995, #40999.

The filing gives the subjects of all twelve parts; the README names the other parts by title.

Part X restates material from the formal library OAI26lib, `lean/OAI/NumberTheory/RankCircuits`: the folders `Sharp/Test` and `Sharp/Payload`, the files `Sharp/Gates.lean`, `Sharp/Realize/{Barrier, Moves, Console}.lean`, and one lemma located in `DeskTheory/Vanish.lean`. It has four layers (names in G9):

1. **Tests at one radio** (filed §§1–6).
   - §1: rational ideals of `K ⊗ W(A_w)`, channels and their ports, slots; and (new clause, G1) frozen maps of a radio.
   - §2: tags of every order: the tag track and Tagged, with the passage to PowerTag at stations.
   - §3: read depths (gauge, digit, depth), the depth track and Paid, and the equivalence of Paid with hits.
   - §4: decoders at the prime 2 (and at every prime, G7(a)), noise and its hue, levels, and "frozen iff quiet".
   - §5: Routed, Seeded and Chord, the transfer of tags and depths along a route, and the collapse lemmas.
   - §6: gifts, Funded, and the purchase of free reads by a cold limit.
2. **Reports at stations, the console supply and the two gates on desks** (filed §§7–8).
   - §7: reports at stations, with the new clauses (d)–(g) of G1: a step is an upgrade, barriers give slopes, the moves, and the proof of ConsoleSupply.
   - §8: the seed gate and the perturbation gate on desks.
3. **The digit and layout supplies** (filed §§9–10).
   - §9: chip systems (G6), peeling, and the proof of DigitSupply.
   - §10: units, dyadic mixing, signed binary cells, parcels, Hartley approximation, and the outline of the proof of Layouts.
4. **The gate step** (filed §11).
   - The proof of Transmission (Part V's named statement), the gate step from its four premises, and the gate step itself with its constant.

**Imported by name and section, never restated.** The ids are in G5.
- *PressureLawsAndTaggedPackets* (Part I): 1.1, 1.3–1.10, 2.1–2.5, 2.8–2.10, 2.12.
- *PressureLawsAndTaggedPacketsPartIII*: §§4(b)–(c), 4(e), 7, 8, 9(a)–(b), 10, and the layer structures at every prime of its brief's G8.
- *PressureLawsAndTaggedPacketsPartIV*: §8(c), the tiling of `O_K` in Hartley coordinates and its radius `r_K`.
- *PressureLawsAndTaggedPacketsPartV*: §§3(b), 3(d)–(f), 4, 5(c), 6(a)–(c), 7(a)–(e), 8(b)–(c), 9(a)–(b).
- *PressureLawsAndTaggedPacketsPartVI*: §§3(d)–(e), 4(d), 5(e), 6, 12, 12(a).
- *PressureLawsAndTaggedPacketsPartVII*: §§5(a)–(b), 8(a), 9(a)–(d), 11(b), 12(a)–(b).
- *PressureLawsAndTaggedPacketsPartIX*: §§6(a), 6(c), 9(c), 9(e), 10(a)–(b), 10(e), 11(d).
- *PressureLawsAndTaggedPacketsPartXI*: §2(d), the separation of a forward world (G2).
- *Mathlib* (each checked at the pin): `IsCompact.finite_cover_balls`, `NumberField.Units.dirichletUnitTheorem.exists_unit`, `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `NumberField.Embeddings.card`, `NumberField.Embeddings.finite_of_norm_le`, `Ideal.absNorm_span_natCast`, `NumberField.InfinitePlace`, `NumberField.IsTotallyComplex`, `IsLocalization.mem_map_algebraMap_iff`, `Real.add_one_le_exp`, `Filter.Germ`.
- *Tau Ceti* (pinned library): `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (the isodiametric inequality), for the Check on the size of a chip system (G6).

**Boundaries.**
- *Definitions belong to the earlier parts.* Radios, stations, steps, barriers, consoles, Games, Digits, DigitSupply, layouts, Valid, Layouts, GateStep, GateStepAll, Transmission and ConsoleSupply are Part V's (its brief's G1 and G8). Upgrade, Free, SeedGate, designs, Good, Works, Gates and Engines are Part I 2.9–2.10. Tracks, hues and Like are Part VI §6; fuel is Part VI §12. This part proves statements about them.
- *The gate calculus is cited, not restated.* The tie, layers on a stage, Pure, the prefix relation, decoding and recovery, prefix fuel and the seed transaction are Part VII's. The reserve, vocabularies, the response table, supplies, upshots, the target width and the lane transaction are Part IX's. The filing recalls each clause it uses in one line; these recalls stay prose, never targets or `Suggested.lean` definitions beyond what a headline needs.
- *The separation of a forward world is Part XI's* (G2).
- *The terms of the prism statement and of Local are Part III's* (§§8, 10 there). §11 here only composes them.
- *No zero of a zeta function and no count of primes is used.* The statement P of RankAndOrderOfVanishing §4.1 is named only in the paragraph on the analytic input. Dirichlet's unit theorem enters only §10.
- *Words with other meanings.* G8 lists them; the README says once which object each word names here.

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues the family in the same direction. Part I states Engines (2.10). Part V states the gate step and its premises. Parts VI–IX supply the calculus on stages and at the prime 2. This part proves the premises and the gate step. Part I is the Base, by the board's convention for the later parts of a family (the briefs of Parts II–VI use it too).

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at open heads, and with Mathlib and Tau Ceti; the report gives the details. In short:
- *The siblings split the work with this part.*
  - Part V's brief assigns to this part the tests at stations, the terms of DigitSupply and Layouts, the proof of the gate step, and the claims M1–M7 of G1.
  - Part VI's brief names this part as the consumer of its §§5(e), 3(e), 4(d) (through M1, M5, M6) and §12(a).
  - Parts VII and IX name this part's §§4(b), 5, 8, 10(f) and 11 as their consumers.
  - Part XI cites nothing here.
  - Part XII cites §§10 and 11.
  No two parts own one statement.
- *Part XI's calculus of tags (its §1) is about desks*: Tag and PowerTag of Part I. §2 here is about ports of a radio's germ stage (Tagged). These are different objects, joined by §2(c).
- *No other owner.*
  - No roadmap on main or at an open head mentions a gate step, a digit or layout supply, channels or ports of saturated ideals, read depths, paid signals, decoders at a prime, or chip systems.
  - The only hit is Part I 2.9, which defines SeedGate; it is cited here.
  - The words "channel", "decoder" and "layout" elsewhere name other objects: communication channels (ChannelCoding, ChannelPolarization), decoders of ControlledPermutationNetworks §7 and ObstructionToMixing III, and layouts of a finite set (RestrictionToSynchronizedIntervals III §14).
  - Mathlib has the inputs of §§9–10 (finite covers, Dirichlet's unit theorem, Kronecker's theorem, norms of `nO_K`), not the statements.
- *No addition to another roadmap is needed.* The general facts behind §10 are GlobalFields §§3.3, 3.5, GeometryOfNumbersAndQuadraticArithmetic §4.4 and IrreducibilityCriteriaAndPrimeDivisors §2.1 (all on main). They are compared only.

## Corrections and generality (binding on the design)

### G1. The claims M1–M7 moved here by Part V's brief

Part V's brief (its G1) leaves out of Part V every claim of its §§6–7 whose route needs Parts VI–XI, and sends them to this part. Part VI's brief (its G3) agrees. The library agrees:
- the claims are in `Sharp/Test/Frozen.lean`, `Sharp/Test/Station.lean` (`Step.upgrade`) and `Sharp/Realize/{Barrier, Moves, Console}.lean`;
- their proofs use Part VI's stage calculus, §1(c) here and the separation of Part XI;
- they use no statement of Parts VII–IX. `Frozen.lean` reaches `Gate/Prefix.lean` only through its import of `Decoder.lean`, whose decoding clause M1–M7 do not use.

The filing uses all of them, cited as "Part V §6(a)", "§6(c)" or "§7(e)": in §§4(d), 7(a)–(b), 8(a) and 11(b). The design states them as new clauses appended to §§1 and 7, so no filed id moves.

| Id | Claim | New place | Needs | Library |
| --- | --- | --- | --- | --- |
| M1 | The still functions of a hue form a K-subalgebra of `α → K` | §1(d)(i) | Part VI §5(e) | `Frozen.lean`, `Radio.still` |
| M2 | A K-valued map is frozen iff still; for `x : α → O_K`, frozen iff `hear x` lies on the hue; so `hear x`, `hear y` are alike in h iff `x − y` is frozen | §1(d)(ii) | M1; finite interpolation (below) | `frozen_tune`, `frozen_oa`, `like` |
| — | Coding: the values of any `f : α → β` code injectively into `O_K`, `f` is frozen iff its code is, and every map out of the values of `f` factors through the code | §1(d)(iii) | — | `codec` |
| — | Frozen maps split along opposite slopes (`−b < a`, `Slope(l, a)` and `Slope(−l, b)`) | §1(d)(iv) | Part VI §4(d) | `frozen_split` |
| M3 | For the trivial hue, f is frozen iff the radio's world vanishes on f | §1(d)(v) | §1(c); Part XI §2(d) (G2) | `frozen_vanish_int`, `frozen_vanish` |
| M4 | Under Probing, a step (Part V §6(c)) is an upgrade (Part I 2.9) | §7(d) | M3 | `Sharp/Test/Station.lean`, `Step.upgrade` |
| M5 | A barrier (Part V §7(a)) gives `Mark` at every slice and `Slope(l, t, tune(g ∘ f ∘ sym))` at every station | §7(e) | Part VI §3(e) | `Barrier.mark`, `Barrier.slope` |
| M6 | The split move; and the ground move, unless Part V's design keeps it by its rule | §7(f) | M5, §1(d)(iv) | `Step.split`, `Step.ground` |
| M7 | ConsoleSupply holds: under Angular and Grading, the machine game is live, and `Games(K, T, P)` | §7(g) | M5, M6; Part V §§4, 7(b)–(d) | `Console.runs`, `Console.supply` |

Further rules:
- **Finite interpolation.** M2's route needs this lemma: a K-subalgebra of `α → K` (α finite) contains every f whose distinct values it separates. Its proof builds idempotents from products of `(t − t(b))/(t(a) − t(b))` (`DeskTheory/Vanish.lean`, `Proof.mem_of_sep`). Mathlib has no such lemma at the pin. Part XI's filing uses it inside the route of its §2(d).
  - If Part XI's design states it as a clause, cite that clause.
  - Otherwise write the argument in full in the route of §1(d)(ii). That is a route, not a second statement.
- **The compact move** stays in Part V (its brief's list R).
- **The ground move.** Part V's design decides by its rule whether its route is internal. This part states it exactly when Part V does not.
- **Re-point the filed citations.** In §§4(d), 7(a), 7(b), 8(a) and 11(b), the citations "Part V §6(a)", "Part V §6(c)" and "the console supply (Part V §7(e))" become citations of §1(d), §7(d) and §7(g) here. Part V §7(e) still names the statement ConsoleSupply; its proof is §7(g).
- **Status.** T1 given the cited statements. M3 rests on a T2 statement of Part XI, and the README says so.

### G2. The separation of a forward world stays in Part XI; Part X comes after Part XI

M3's direction "frozen for the trivial hue implies vanishing" uses the separation lemma for forward worlds. That lemma is `World.vanish_of_sep` in `DeskTheory/Vanish.lean`, filed as Part XI §2(d) (T2 there). Part V's brief left its home to this triage, with one condition: it must come before the part that states M3.

**Decision.** The lemma stays at Part XI §2(d), its filed owner. This part cites it and is ordered after Part XI.

**Why there is no cycle.** Part XI's filing takes only Part I, Part IV §§1, 8(c) and Part V §§1–2, and names RankAndOrderOfVanishing §4.1 in its paragraph on the analytic input. Its one mention of Part V §6(a) is a remark, now stale ("the route of Part V §6(a) takes the same lemma"); the route that takes the lemma is §1(d)(v) here. Its use of the seed gate is through Part I 2.9's definition SeedGate, not through §8(a) here. I checked the filing for every citation of Parts V–X.

**Why not the other way.** Making this part the owner, with Part XI citing it, would put Part XI after the whole gate calculus (Parts VI–IX) for no mathematical reason. If Part XI's triage moves the lemma to an earlier part (its statement needs only Part I 1.4–1.5), the design cites the new owner.

**Merge order.** The recommended position for Part X is after Parts III–VII, IX and XI, and before Part XII. Part VIII comes before Part IX in any case.

### G3. The gate step: what is proved where

- **Part V §9(b)** states two named statements, Transmission and ConsoleSupply, and the composition (T1 there): together they show that the prism statement, Local, DigitSupply and Layouts give GateStepAll, hence GateStep (Part V's G8).
- **§11(a) here** is the proof of Transmission, with conclusion GateStepAll: every number field F, Galois or not.
- **§7(g) here** is the proof of ConsoleSupply (G1).
- **§11(b) here** is the unconditional implication "the prism statement, Local, DigitSupply and Layouts give GateStepAll, hence GateStep". It is T1 from Part V §9(b), §11(a) and §7(g). It is not a second statement of Part V's composition, which keeps the two named statements as hypotheses.
- **§11(c) here** states that GateStepAll and GateStep hold, with their constant (G6). It composes the closed terms:
  - the prism statement (Part III §8);
  - Local (Part III §10);
  - DigitSupply (§9(f));
  - Layouts (§10(f)).

  Status: a composition, T1 given those sections.
- **The filed paragraph on where the library composes these terms** stays prose. These places are `EllipticRank/Ambient/Fees.lean`, `BSD/RADCOM/C02/Market/Sources.lean` and `EllipticRank/Production.lean`; no declaration states GateStep alone. So does the paragraph on import closures (no file of `RC/Analytic/Zeta`, `RC/Analytic/DES` or `RC/Analytic/PNT.lean`).

### G4. Section ids are the filed numbers

Parts VII, IX and XII and the briefs of Parts V and VI cite this part by filed number and clause letter:
- Part VII: §§4(b), 5, 5(e), 5(g), 8(a), 8(b), 11, 11(a);
- Part IX: §§5(f)–(h), 8(b), 10(f), 11;
- Part XII: §§10, 10(f), 11;
- Part V's brief: §1(c) and M1–M7.

As in the briefs of Parts III–VI, the minor id is the filed number:

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–6 | 1.1–1.6 |
| Layer 2 | §§7–8 | 2.7, 2.8 |
| Layer 3 | §§9–10 | 3.9, 3.10 |
| Layer 4 | §11 | 4.11 |

If a check refuses ids that are not contiguous, use 1.1–1.6, 2.1–2.2, 3.1–3.2 and 4.1 instead. Either way:
- the Conventions carry a table from every filed § to its README id;
- every section keeps its clause letters;
- new clauses are appended after the filed ones: §1(d) and §7(d)–(g) of G1, and §9(a′) of G6;
- the general forms of G7 are sub-clauses of the filed clause, not new sections.

### G5. Citations of the other parts by their README ids

The filing cites Part I by the numbering of Part I's filed issue. At head 4300cfd of #7656 the README ids are:

| Filed citation | Part I README id |
| --- | --- |
| §1(a): scenes, frames, cells, `M_F`, `q₁`, slabs | 1.1 |
| §1(b): signal models, the tandem law | 1.3 |
| §1(c): `W(A)`, ghosts, `A_inf`, `Deep_k`, `e^W`, `branch(v)`, `signal` | 1.4 |
| §1(d): worlds, Hit, Tag, Quiet, Carries, forward | 1.5 |
| §2: reads, tests, `≤`, exact reads; flows, contexts, Q; the flow laws (§2(c)) | 1.6, 1.7; 1.8 |
| §3(a): setups, desks, PowerTag, Vanish | 1.9 |
| §3(b): batches, Tagged, Cube | 1.10 |
| §4: the world rules, the tag rule | 2.1 |
| §5: Sound, Probing (§5(a)); Grading; Angular; Laws | 2.2; 2.3; 2.4; 2.5 |
| §7: Forecast | 2.8 |
| §8, §8(a): Upgrade, Free, Scale, Fit, rate, Cube, SeedGate | 2.9 |
| §8(b), §8(c): designs, Good, Works, Gates, Engines | 2.10 |
| §10: `r_K`, the chosen tiling | 2.12 |
| Notation: `n_K`, `Arch K`, `har_σ`, bands | Conventions, 1.10 |

The other parts are cited by the ids their briefs recommend (minor id = filed number):
- Part III: §4 → 2.4, §7 → 3.7, §8 → 3.8, §9 → 4.9, §10 → 4.10.
  - §4(e) is a pointer to Part I 1.4 there (its G4). The A_inf-linearity of `e^W` may be cited as Part I 1.4 directly.
- Part IV: §8 → 4.8.
- Part V: §§3–5 → 2.3–2.5, §§6–7 → 3.6–3.7, §§8–9 → 4.8–4.9.
- Part VI: §§1–6 → 1.1–1.6, §12 → 3.12.
- Parts VII, IX and XI: their filed numbers until their briefs fix ids; then their tables apply.

**One citation changes target.** The filed "Part VI §1(a) (equal cuts of equivalent normals)" in the route of §1(c) becomes Part V §3(f)(ii). The basic facts of half-spaces are Part V's (Part V's brief, G2; Part VI's brief, G1).

### G6. Chip systems without choice, and the constant of the gate step

The library fixes its chip system by choice: `chips := has_chips.some` in `Sharp/Payload/Peel.lean`. The filing says (§11(c)) that the gate step's constant therefore depends on an unknown number `#𝒞`. The README makes no choice:

- **§9(a′), new clause: the grid chip system.**
  - Buckets: `𝒞 = {−4, …, 4}²`. For `|x| ≤ e^w`, `bucket(w, x)` is the pair of nearest integers to `4·Re(e^(−w)x)` and `4·Im(e^(−w)x)`; otherwise `(0, 0)`.
  - It is a chip system with 81 buckets. T1, written here: each point of the closed unit disc lies within `√2/8` of its centre, so two points with one bucket are within `√2/4 < e^(−1)` (as `e < 2√2`), and then `|x − y| ≤ e^(w−1)`.
  - The filed (a), existence from a finite cover by discs, stays as filed.
- **§9 is stated for every chip system 𝒞.** The constants are `D = charge(H, 4#𝒞)` and `D′_K = charge(H, #Chip(wide))`. DigitSupply follows from any one chip system, for instance the grid.
- **§11(c) is stated with explicit constants.**
  - With the grid system: `D₀ = charge(10⁶, 324)` and `C₀ = 10⁶ + D₀ < 10¹⁵`. Then `10⁴⁰C₀ < 10⁵⁵ < e^(10⁶)`, so `A = e^(10⁶)`, and GateStepAll and GateStep hold with `C = 10⁶·e^(2·10⁶)`.
  - The filed form, with `C = 10⁶A²` and `A = max(e^(10⁶), 10⁴⁰C₀)` for an arbitrary chip system, stays as the general clause.
- **The lower bound becomes a Check.** For every chip system, `#𝒞 ≥ 30`. Route: at `w = 0` the buckets split the closed unit disc into sets of diameter at most `e^(−1)`. The isodiametric inequality (Tau Ceti `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two`, or Isoperimetry Layer 2) bounds the area of each closure by `πe^(−2)/4`, so `#𝒞 ≥ 4e² > 29.5`.
  - So the least size of a chip system lies in `[30, 81]`.
  - The filed sentence "which of the two is larger depends on #𝒞" is right only because a chip system may be astronomically large. `10⁴⁰C₀` is about `4·10⁵²·#𝒞`, so `A = e^(10⁶)` for every chip system with fewer than about `e^(10⁶)/10⁵³` buckets, the grid among them. The README says so.
- **Layouts without a chosen H.** §10(f) states `D = 1 + 3·10⁶A²H³ + H` for every real H with `H ≥ max(1000, A, B, n_K, r_K, #Chip(wide))` and `H ≥ |σϖ|` for all σ. The library takes one such H by an existence lemma (`high_exists` in `Payload/Complete.lean`); the route works for each.

### G7. General statements beside the filed ones

Each filed form below stays a final target as filed. The general form is stated beside it, and the filed form follows as the named special case that consumers cite.

- **(a) Decoders at every prime.**
  - Part III's brief (G8, T10′) defines layer structures at every prime p: 2 becomes p, `x² ∈ L_(2n+1)` becomes `x^p ∈ L_(pn+1)`, and `2^k` becomes `p^k`.
  - §4 states decoders `(π, r)` at p, with `r ≥ 1`, and Localized at p. It states (a); the laws of `port_n` in (b), with `p·y ∈ port_(n+r)` and "`y^p ∈ port_(pn+1)` gives `y ∈ port_(n+1)`"; and (c) with `p^k` and (d).
  - The route is the filed one: each law comes from one clause of the layer structure. It uses only the definition, not that Local_p holds.
  - One clause stays at `p = 2`: "(port_n) is a layer structure of the stage and decodes (hue(d), π) in the sense of Part VII §§5(a), 9(a)". Part VII's layers on a stage have the doubling and squaring laws at 2.
  - §§5, 7, 8 and 11 cite the filed p = 2 forms.
- **(b) Any ℤ-basis of `O_K`.** In §3(b) and §3(d), the coordinates may be taken in any ℤ-basis of `O_K`. digit(d) is `gauge(d)·B`, which is `⊕_i gauge(d) ⊗ β_i` for every basis `(β_i)`. Mathlib's integral basis is the filed instance.
- **(c) The digit supply for every number field.** §9(f) as filed proves that every number field digitizes at `(H, D)` in every focus mode and at `(H, D′_K)` in the wide mode. The filing notes that the Galois and totally complex hypotheses of DigitSupply are unused. State this as the theorem; DigitSupply is its corollary.
- **(d) Units, mixing and parcels at any integer `N ≥ 2`.**
  - §10(a): `N | u` and `c ∈ O_K[1/N]`.
  - §10(b): weights in `O_K[1/N]`, and `N^k·Σ_v h_v x(i, v) ∈ O_K` for all large k.
  - §10(d): `O_K/N^kO_K` has `N^(k·n_K)` classes, with representatives bounded by `N^k·r_K`.

  The routes never use `N = 2`. The filed `N = 2` forms are the ones §10(f) uses. §10(c), signed binary cells, is genuinely dyadic and stays as filed.
- **(e) §1(a) for every commutative ring.** The three claims of §1(a) hold for every commutative ring A with `ι : A ⊗ O_K → K ⊗ A` injective (for instance A torsion-free). The last claim is the only one that needs injectivity. The filed `A = W(A_w)` is the case where Part V §6(a) gives injectivity.
- **(f) GateStepAll holds.** §11(c) states that GateStepAll holds (every number field F), beside the filed "GateStep holds".
- **Small precision.** In §10(a) the route's "`|e|_v ≥ 1` by Kronecker" may instead use the norm: `|N_(K/ℚ)(e)| = 1` with every other factor `< 1` gives `|e|_v > 1`. Either route is acceptable.

### G8. Notation and words the README must disambiguate

- **ϖ.** Part III's brief (its G3) keeps ϖ for Part I's Teichmüller lift in `A_inf` and renames the element of `O_K` of a layer structure (π suggested). The filing writes that element ϖ throughout: in decoders, Localized, prefix fuel and the multiplier of Seeded and Chord. The README uses Part III's letter and says once that Parts VII and IX write it ϖ. §3 uses Teichmüller elements `t ∈ A_inf`, so the clash is real here.
- **P** is a stable port in §1(c) and a setup in §§2(c), 6–8.
- **d** is a decoder (§§4, 5(g)–(h), 7), a depth (§§3, 6) and a design (§§5(f)–(h), 8, 10).
- **c** is a band, a coordinate `c_i`, a chip coefficient `c(j)` and the cost of a step.

  The design renames, so that no section uses one letter for two objects.
- **Words with other meanings.** The README says once that:
  - a *station* is Part V's, not a reel of Part IV §2 or a station of RestrictionSpacesOfStations;
  - *gauge(d)* is not a gauge of RestrictionSpacesOfStations Part I;
  - a *chip system* is not chip agreement (Part II §5);
  - *Funded* of a station is not Funded of a patch (Part VIII §7(a));
  - the *tiles* of a layout are not those of Part VIII §5(a);
  - *digit(d)* is not Part V's Digits or Part XI's digit;
  - *Tagged* (a port condition at a radio) is not Part I's Tag or Part XI's calculus of tags;
  - *decoder*, *channel* and *layout* are not the objects of ControlledPermutationNetworks, ChannelCoding or RestrictionToSynchronizedIntervals.

### G9. Layers named by their mathematics

- Layer 1: tests at one radio: channels, tags, read depths, decoders, routing and purchases.
- Layer 2: reports at stations, the console supply and the two gates on desks.
- Layer 3: the digit supply and the layout supply.
- Layer 4: the gate step.

No layer is named after a chapter or paragraph of a source. The filing's comparisons with the manuscript ("M3 3.6.3 tests in a ring tensored with O…", the paragraphs of 3.6.8 and 3.6.14) stay as Classification prose.

### G10. Locators

- **The manuscript** (OAI26RHE) is cited by printed numbers only, never by the lines of `build/main.tex` that the filing's Known sources gives. Printed pages equal page positions. I checked each locator in the PDF text:
  - 3.6.3, p. 244;
  - Lemma 3.122 and the paragraph "Reduction to bits" of its proof, p. 251;
  - 3.6.6, p. 255;
  - 3.6.8, p. 257, with its paragraphs "Combining tags on a packet" (p. 258), "Multiplying the order at a prime P" and "Encoding the initial digits" (p. 259), "A uniform construction at order m" and "Specializing the masks" (p. 260);
  - 3.6.14, with Definition 3.139 (p. 278), Definition 3.140 and the paragraph "Encoding the archimedean coordinates" (p. 279).
- **The library** (OAI26lib) is cited by path and declaration name. The filed Source lines give file lines; the README converts them to declaration names, and line numbers go in reports only. For example:
  - `Sharp/Test/Transmission.lean`: `transmission`, `ConsoleSupply`;
  - `Sharp/Gates.lean`: `gates`;
  - `Sharp/Payload/Supply.lean`: `geometric`, `charge`, `supply`, `digitSupply`;
  - `Sharp/Payload/Complete.lean`: `cofinal`, `high_exists`, `layouts`;
  - `Sharp/Payload/Peel.lean`: `Chips`, `has_chips`, `Chip`;
  - `Sharp/Test/Frozen.lean` and `DeskTheory/Vanish.lean`: as in G1 and G2.
- **Library names in plain type.** They become Lean names of this roadmap only where `Suggested.lean` defines them. The names the filing keeps for other parts to cite are the exception: Channel, Tagged, Paid, Decoder, Localized, Routed, Seeded, Chord, Gift, Funded.

## Final targets

**Statuses.** The status words are as filed. T1: the route is complete from Mathlib, the cited sections and earlier sections. T2: the statement is exact, and the route is an outline of the library's steps. Definitions are marked as such. Nothing was built; the library is consulted as text.

**Library paths.** Paths are under `lean/OAI/NumberTheory/RankCircuits/Sharp` of OAI26lib at commit 25d68c0.

**What each entry fixes.** Each target restates every clause of its filed section in the design's own words. The summaries below fix the objects, the headline claims and the corrections; they do not repeat every clause.

Throughout, fix K Galois over ℚ, a scene S with tripods, a prime p, a finite α and a radio `u = (T, w)` at p on α (Part V §6(a)), with `A = W(A_w)`, `B = A ⊗ O_K`, `Q = K ⊗ A`, the injective `ι : B → Q`, the germ stage R, `ε`, `hear = tune` and `rec_(F,U)`, as filed.

### Layer 1: tests at one radio

- **T1 (§1) Rational ideals, channels, slots, frozen maps.**
  - (a) rational(I). The general form for any ring A with ι injective is G7(e). Definitions; T1.
  - (b) Channels and port(I), with: ε(x) ∈ port(I) iff x ∈ I; `e_(F,U)(hear x)` ∈ port(I) iff `rec_(F,U)(x) ∈ I`; hear x lies on port(I) iff the latter holds for every frame and positive cell. T1.
  - (c) Slots, with the cell criterion for stable ports and the slab law. T1, citing Part V §3(f)(ii) (G5).
  - (d) New (G1): (i) M1; (ii) M2 with finite interpolation; (iii) coding; (iv) frozen maps split along slopes; (v) M3. T1 given Part VI §§4(d), 5(e) and Part XI §2(d).
  - Library: `Test/Radio.lean`, `Channel.lean`, `Slots.lean`, `Frozen.lean`; `Gate/Microscope.lean` located.
- **T2 (§2) Tags.** Under the prism statement:
  - (a) tags(v, n) is a channel, with the tag track and Tagged. T2.
  - (b) Tagged iff Tag at every slab of a band inside. T1.
  - (c) PowerTag at stations; and, under Probing, Tagged at home stations gives PowerTag. T1.
  - Library: `Test/Tags.lean`, `Station.lean`; `W/Tag.lean` and `W/Branch.lean` located.
- **T3 (§3) Read depths and paid signals.**
  - (a) gauge(d) and its laws. T2.
  - (b)–(c) digit(d) and depth(a), with the depth track and Paid. T1.
  - (d) **Theorem.** Paid(d, x) iff `Hit_w(l, 0, d, c_i ∘ x)` for every coordinate and label. T1; any ℤ-basis (G7(b)).
  - The Comparison with `⋂_k (t, p^k)` stays prose.
  - Library: `Test/DepthGauge.lean`; `W/Depth.lean` located.
- **T4 (§4) Decoders.** Definitions: decoder and Localized at 2, and at every prime (G7(a)).
  - (a) noise and hue(d).
  - (b) The level laws of `port_n`, and the decoding of Part VII §§5(a), 9(a) at 2.
  - (c) Levels of hear x.
  - (d) Frozen for hue(d) iff Quiet, by §1(d)(ii)–(iii).
  - Status: T1. Library: `Test/Decoder.lean`; `Frozen.lean` (`Decoder.frozen_quiet`).
- **T5 (§5) Routing, seeding and chords.** Definitions: Routed, Seeded, Chord.
  - (b) Tag transfer. (c) Depth transfer. (d) The window lemma, plain real arithmetic. (e) **Theorem:** Seeded gives Routed, with its collapse. (f) **Theorem:** Chord gives Routed, and frozen ties. (g) Resolution. (h) Collapse of a chord.
  - Status: T1 given Parts VII and IX at the sections listed under Scope. I checked the inequalities of the route of (e): `ε⁴e^(−128) ≤ ε/100`, `|w − 1| ≤ ε/4`, and the band margins from Scale and Fit.
  - Library: `Test/Routing.lean`, `Seeding.lean`, `Homing.lean`.
- **T6 (§6) Purchases.** Definitions: Gift and Funded.
  - (a) Laws of gifts and separation. (b) Paid reads are gifts. (d) **Theorem:** under Probing, Funded at every station gives Free (Part I 2.9).
  - Status: T1. Library: `Test/Purchase.lean`.

### Layer 2: reports at stations, the console supply and the two gates on desks

Let P be a setup over (F, S), T tripods, K Galois and `κ : K → F`.

- **T7 (§7) Reports at stations.**
  - (a) Vanishing gives frozen maps at every station.
  - (b) Under Probing, frozen for the trivial hue at every station gives Vanish.
  - (c) **Theorem:** a step whose previous map is frozen for every decoder at 2 has `e_z = 0`.
  - (d)–(g) New (G1): (d) M4; (e) M5; (f) M6; (g) M7, **ConsoleSupply holds** (Part V §7(e)).
  - Status: T1. Library: `Test/Reports.lean`, `Realize/{Barrier, Moves, Console}.lean`.
- **T8 (§8) The two gates on desks.** Under the prism statement, `Laws(P)`, `Games(K, T, P)`, `Localized(S, π)` and a prefix fuel f at π:
  - (a) **Theorem:** `SeedGate(P, κ, D)` for every `D ≥ B_f`.
  - (b) **Theorem:** a valid layout with vocabularies gives Works (Part I 2.10).
  - Status: T1 given the cited statements. Library: `Test/SeedGate.lean`, `Perturbation.lean`.

### Layer 3: the digit supply and the layout supply

- **T9 (§9) The digit supply.**
  - (a) Chip systems exist. (a′) The grid chip system with 81 buckets (G6).
  - (b)–(c) Peeling, with the two flags that make it exact on a finite set.
  - (d) The geometric bound `Σ_(i<n) e^(b − i/h) ≤ (1 + h)e^b`.
  - (e) Every mode digitizes at `(H, charge(H, #Chip(z)))`.
  - (f) **Theorem:** every number field digitizes (G7(c)); hence DigitSupply, with `D = charge(H, 4#𝒞)` for every chip system 𝒞.
  - Status: T1. I checked (d) and the cost arithmetic of (e): `Σ e^(−κ) ≤ N(H + 2)e^(−N(H+2)) ≤ 1`, and `(H + 1)κ(i, j) − i = D − 1`.
  - Library: `Payload/Peel.lean`, `Supply.lean`.
- **T10 (§10) The layout supply.**
  - (a) Units. (b) Dyadic mixing. (c) Signed binary cells. (d) Parcels. (e) Hartley approximation within `r_K`. Status: (a)–(e) T1, with the general N of G7(d).
  - (f) **Theorem:** Layouts holds with `C = 10⁶A²` and, for every admissible H, `D = 1 + 3·10⁶A²H³ + H` (G6). Status: T2, the outline as filed.
  - The comparison of `r_K` with covering radii (GeometryOfNumbersAndQuadraticArithmetic §4.4) stays prose.
  - Library: `Payload/{Places, Beacon, Mix, Intervals, Residue, Parameters, Tiles, Messages, Tokens, Errors, Grid, Roster, Widths, Radio, Mixer, Trial, Complete}.lean`; `Analytic/Box.lean` located.

### Layer 4: the gate step

- **T11 (§11) The gate step.**
  - (a) **Theorem (Transmission, Part V §9(b)).** Assume the prism statement, Local, DigitSupply, Layouts, and `Games(K, T, P)` for every F, S, T, P with Laws and K Galois. Then some `C ≥ 1` has `Engines(P, C)` for every number field F, Galois or not, every scene with tripods and every setup P with Laws. T1 given the cited statements, by the filed steps (1)–(5).
  - (b) **Theorem.** The prism statement, Local, DigitSupply and Layouts give GateStepAll, hence GateStep. T1 (G3).
  - (c) **Theorem.** GateStepAll and GateStep hold, with `C = 10⁶·e^(2·10⁶)` (grid chip system), and with `C = 10⁶A²` for every chip system (G6). A composition, T1 given Part III §§8, 10 and §§9(f), 10(f).
  - The Check: every chip system has at least 30 buckets (G6).
  - Library: `Test/Transmission.lean`, `Gates.lean`, `Flowering.lean` (GateStep).

**Headlines for `Suggested.lean`.** In order of priority (R3):
1. §9(a′), (d) and (e): the grid chip system, the geometric bound, and digitizing at `(H, charge(H, N))`, with Part V's modes and Digits restated locally.
2. §10(a)–(e): units, mixing, signed binary cells, parcels and Hartley approximation. These are statements about `O_K` and `ℝ^(Arch K)`, with the covering radius as a parameter (any r with the covering property in place of the chosen `r_K`).
3. §5(d): the window lemma, plain real arithmetic with bands as pairs of reals.
4. §1(a) at the generality of G7(e).
5. §3(a): gauge(d), if `W(A)` and `Deep_k` can be restated in reasonable size.
6. §11(c): README only, unless Engines and its inputs can be restated.

## Suppliers

This part comes after all of these in the merge order (G2).

- **PressureLawsAndTaggedPackets** (Part I; pull request #7656, head 4300cfd; position 61): the ids of G5.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514; not in the merge order): §§4(b)–(c), 4(e), 7, 8, 9(a)–(b), 10, and the layer structures at every prime (its brief's G8) for G7(a).
- **PressureLawsAndTaggedPacketsPartIV** (design #42520; not in the merge order): §8(c). Its §§2–3 are named only in §11's prose on where Laws comes from.
- **PressureLawsAndTaggedPacketsPartV** (target #40909, triaged; no design): §§3(b), 3(d)–(f), 4, 5(c), 6(a)–(c), 7(a)–(e), 8(b)–(c), 9(a)–(b).
- **PressureLawsAndTaggedPacketsPartVI** (target #40971, triaged; no design): §§3(d)–(e), 4(d), 5(e), 6, 12, 12(a).
- **PressureLawsAndTaggedPacketsPartVII** (target #40973, claimed): §§5(a)–(b), 8(a), 9(a)–(d), 11(b), 12(a)–(b).
- **PressureLawsAndTaggedPacketsPartIX** (target #40990, claimed): §§6(a), 6(c), 9(c), 9(e), 10(a)–(b), 10(e), 11(d).
- **PressureLawsAndTaggedPacketsPartXI** (target #40995, available): §2(d), the separation of a forward world (G2).
- **Mathlib and Tau Ceti**: the names listed under Scope.
- **Compared only, not suppliers:**
  - GlobalFields §§3.3, 3.5 (main), in §10's routes;
  - GeometryOfNumbersAndQuadraticArithmetic §4.4 (main), in §10's comparison;
  - IrreducibilityCriteriaAndPrimeDivisors §2.1 (main), in §10(a);
  - Isoperimetry Layer 2 (main), beside the Tau Ceti declaration of G6;
  - Part VIII §§5(a), 7(a), for words only;
  - RankAndOrderOfVanishing §4.1 (pull request #7620), in the paragraph on the analytic input.

## Consumers

**This family.**
- **PressureLawsAndTaggedPacketsPartXII** (#40999): §§10, 10(f) and 11. It takes the gate step as proved here (its "Part V §9; its route and status are Part X §11"), and compares its plans with the layouts of §10(f).
- **PressureLawsAndTaggedPacketsPartV** (#40909): its brief names this part as the proof of Transmission and ConsoleSupply. That is a consumer remark; Part V's Needs lines name no later part.
- **PressureLawsAndTaggedPacketsPartVII** (#40973) and **PressureLawsAndTaggedPacketsPartIX** (#40990): consumer remarks only. Part VII names §§4(b), 5(e), 5(g), 8(a)–(b) and 11(a); Part IX names §§5(f)–(h), 8(b), 10(f) and 11.
- **PressureLawsAndTaggedPacketsPartXI** (#40995): none. Its remark on Part V §6(a) should point at §1(d)(v) here (note for its triage, R2).

**The library's own consumers.** `EllipticRank/Ambient/Fees.lean` and `BSD/RADCOM/C02/Market/Sources.lean` apply `gates`. `EllipticRank/Production.lean` supplies the prism statement there.

**Other families.** None found. No open target or design outside this family uses the gate step, the supplies, or tests at stations.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in this package's `sources.toml`, under the same key as Parts I–VI.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators: as in G10.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`.
  - Licence: Apache-2.0; author-page; certified, keyed by `Sharp/Test/Transmission.lean`.
  - Read through the sources service at the same commit:
    - `Sharp/Test/`: `Transmission`, `Frozen`, `Reports`, `Decoder`, `Console`, `Station`, `Radio`;
    - `Sharp/Gates.lean`, `Sharp/Flowering.lean`, `Sharp/Layers.lean`;
    - `Sharp/Payload/`: `Peel`, `Supply`, `Complete`;
    - `Sharp/Realize/`: `Barrier`, `Moves`, `Console`;
    - `DeskTheory/Vanish.lean`.
  - The design reads the other files named in the filed Source lines in the same way.
- **Nothing else is needed.** No book or paper is cited. The general facts are Mathlib's, Tau Ceti's or the cited sections'. No references request was filed.

## Risks

- **R1. Sequencing.** Every roadmap supplier but Part I is unordered:
  - Parts III and IV are available designs;
  - Parts V and VI are triaged targets without designs;
  - Parts VII and IX are claimed targets;
  - Part XI is an available target.

  The section gate refuses citations of roadmaps that are neither on main nor in the merge order. So the design waits until all of them are designed and ordered: in practice, until Part IX, the last of the gate calculus, is. Ordering this part after Part XI (G2) adds no wait beyond that, since Part XI needs only Parts I, IV and V.
- **R2. Coordination with sibling briefs.** This brief records decisions it cannot enforce:
  - G1 relies on Part V's design leaving out M1–M7, as its brief requires. If Part V states them anyway, they have two owners.
  - The ground move goes wherever Part V's design does not keep it.
  - G2 relies on Part XI's design keeping the separation lemma at §2(d) or earlier. Part XI's triage should also update its stale remark on Part V §6(a).
  - G7(a) relies on Part III's design carrying the layer structures at every prime (its brief's G8). If it does not, §4 keeps p = 2 only.
  - G8 relies on Part III's choice of letter for the element of `O_K`.

  The worker or a maintainer passes this brief to those triages and designs.
- **R3. Size of the acceptance test.** A roadmap file imports no other roadmap's file, so `Suggested.lean` must restate locally whatever a headline needs. §§2–8 and 11 would need radios, germ stages, desks, tracks and the gate calculus, which is too large. Follow the priority list under Final targets. Further constraints:
  - Layer 3's statements are close to Mathlib and are the best acceptance test.
  - No `.choose` or `.some` in a definition (G6: the grid chip system, any admissible H, the covering radius as a parameter).
  - No `set_option`, no sorry'd data, no `letI` in a signature.
- **R4. Unrefereed sources; T2 statuses.**
  - Everything rests on a machine-written, unrefereed manuscript and library. Nothing was built.
  - §§2(a), 3(a) and 10(f) are T2 here.
  - M3 rests on Part XI §2(d) (T2 there).
  - §11(c) rests on the T2 terms of Part III §§8, 10.
  - The README must not upgrade any of these.
- **R5. Notation clashes** (G8). The letters ϖ, P, d and c each carry two or more meanings in the filing. A README that keeps them would mislead reviewers and readers of the section gate.
- **R6. New statements.** These state results the library does not state:
  - G6: the grid chip system and the explicit constant `10⁶·e^(2·10⁶)`;
  - G7: decoders at every prime, any ℤ-basis, every number field, any N, any ring A, and GateStepAll holding.

  Their routes are the filed routes plus the arithmetic written in G6. The design must check that no step uses `p = 2`, `N = 2` or the chosen objects beyond what is said here; I found none.
- **R7. §10(f) is long.** Its outline runs over seventeen library files and the thirteen clauses of Valid (Part V §8(c)). The design keeps it T2 and checks the arithmetic the filing writes out (for instance `h + 6t ≤ 250000Ag²` at a thin call) without claiming a complete route.
