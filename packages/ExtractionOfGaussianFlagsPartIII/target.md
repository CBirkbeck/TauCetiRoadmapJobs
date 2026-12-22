Verdict: part-ii
Name: ExtractionOfGaussianFlagsPartIII
Base: ExtractionOfGaussianFlags
Owner: none

# Extraction of Gaussian flags, Part III: from a failed Poincaré inequality for flags to a raw cube

This target was filed as board issue #42165. The filed text (`packages/ExtractionOfGaussianFlagsPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general statements G1–G3 below. The report
(`reports/TARGET-ExtractionOfGaussianFlagsPartIII.md`) records the searches and the checks.

The most important items:
- **C1.** ExtractionOfGaussianFlagsPartIV (#42166) cites this part by its filed numbers (its Conventions and
  §§1, 1(a), 4, 8, 9, 10, 11, 15(a), 16(a), 17, 17(c)). Keep every section number and clause letter.
- **C4.** Several filed clauses are statements that SamplingFromExpandingNets §§2, 8 and
  HyperfiniteLengthCategoriesPartVI §13 already plan. The design cites them there and does not prove
  them again, and keeps the clause ids by recalling each with that citation as its route.
- **C5.** The filing reuses words that suppliers and sibling parts use for other objects. The worst
  cases are "deck" (SamplingFromExpandingNets §2 and §11 here), "walk" and "trail"
  (SamplingFromExpandingNets §9), "Route_n" (against every "Route." line), "grain" and "pair"
  (HyperfiniteLengthCategoriesPartIV), "single" (HyperfiniteLengthCategoriesPartIII), "charge" and
  "reading" (Part I), "toll" (Part II) and "D" (the leakage of HyperfiniteLengthCategoriesPartIII).
- **G1 and A1.** The filed general addition to CATZeroSpaces (energies of permutations under the
  quadrilateral inequality, over an ordered field) and the averaged quadrilateral inequality that the
  ArithmeticTensorProductFormulaPartV design adds to CATZeroSpaces (a real function on a finite abelian
  group) are two corollaries of one statement, for commuting permutations of a finite set. The board
  should hold one section with that statement (A1). No route of this part uses it.
- **R1.** Every object rests on board designs not yet written: HyperfiniteLengthCategories I–IV and VI,
  SamplingFromExpandingNets, and Parts I and II of this family. The acceptance test can state the
  headline only once their `Suggested` modules exist (C9).

## Scope

**The family.** ExtractionOfGaussianFlags has six parts. This target is Part III.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | ExtractionOfGaussianFlags | #42163 (triage submitted) | ray certificates, recipients, stacks, no port; the extraction theorem stated (§8); the stackable test (§§9(e), 14(e)) |
| II | ExtractionOfGaussianFlagsPartII | #42164 (claimed) | tight sectors, lattice iteration, Gossip (§15), the vertical channel |
| III | ExtractionOfGaussianFlagsPartIII | #42165 (this) | from a failed Poincaré inequality for flags to a raw cube (§17(c)) |
| IV | ExtractionOfGaussianFlagsPartIV | #42166 | from the raw cube to a located cube; the first half (its §20) |
| V | ExtractionOfGaussianFlagsPartV | #42167 | permutation menus, random 0/1 maps, the calculus of rays |
| VI | ExtractionOfGaussianFlagsPartVI | #42168 | from a located cube to the ray certificate; the extraction theorem (its §17) |

The family restates the collection's Lean form of M2 Theorem 13.5 "Extraction of Gaussian flags"
(p. 350). This part restates the first two steps of the proof of its first half. Its headline is the
raw cube theorem (§17(c)). If an object V has no port (Part I §5(c)) and satisfies Gossip(V) (Part II
§15(c)) at a scale G with ledgerD ≤ G, then for every file f there are a stack W of V, a cube of flags
Z on W indexed by masks of columns and vertices, and a price r such that Z is raw for (f, r).

**Why `part-ii`.** This part continues ExtractionOfGaussianFlags in the same direction. It applies
Part I's NoPort, Stack and constants (§§4–5 there). Part IV starts from its §17(c). Part I's triage
gives Part I the verdict `design` and records that Parts II–VI become `part-ii` on it, as the board
does for SamplingFromExpandingNets, HyperfiniteLengthCategories and ObstructionToMixing.

**No merge and no duplicate.** I compared this target with every open target and design on the board,
by mathematical object and by library file (report, "Searches").
- *ExtractionOfGaussianFlags I, II, IV–VI.* Each restates other files. Part I's triage lists this part
  as a citer of its §§4–5, 5(c), 7(f), 8, 9(e), 14(e), and Part IV starts from §17(c) here. Only this
  filing restates `XTR/Current`, `XTR/Kayak` and the residue form in `XTR/Empirical.lean`.
- *SamplingFromExpandingNets* (design #42916). It owns clocks, decks, nets, variance, edge energy,
  expansion and Port (its §§1, 2, 6), exact one-round gossip (§8) and gossip in law along its lazy walk
  (§9). Its triage records this part as a consumer and says it "carries the arguments of §§8–9 over to
  flags with midpoint errors, which is its own statement and not an overlap". I agree, with C4 and C5:
  - the clauses of SamplingFromExpandingNets §8 are cited, not proved again;
  - the walk of §5(c) here is not the walk of SamplingFromExpandingNets §9. That walk composes each new
    step on the left (its §9(a)). This one composes it on the right (walk(t + 1) = walk(t)∘σ_t). The
    two agree in law, not as functions of the seeds.
- *MetricPoincareInequalities* (design #42700). It states the same arguments for real-valued CN spaces
  and finite chains (its §§5(b), 6(b), 7(a), 9(c)(iv)). Its triage records this part as a comparison
  consumer of exactly these ids. Compared, not applied.
- *ObstructionToMixing* (design #43013). It uses the standard sampling lemma `XTR/Empirical.lean:63`
  and cites it at its home, ApproximateNashEquilibria 3.1. §16(a) here does the same (G3). Its other
  file, the residue form `XTR/Empirical.lean:116`, is owned here.
- *HyperfiniteLengthCategoriesPartVI* (design #42895). It restates `XTR/{Metric, Cube, Tape}` and
  `Grade/Pack`, which this filing lists as "Located" and takes from there.
- *ArithmeticTensorProductFormulaPartV* (design #42071, under review) and
  *ContinuousRankLatticesAndFiltrationsPartII* (#7002, open, ORDER.txt line 532). They state special
  cases of this filing's general addition (A1), not of this part's targets.
- *Libraries.* Neither pinned library has length categories, flags, residue fields, nets or any object
  of this part. Mathlib has `Equiv.Perm.exists_extending_pair` (used in §§9, 15). Tau Ceti has
  `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak's inequality) and no averaged or
  permutation form of it.

**What this part owns.** It owns the seventeen filed sections in two layers, with the filed numbers
(C1). The filed titles are already mostly mathematical, but several use library words (charge, room,
trails, board, roads, prints). Recommended titles (C8):

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. From a failed Poincaré inequality to a family of flags on bit matrices with controlled energies | 1 | Types with air; the sizes of bit matrices and their generators; the room of a clock | definitions; T1 |
| | 2 | A non-expanding witness for every net of the room's sizes | T1 |
| | 3 | Energies of permutations: perturbation, one noisy midpoint step, subadditivity for commuting involutions | T1 |
| | 4 | Energies of column flips and column renamings | T1 |
| | 5 | Decks, truncation and the lazy walk of a net | T1 |
| | 6 | Midpoint iteration with errors along a lazy walk | definitions; T1 |
| | 7 | The power law: small edge energy relative to variance | T1 |
| | 8 | Files of row gates, the mixed generator, and the charge theorem | definitions; T1 |
| 2. Midpoint runs over masks of columns and a cube with small rectangle gaps | 9 | Padding an input by a dummy matrix outside a mask | T1 |
| | 10 | Mean squares of families of flags; costs of padding | T1 |
| | 11 | Disjoint column blocks and midpoint runs over masks | definitions; T1 |
| | 12 | Stability of a run under renamings, gates and larger masks | T1 |
| | 13 | Random roads of blocks and the drift of a mean square | T1 |
| | 14 | A signal on singletons from the variance of the charge | T1 |
| | 15 | Moving blocks by permutations; the averaged rectangle gap | T1 |
| | 16 | Two-sided sampling of finitely many averages; freezing pair statistics on a power | T1 |
| | 17 | Empirical cubes and the raw cube theorem | definitions; T1 |

The layers are what §17(c) needs, worked backwards. The raw cube is printed from a midpoint run of a
charge. A charge is the smoothed witness of the power law, and the power law is the witness of a failed
port carried along a lazy walk. The order is forced: §§9–17 use the charge of §8, and §8 uses §§1–7.

**Boundaries.**
- *Not here.* The zoom, grounding, Fano step and located cube are in Part IV. So is the first half,
  Fields(O, P), Part IV §20. This part ends with §17(c).
- *Hypotheses, not proved here.*
  - Gossip(V), defined in Part II §15(c). It is proved for equipped objects and their stacks in Part II
    §15(d), which Part IV applies.
  - NoPort(V), defined in Part I §5(c).
- *Imported by name and section* (Suppliers): every object of HyperfiniteLengthCategories I–IV and VI;
  SamplingFromExpandingNets §§1, 2, 6 and 8; Part I §§4(b), 5(c) and its constants ledgerD and
  iterCap; Part II §§2(d), 15(c); CATZeroSpaces §1.3; ApproximateNashEquilibria 3.1.
- *Compared only:* MetricPoincareInequalities §§5(b), 6(b), 7(a), 9(c)(iv); SamplingFromExpandingNets
  §§8(c), 9(b)(i)–(ii); M2 §§13.2.2–13.2.4 (the filed Difference lines).
- *Owned by a supplier on main, through an addition:* the general energy statement of the filed §3
  Classification (A1, to CATZeroSpaces).

### Conventions binding on the design

**C1. Section ids.** Keep §§1–17 and every clause letter. New clauses take the next free letter or a
prime.
- ExtractionOfGaussianFlagsPartIV (#42166) cites:
  - its notation from the Conventions here: β, cols, short, D, E_x(g), Γ, and the two inequalities of
    §10;
  - §1 (air, Col, Row, vertices) and §1(a);
  - §4 (ren), §8 (files), §9 (masks), §10, §11 (the deck);
  - §15(a), §16(a);
  - §17 (cubes, focused, local, μ, raw) and §17(c).
- No other filed target cites this part. The "Part III" of ExtractionOfGaussianFlagsPartV is
  HyperfiniteLengthCategoriesPartIII. VerticalFluxReduction and RestrictionToSynchronizedIntervals each
  mean their own Part III.
- The supplier triages record this part's ids for them: SamplingFromExpandingNets (Consumers),
  MetricPoincareInequalities (Consumers), HyperfiniteLengthCategoriesPartIV (§§2–4),
  HyperfiniteLengthCategoriesPartVI (§§11, 13(a)–(e)) and Part I (C1 there).

**C2. Citations of the sources.**
- M2 (OAI26TSF) is cited by printed number and printed page, never by the lines of `build/main.tex` the
  filing gives. Printed pages equal page positions in the PDF; I checked the running heads. The pages:
  §13 p. 348; Theorem 13.5 p. 350; §13.2.2 and Definition 13.10 p. 354; §13.2.3 p. 356; §13.2.4 p. 358.
- The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line.
  - Every filed range names its declarations, and I checked each name against the file at its line
    (report). For example: `Current/Kit.lean` `room`, `Current/Room.lean` `Room.witness`,
    `Current/Power.lean` `power_law`, `Current/Charge.lean` `Charge` and `charge`, `Kayak/Run.lean`
    `Good` and `play`, `Kayak/Mix.lean` `Print` and `render`, `Kayak/Raw.lean` `Raw`, `printed` and
    `raw`.
  - §16's library names are `XTR/Empirical.lean` `empirical` (two declarations, the standard form and
    the residue form) and `Kayak/Freeze.lean` `freeze`.
- Library names are written in plain type, so that the gate does not read them as pinned-library names.

**C3. Direction of supply.**
- No line cites Parts IV–VI.
- The comparison with ArithmeticTensorProductFormulaPartV §4 in the filed §3 Classification goes.
  ArithmeticTensorProductFormulaPartV is a later roadmap: it is not in ORDER.txt, and its family sits
  at lines 521–552. In its place, cite CATZeroSpaces' section on the averaged quadrilateral
  inequality (A1).
- ContinuousRankLatticesAndFiltrationsPartII (ORDER.txt line 532) is not cited either.
- MetricPoincareInequalities is cited in Classification lines only. Its triage keeps its section
  numbers for these comparisons.

**C4. Import, do not restate.** These filed clauses are statements of a supplier. The design recalls
each with the supplier's id as its route. This keeps the ids of C1 without planning them twice.
- *From SamplingFromExpandingNets §8:*
  - e(x, z) ≤ 2e(x, y) + 2e(y, z) (§3(a), first claim);
  - e ≤ 1 within [0, 1] when dim V = 1, which is §8(d) there (§3(a), second claim);
  - D(x, z) ≤ 2D(x, y) + 2D(y, z) and E_x(π) ≤ 4E_y(π) + 6D(x, y) (§10). D is the gap of §8 there,
    and these are its §8(a).
- *From SamplingFromExpandingNets §2(b):*
  - Draw_n(J) is the type of its decks of length n over J;
  - wipe_t is its cap(·, t);
  - the identity used in §§5(a) and 13 is its write identity.
- *From HyperfiniteLengthCategoriesPartVI §13(b)–(c):* the CN inequalities and the quadGap bound used
  in §§3(a), 10 and 12(a).
- *From Part II:* propagation (§2(d)) and Gossip (§15(c)) are taken as stated there. Part II is a
  claimed target; check them against its triage once it exists.
- *Precise supplier ids.* The filing cites "HLC-III §§15–17" for length categories, objects, Sub and
  dim. Cite §4 for length categories, §9 for objects, Sub and dim, and §§15–17 for products and the
  dimension of a product (§17(d)).
- *Sections whose ids may change.* The HyperfiniteLengthCategories designs number their sections k.n,
  with a table from filed ids (HyperfiniteLengthCategoriesPartVI triage, G7). The design cites the k.n
  ids once those designs exist.

**C5. One word, one object.** The library name stays as the declaration name. In prose the design
gives each object below its own name, and names each supplier homonym once in its Conventions.
- *Against suppliers:*
  - *deck*: SamplingFromExpandingNets §2's decks (internal maps [n] → J, here Draw_n(J)) against the
    deck = span(0, short) of §11, the first short columns. Part IV cites the second as "the deck"; keep
    that name for the columns and call the first "draws".
  - *walk* and *trail*: SamplingFromExpandingNets §9 calls a deck over J × Bit a trail, with its own
    walk (see Scope). Here a trail is a family of flags with midpoint errors (§6), and walk composes on
    the right.
  - *grain*: grains of HyperfiniteLengthCategoriesPartIV §1 against the column flip grain(i, j, u) of
    §4(d).
  - *single*: the injection single of HyperfiniteLengthCategoriesPartIII §15 against the column flip
    single(i, u) of §4.
  - *pair* and *Pair*: the pairing of HyperfiniteLengthCategoriesPartIV §10 against the index type
    Pair = [short + 1]² of §11.
  - *span*: the flag span(w, u) of HyperfiniteLengthCategoriesPartIV §4 against the column interval
    span(a, b) of §11.
  - *weight*: the weight of a chart (HyperfiniteLengthCategoriesPartVI §10) against weight(t) of §13.
  - *D*: the leakage D(U, W) of HyperfiniteLengthCategoriesPartIII §7 against the mean square D(x, y)
    here. Part IV already writes the leakage as lk.
  - *e*: the error scale e of SamplingFromExpandingNets (its C4) against e(x, y) = d(x, y)² here.
  - *d*: the distance against d = res q (SamplingFromExpandingNets C7).
- *Inside the family:*
  - *charge*: the triple (f, X, r) of §8 against the charge of a penalty in Part I §12;
  - *reading*: Y♭(S) of §17 against reading a concert, Part I §9(d);
  - *toll*: toll_j of §13 against toll(x) of a sector in Part II §3;
  - *steps*: the constant cols^11 against the relation steps and the step flags of Part I (C4 there).
- *Against the document's own words:* Route_n(J) = Draw_n(J) × Toss_n against the "Route." line of
  every section. Give the type another prose name (for example Seeds_n(J)).

**C6. Statuses.**
- The definitions are those of §§1(a)–(c), 4, 5, 6, 8, 9, 11, 13, 15 and 17. Every statement is T1, as
  filed.
- §17(c) is a closed term of the collection's Lean (`raw`), with no deep term. Its hypotheses are
  ledgerD ≤ G, Gossip(V) and NoPort(V).
- The README never calls Gossip(V) proved in this part.

**C7. The constants.** The Lean closes every comparison of constants by its tactics. The design writes
out each one. I recomputed all of these by hand (report, "Checks"); none needs changing:
- the sizes of §1(b)–(c): |Gen| ≤ 2^(3·height); h = 2^60·β^1600; 2^40·s ≤ h; h ≤ q;
- the padding factor 2 of §2;
- the potential argument of §7: each step adds at most W; 21N·T(n) ≤ 2NW; 8/21 + 6/50 + 12/10000 < 0.503;
- the bills of §8: 800 ≤ res(cols)², 400 ≤ res(cols), 48 + 64 ≤ 200, 20000·2^60 ≤ 2^80;
- §11: off(rounds) ≤ cols and rounds ≤ iterCap;
- §12: res(t)·4φ ≤ δ;
- §13(b)–(c): 12δ + 2^85·res(cols)·r ≤ res(cols)²·r; 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45;
- §14: 0.112 and 0.00039;
- §15: 2r/res(cols)² + 6r/res(cols)^4 ≤ r/res(cols); (res(β)³ + 1)²/res(β)^45 + 6/res(β)^100 ≤ 1/res(β)^38;
- §16(a): log(2|I|) < b⁴/2 ≤ 2nε²;
- §17(b): r/100000 − δ ≥ r/10^6; 13δ + 2^85 ≤ 2^100; 3δ, 4δ and 6δ added to r/res(β)^38 stay ≤ μ.

Write each comparison with the facts of HyperfiniteLengthCategoriesPartII §14(c)–(d) it uses, and
list the sizes once in a table in the README's Conventions.

**C8. Titles by mathematics.** Layers and sections take the recommended titles above, or others named
by their mathematics. Library words (Air, Room, Charge, Kayak, Board, Road, Print, Mix, Freeze) may
stay as names of the objects they denote, but never as titles. No title follows a chapter of M2.

**C9. The acceptance test.**
- *When the suppliers exist.* `Suggested.lean` states the raw cube theorem (§17(c)), the charge theorem
  (§8(b)) and the power law (§7), each with `sorry`. It imports the `Suggested` modules of
  HyperfiniteLengthCategories I–IV and VI, SamplingFromExpandingNets, and Parts I and II.
- *The definitions it needs.* cols, Col, Depth, Piece, Row, Vertex, Gen and Route_n (§1), Room (§1(c)),
  ren, align and single (§4), File and Charge (§8), Mask, deck, Cube, Focus, Local and Raw (§§11, 17).
  Each is a definition from supplier objects, with no sorried proof inside.
- *At the pins.* None of these objects exists, so the headlines are not statable. The test states the
  standard-level statements this part proves:
  - G3;
  - the finite forms of §9(b) and §15(a), the permutation extension lemmas over a finite type.
  It records the three headlines as statable once the suppliers' `Suggested` modules exist, as Part I's
  and the supplier parts' triages record theirs.
- No sorried data and no `set_option`.

## Final targets

Notation, sizes and suppliers' objects as filed. **(H)** marks the headline. Library locators are files
under `lean/OAI/NumberTheory/EllipticRank/XTR` at commit 25d68c0 (C2).

1. **(H) §17(c), the raw cube theorem.**
   - *Data.* A scale G with ledgerD ≤ G, a length category C at G, and an object V with Gossip(V) and
     NoPort(V).
   - *Conclusion.* For every file f there are an object W, a cube Z on W and r ∈ R_G with Stack(V, W)
     and Z raw for (f, r).
   - *Raw for (f, r)* (§17):
     - val dim W is ledgerD-moderate and 1 ≤ dim W;
     - r > 0 and val r is not ledgerD-tiny;
     - Z is legal and within [0, 1], and Z(S, x) depends on x only through the columns of S.
   - *The estimates*, for masks inside the deck and with μ = r/res(β)^37:
     - r/10^6 ≤ D(Z({i}), Z(∅))/dim W for i in the deck;
     - D(Z(S), Z(∅))/dim W ≤ 2^100·r·(res|S| + 1);
     - E_(Z(S))(align f(c))/dim W ≤ μ when f(c) is focused on S;
     - D(Z(S), Z(p S)∘ren p)/dim W ≤ μ when p is local to the deck;
     - Γ(Z(a), Z(b), Z(c), Z(d))/dim W ≤ μ when Rect(a, b, c, d).
   - Status T1. Library: `Kayak/Raw.lean` (Raw, raw). Comparison: M2 §13.2.4 (p. 358).
2. **§8(b), the charge theorem.** If ledgerD ≤ G, Gossip(V) and NoPort(V), every file f has a charge
   (f, X, r). A charge means:
   - dim V = 1, and X : Vertex → flags of V is legal and within [0, 1];
   - r > 0, val r is not ledgerD-tiny, and variance(X) = res(cols)·r;
   - E_X(ren q) ≤ r/res(cols)^8 for every permutation q of the columns;
   - E_X(align f(c)) ≤ r/res(cols)^8 for every column c;
   - E_X(single(j, u)) ≤ 2^80·r for every column j and packet u.

   Status T1. Library: `Current/Charge.lean` (Charge, charge). Comparison: M2 §§13.2.2–13.2.3
   (pp. 354–358).
3. **§7, the power law.**
   - *Hypotheses.* c a clock at G with not Port(c, V); dim V = 1; Gossip(V); Room(c, I, Route_n(J));
     n G-moderate with 1 ≤ n ≤ iterCap; g a net with vertices I and seeds J.
   - *Conclusion.* Some X : I → flags within [0, 1] has not variance(X) ≤ₐ_d 0 and
     res(n)·edge(g, X) ≤ 100·variance(X).
   - Status T1. Library: `Current/Power.lean` (power_law). Comparison: MetricPoincareInequalities
     §9(c)(iv).
4. **Supporting theorems, final targets as filed** (T1):
   - §1(a)–(c): types with air, the sizes, and Room(c, Vertex, Route_steps(Gen)) when v(ledgerD) ≼_q 1;
   - §2: the witness of a failed port;
   - §3(a)–(e) (with C4);
   - §4(a)–(d);
   - §5(a)–(c);
   - §6(a)–(d);
   - §8(a), the split of a mixed bound;
   - §9(a)–(c);
   - §10(a)–(b) and its opening inequalities (with C4);
   - §11(a), the run theorem;
   - §12(a)–(d);
   - §13(a)–(c);
   - §14(a)–(d), with the signal (d);
   - §15(a)–(c);
   - §16(a) and §16(b), the freeze;
   - §17(a)–(b), print and raw.

**General statements beside the filed ones** (item 3 of the brief).
- **G1, the energy inequality for commuting permutations** (addition A1 to CATZeroSpaces, under
  Suppliers).
  - *Setting.* K is a linearly ordered field and S a finite nonempty set. D : S × S → K is symmetric with
    D(w, y) + D(x, z) ≤ D(w, x) + D(x, y) + D(y, z) + D(z, w) for all w, x, y, z. For a permutation σ of
    S, put E(σ) = |S|⁻¹·Σ_x D(x, σx).
  - *Statement.* E(σ⁻¹) = E(σ), and for commuting permutations g, h:
    E(gh) + E(g⁻¹h) ≤ 2E(g) + 2E(h).
  - *Route.* Sum the quadrilateral inequality at (x, gx, ghx, hx). By symmetry and reindexing by g
    and h, the four sides give 2E(g) + 2E(h). The diagonals are D(x, ghx) and D(gx, hx), which give
    E(gh) and E(hg⁻¹).
  - *Corollaries:*
    - (i) translations of a finite abelian group: E(a + b) + E(b − a) ≤ 2E(a) + 2E(b). This is the
      clause the ArithmeticTensorProductFormulaPartV design adds to CATZeroSpaces, there for real D.
    - (ii) the filed clause: if h² = id and gh = hg, then E(gh) ≤ E(g) + E(h), because g⁻¹h = (gh)⁻¹.
    - (iii) E(h₁⋯h_k) ≤ Σ_i E(h_i) for pairwise commuting involutions, for k ≥ 1, and for k = 0 when
      D vanishes on the diagonal.
    - (iv) D(x, y) = d(φx, φy)² for a map φ into a CAT(0) pseudometric space satisfies the hypotheses
      (CATZeroSpaces §1.3).
    - With S = {0, 1}^q and the coordinate flips, (iii) is the cube inequality (Enflo type 2 with
      constant 1).
  - §3(c)–(d) here are the flag and residue-average forms. Their filed routes prove them directly, so
    no route waits for G1.
- **G2, Layer 1 for every object.** The hypothesis dim V = 1 enters these statements only through
  e ≤ dim V on flags within [0, 1] (SamplingFromExpandingNets §8(d)). The statements are:
  - §3(a), third and fourth claims;
  - §3(b), second claim;
  - §6(b)–(d) and the definition of a trail;
  - §7;
  - the midpoint bound of §10.

  They hold for every object V once each error 2ε of a single perturbation becomes (1 + dim V)·ε. If
  a − b ≤ ε and 0 ≤ a ≤ √(dim V), then a² − b² ≤ 2a·ε ≤ (1 + dim V)·ε. In §7 take
  ε = W/(5000·(1 + dim V)·N). Then the step bound 84W/10000 and the final 12W/10000 are unchanged, and
  so is the conclusion. The design states these general forms. The filed forms are their case
  dim V = 1 and stay final targets. §8 onwards keeps dim V = 1, which NoPort(V) and the charge contain.
- **G3, the standard two-sided sampling lemma** (§16(a), standard form). I is a finite type, P a
  finitely supported probability on J, b ≥ 10 and n ≥ b^8. Suppose |f(i, j)| ≤ b on I × supp P and
  log|I| ≤ b. Then some x₁, …, x_n ∈ supp P have |(1/n)·Σ_k f(i, x_k) − E_P f(i, ·)| ≤ 1/b for all i.
  - It is statable at the pins and stays a lemma of §16, as filed.
  - Its route applies ApproximateNashEquilibria 3.1 (`exists_isKUniform_ge`) to the 2|I| functions
    (b ± f(i, ·))/(2b), with ε = 1/(2b²) and k = n. ObstructionToMixing cites the same theorem the
    same way.
  - Name once that the library's proof (`XTR/Empirical.lean` `empirical`) uses an exponential
    potential instead.

## Suppliers

**On the board** (designs and targets; none is in `merge-order/ORDER.txt` yet; this part follows all of
them). I checked every cited id in each filed text (report).
- **HyperfiniteLengthCategories** (design #42849): §5 (transfer); §§8–12 (testable types, legality).
- **HyperfiniteLengthCategoriesPartII** (design #42868):
  - §1 (≼, ≺, ≤ₐ), §2 with (e) (testability);
  - §6 (R_G, res, val; √ in (c));
  - §7(b), (d) (internal approximation, small types), §8(c) (moderate bounds);
  - §10(b) (internal probabilities), §11(c) (residue integrals);
  - §12(b)–(d) (sums, reindexing, averages and the product rule);
  - §13(d)–(e) (telescoping, exact forms);
  - §14(c)–(d) (Q_i, QS_i, Slack_i, SlackS_i, Cloud_i and their gaps) and §14(f) (internal
    permutations).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §4, §9, §§15–17 with §17(d) (C4).
- **HyperfiniteLengthCategoriesPartIV** (design #42876): §§2–4 (flags, within, +, scale).
- **HyperfiniteLengthCategoriesPartVI** (design #42895):
  - §10(b) (the distance d);
  - §11(b) (d(pi x, pi y)² = Σ d(x_i, y_i)²);
  - §13(a) (pseudometric), (b) (mid, CN, the two-pair bound), (c) (quadGap ≥ 0 and its bound),
    (d) (Rect), (e) (bits, packets, tapes, sew, align, pure, himage).
- **SamplingFromExpandingNets** (design #42916):
  - §1 with (a) (clocks, d = res q, 1 ≺ d);
  - §2(a)–(b) (balanced maps; decks, write, cap);
  - §6(a)–(c) (nets, variance, edge, expansion, Port);
  - §8(a), (d) (C4), with §8(c) compared;
  - §9(b)(i)–(ii) compared.
- **MetricPoincareInequalities** (design #42700): §§5(b), 6(b), 7(a), 9(c)(iv), compared only (C3).
- **ExtractionOfGaussianFlags** (Part I, #42163, triage submitted):
  - the constants ledgerD = QS_510000000 and iterCap = Slack_680000000;
  - Stack and its closure under powers and sectors (§4(b));
  - NoPort (§5(c)).

  Part I's triage lists exactly these ids for this part, and the declarations are in
  `XTR/{BaseSpec, Stack, Input}.lean`.
- **ExtractionOfGaussianFlagsPartII** (#42164, claimed; no triage file): §2(d) (propagation) and
  §15(c) (Gossip). Both were checked in its issue text, and the declarations are
  `XTR/DAG/Time.lean` `propagate` and `XTR/DAG/Gossip.lean` `Gossip`.

**On main.**
- **CATZeroSpaces** §1.3 (the quadrilateral inequality), with the addition A1. No open pull request
  changes CATZeroSpaces (`roadmaps overlaps`).
- **ApproximateNashEquilibria** 3.1, the sampling theorem `exists_isKUniform_ge` (G3).

**Mathlib** (checked at the pin): `Equiv.Perm.exists_extending_pair` (§§9(b), 15(a)). The routes'
other standard facts are transfers of Nat.card bounds and of the factorial bound n! ≤ 2^(n²).

**Addition A1. To CATZeroSpaces, the section on the averaged quadrilateral inequality.**
- *Statement.* G1, with its corollaries (i)–(iv), over a linearly ordered field.
- *What is already stated*, by mathematical object (report, "Searches"):
  - CATZeroSpaces §1.3 states the pointwise quadrilateral inequality for real CAT(0) pseudometric
    spaces. Tau Ceti has Reshetnyak's inequality, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`.
    Neither averages over a permutation.
  - The ArithmeticTensorProductFormulaPartV design (board pull request #42388, under review) adds a
    section "§1.4, the averaged quadrilateral inequality" to CATZeroSpaces. It is stated for a real D
    on a finite abelian group and its translations. That is corollary (i), over ℝ, and at exponent 2
    the translation case of (ii).
  - ContinuousRankLatticesAndFiltrationsPartII §5.1 (#7002) states the cube inequality for real
    pseudometric spaces with the quadrilateral inequality. That is the case {0, 1}^q of (iii).
  - Nothing states the permutation form, the ordered-field form or (ii) for a general finite set.
- *Recorded as the addition.* The whole of G1. Only special cases and other generalities of it are
  stated, so the whole statement is the addition.
- *One section, one owner.* HyperfiniteLengthCategoriesPartIII's triage (its C9) settled a similar case
  the same way: the board should have one such section.
  - If the ArithmeticTensorProductFormulaPartV unit lands first, A1 generalises its statement in place
    and keeps its clause as corollary (i).
  - Otherwise this part's unit writes the section with both.
  - Until the unit exists, cite it in layer form: "CATZeroSpaces Layer 1 (its section on the averaged
    quadrilateral inequality)".
- *Blocks nothing.* No route here uses A1 (G1). If CATZeroSpaces does not take it, the Classification
  of §3 names it as prose.
- *Placement.* The statement has an ordered-field form, like the addition
  HyperfiniteLengthCategoriesPartVI asks of CATZeroSpaces §1.3 ("metrics with values in an ordered
  field"). The two should sit side by side.

## Consumers

- **ExtractionOfGaussianFlagsPartIV** (#42166). It starts from §17(c) and also uses the ids of C1.
- **Through Part IV:** the first half (Part IV §20), and so the extraction theorem, stated in Part I §8
  and proved in Part VI §17. VerticalFluxReduction I–III (#42191–#42193) take that theorem as an input.
- **The end goals the filing names:** TateShafarevichFiniteness (main), RankAndOrderOfVanishing (#7620)
  and ZerosOfEllipticLFunctions (#7622). The filing says their formal proofs feed the family's two
  results into one refinement step. None cites this part directly.
- **Through A1:** CATZeroSpaces' later sections and its citers, among them
  ArithmeticTensorProductFormulaPartV §4.1 (square functions, shifts and scatter), whose design cites that section.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | §13 (p. 348); Theorem 13.5 (p. 350); §13.2.2 with Definition 13.10 (p. 354); §13.2.3 (p. 356); §13.2.4 (p. 358) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | the 30 restated files of `EllipticRank/XTR/{Current, Kayak}` and `XTR/Empirical`, by declaration (C2) | same repository and commit; `author-page`, certified |

- Both keys are the ones the family's other manifests use (Part I, SamplingFromExpandingNets).
- The manuscript is machine-written and not refereed. It is cited only in the Difference lines, which
  are comparisons. The library is consulted as text, and nothing was built.
- No text is missing, so `needs-references.toml` is not written.
- The general addition A1 and the standard lemma G3 need no further source: their routes are written
  out (G1, G3), and G3 rests on ApproximateNashEquilibria 3.1.

## Risks

- **R1. Foundations far above the library.**
  - Every object rests on HyperfiniteLengthCategories I–IV and VI, SamplingFromExpandingNets, and
    Parts I and II of this family. These are open board designs and targets. None is in the merge
    order, and Part II has no triage yet.
  - This part can be designed now against their filed numbers, and it merges only after them.
  - If a supplier renumbers, the design follows that supplier's table from filed ids to sections
    (C4).
- **R2. The acceptance test.** The three headlines need length categories, flags, R_G, nets, Port,
  Stack, NoPort and Gossip, which neither pinned library has. Until the suppliers' `Suggested` modules
  exist, the test states only G3 and the finite permutation lemmas (C9). Elaboration time of the
  imported modules must be watched.
- **R3. Coordination of A1.** Two designs (ArithmeticTensorProductFormulaPartV and this one) would add
  to the same CATZeroSpaces section. The board must keep one section (Suppliers). A1 blocks nothing.
- **R4. Unrefereed source.** The closed terms are claims of a machine-written collection. Triage
  checked these by hand:
  - every filed library locator against its declaration;
  - the headline structures Raw and Charge against the filed definitions;
  - the routes of §§1–17 with every constant (C7, report).

  It found no mathematical error. It found the homonyms of C5, the walk that differs from
  SamplingFromExpandingNets §9 (Scope), and the `build/main.tex` locators replaced in C2.
- **R5. Length and hidden arithmetic.** There are seventeen sections, with sizes up to β^1600 and
  constants up to 2^100. The Lean hides the comparisons in tactics. A slip in a constant would make a
  final target false; the design keeps the filed constants and writes each comparison out (C7).
- **R6. Notation load.** The homonyms of C5 (above all "deck", "walk", "trail" and "Route_n") are traps
  for the design and for Part IV's citations. The design settles them in its Conventions before §1.
