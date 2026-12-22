Verdict: part-ii
Name: ExtractionOfGaussianFlagsPartVI
Base: ExtractionOfGaussianFlags
Owner: none

# Extraction of Gaussian flags, Part VI: from a located cube to a ray certificate; the second half and the extraction theorem

This target was filed as board issue #42168. The filed text (`packages/ExtractionOfGaussianFlagsPartVI/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general statements G1–G2 below. The report
(`reports/TARGET-ExtractionOfGaussianFlagsPartVI.md`) records the searches and the checks.

The most important items:
- **C1.** Part I (§8), Parts II–V and VerticalFluxReduction I–III cite this part by its filed numbers:
  §§16(c) and 17, and in prose §4 and §§13–14. Keep every section number and clause letter.
- **C3.** The Needs lines cite only Part I, Part IV §§1(b)–(c) and 20, Part V, HyperfiniteLengthCategories
  I–IV and VI, and Mathlib. Parts II and III enter only through Part I's definitions of Writes, Carries
  and Fields, which are hypotheses here. The filed locator "FloatingPointArithmetic §5" is wrong: the
  boundary on stochastic rounding is in that roadmap's section "Beyond this roadmap".
- **C5.** The filing reuses words for different objects, inside this part (pool, launch, run, dial, X,
  field, warm, hot, gap) and against its suppliers and siblings (Band, grid, Reads, raw, Cell, Page,
  Row, full, point, display, clip, K, Box, deck, walk). The design gives each object one name in prose.
- **G1.** The general prediction identity of the filed §12 holds under a weaker hypothesis and for values
  in a Banach space. It stays stated and proved in this part's §12, as filed, on no route. No roadmap
  on main owns it; Tau Ceti states only its case k = 0 conditioned on the sample mean.
- **R1.** Every object rests on board designs not yet written: HyperfiniteLengthCategories I–IV and VI,
  and Parts I, IV and V of this family. Parts IV and V are claimed targets with no triage yet. The
  two headlines are statable as soon as Part I's `Suggested` module exists (C9).

## Scope

**The family.** ExtractionOfGaussianFlags has six parts. This target is Part VI, the last.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | ExtractionOfGaussianFlags | #42163 (design #43145) | ray certificates, recipients, stacks; Output (§6(b)), Fields (§7(f)); the extraction theorem stated (§8); the stackable test (§§9(e), 14(e)) |
| II | ExtractionOfGaussianFlagsPartII | #42164 (design #43177) | tight sectors, lattice iteration, the vertical channel; Writes (§11), Carries (§26(c)) |
| III | ExtractionOfGaussianFlagsPartIII | #42165 (design #43190) | from a failed Poincaré inequality for flags to a raw cube |
| IV | ExtractionOfGaussianFlagsPartIV | #42166 (claimed) | from a raw cube to a located cube; the grading cost of shifted bins (§1); the first half, Fields(O, P) (§20) |
| V | ExtractionOfGaussianFlagsPartV | #42167 (claimed) | permutation menus, random 0/1 maps and codecs, the calculus of rays, one-step Gaussian expansions (§24) |
| VI | ExtractionOfGaussianFlagsPartVI | #42168 (this) | from a located cube to a ray certificate; the second half (§16(c)); the extraction theorem (§17) |

The family restates the collection's Lean form of M2 Theorem 13.5 "Extraction of Gaussian flags"
(p. 350). This part proves its second half, then the theorem itself:
- **the second half** (§16(c)): for every equipped pair whose fields hold (Fields(O, P), Part I §7(f)),
  the output Output(P) (Part I §6(b)) holds;
- **the extraction theorem** (§17): Part I §8 holds, as the composition of the first half (Part IV §20)
  with §16(c).

**Why `part-ii`.** This part continues ExtractionOfGaussianFlags in its own direction. It proves the
statement that Part I §8 states, from the definitions of Part I §§6–7. Part I's triage gives Part I
the verdict `design` and records that Parts II–VI become `part-ii` on it, as Parts II and III already
are (`packages/ExtractionOfGaussianFlagsPartII/target.md`, `packages/ExtractionOfGaussianFlagsPartIII/target.md`).

**No merge and no duplicate.** I compared the target with every open target and design on the board,
by mathematical object and by library file (report, "Searches").
- *ExtractionOfGaussianFlags I–V.* Each restates other files of the collection's library. This filing is
  the only one that restates `XTR/Play` (39 files), `XTR/Launch` (15 files), `XTR/Second.lean` and
  `XTR/Main.lean`. Part IV restates `XTR/Grade` and `XTR/Reef` and owns the grading cost of shifted bins
  (its §1), which §4 here applies. Part V restates `XTR/Lookup`, `XTR/Dither`, `XTR/Lab` and
  `XTR/Taylor.lean`, the calculus of rays this part runs on. Suppliers, not second owners.
- *VerticalFluxReduction I–III* (#42191–#42193) take the extraction theorem as one input of the flux
  theorem and cite §17 here. Consumers.
- *HyperfiniteLengthCategories I–IV, VI* (designs #42849, #42868, #42875, #42876, #42895) are suppliers.
  None restates a file of this part.
- *Exchangeability.* The completed Exchangeability roadmap, PolyaUrnsAndExchangeableSequences and
  OperatorsOnBochnerSpaces §1.4 (all on main) and Tau Ceti's `TauCeti.Probability.ExchangeableFamily`
  library do not state G1; the nearest statement is its case k = 0 conditioned on σ(sample mean) (G1).
- *Rounding.* FloatingPointArithmetic (main) leaves stochastic rounding out ("Beyond this roadmap").
  QuasiMonteCarloSparseGridsAndTractability §3.3 averages integration errors over random shifts of a
  lattice, which is a different statement. No roadmap or library states G2.
- *Lindeberg replacement.* RandomMatrices §2.5 (main) plans the finite Lindeberg inequality for
  independent coordinates; Part V §24 asks it for the martingale-difference form. §13 here runs one
  replacement step with the moments of §12 in place of independence, and cites only Part V §24.
- *Libraries.* Neither pinned library has length categories, flags, rays, decks or certificates. Mathlib
  has `Equiv.Perm.viaEmbedding` (§2(b)) and `MeasureTheory.condExp` (G1).

**What this part owns.** The seventeen filed sections in five layers, with the filed numbers (C1). The
filed titles use library words (banks, seats, stock, decks, waves, late decks, the finale). Recommended
titles (C8):

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. Index types of bounded logarithmic size; quantized temperatures; a compiled menu and the stock of a located cube | 1 | Index types whose logarithmic size is moderate; banks, cells, pages and token names | T1 |
| | 2 | Seat maps, stamps of integer weights, quantized temperatures and the variance identity | T1 |
| | 3 | Compiling a menu onto blocks; the stock of a located cube; four-ray gaps; pairings with an invariant test | T1 |
| 2. Grading by shifted bins; rounding averaged over shifted grids; opposed integral rays and their first statistics | 4 | Grading the stock by shifted bins; the packed tray | T2 |
| | 5 | Rounding averaged over equally spaced grid shifts; the integral rays of the grading | T1 for (b) and the bound of (c); T2 |
| | 6 | Opposed pairs of integral rays indexed by token names; playing, even and free families; gains | T2 |
| | 7 | The first statistics; the family of the stock and its symmetries | T2 |
| 3. Sampling; a band of positive variance on the probe bank; transport and vertical carry | 8 | Uniform samplings of lanes that intertwine permutation actions | T2 |
| | 9 | A band of positive variance chosen on the probe bank | T1 for (c); T2 |
| | 10 | Slicing, transport by random 0/1 maps, writing and vertical carry | T2 |
| | 11 | Transfer of the statistics along transports (late families) | T2 |
| 4. Predictions from exchangeability; one replacement step; the Gaussian law | 12 | Predictions from exchangeability; the general prediction identity (G1) | T1 for (a)–(c), (e) and G1; T2 for (d), (f) |
| | 13 | One replacement step with the remaining variance carried in the test | T1 for (a) and the identities of (b); T2 |
| | 14 | The Gaussian squared-hinge law of the certificate's flags | T2 |
| 5. The certificate and the extraction theorem | 15 | A ray certificate from one late family | T1 |
| | 16 | The second half: the fields give the output | T2 |
| | 17 | The extraction theorem for Gaussian flags | composition exact; T2 through §16 |

The layers are what §16(c) needs, worked backwards. A ray certificate (§15) needs a late, free family
of integral rays with an accent and a sampling (§§8, 11, 14). Lateness needs a variance band and the
transport and carry of §10, which act on the family built from the stock (§§6–7). The stock is the
located cube that Produces gives (§3), graded and rounded (§§4–5). The order is forced: each layer uses
only earlier ones.

**Boundaries.**
- *Not here.* The definitions of ray certificates, Output, located cubes, Produces, Writes, flag
  transfer, Carries and Fields (Part I §§6–7). The statement of the extraction theorem (Part I §8). The
  first half (Part IV §20) and its inputs (Part II §§11, 26(c); Part III §17(c); Part IV §19(b)).
- *Hypotheses, not proved here.* Fields(O, P) in §16; Writes(O) and Carries(O, P) in §10(d)–(e).
- *Imported by name and section* (Suppliers): HyperfiniteLengthCategories I–IV and VI; Part I §§2,
  4(b), 5(a), 6, 7(a)–(f), 8 and its Constants; Part IV §§1(b)–(c), 20; Part V §§4–5, 9–24.
- *Compared only:* M2 (C2); RandomMatrices §2.5 (through Part V §24); FloatingPointArithmetic,
  "Beyond this roadmap"; OperatorsOnBochnerSpaces §1.4 and Tau Ceti
  `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` (G1).
- *General statements owned here:* G1 and G2. No supplier is asked for an addition.

### Conventions binding on the design

**C1. Section ids.** Keep §§1–17 and every clause letter. New clauses take the next free letter or a
prime. Filed targets that cite this part:

| Target | Ids cited |
| --- | --- |
| ExtractionOfGaussianFlags (#42163) | §§16(c), 17 (its §8 and Scope) |
| ExtractionOfGaussianFlagsPartII, PartIII (#42164, #42165) | §§16(c), 17 (Scope) |
| ExtractionOfGaussianFlagsPartIV (#42166) | §4 (prose: it applies Part IV §1), §§16(c), 17 |
| ExtractionOfGaussianFlagsPartV (#42167) | §§13–14 (its §24 Classification), §§16(c), 17 |
| VerticalFluxReduction I–III (#42191–#42193) | §17 (Scope) |

Part V's filed text also writes "Part VI" inside its lists of HyperfiniteLengthCategories ids (Part VI
§§7, 10, 12–14 there). Only its §24 Classification ("Part VI §§13–14 run the replacement") means this
part; Part V's design should write the full name there.

**C2. Citations of the sources.**
- M2 (OAI26TSF) is cited by printed number and printed page, never by the lines of `build/main.tex` the
  filing gives. Printed pages equal page positions (running heads checked): Theorem 13.5, p. 350;
  §13.2, pp. 352–382; §13.2.2, p. 354; §13.2.6, p. 365; Definition 13.14, p. 367; §13.2.7, p. 371;
  §13.2.8, p. 375; §13.2.9, p. 379.
- The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line.
  The filed Source ranges are line ranges; the design turns each into declarations. The headline and
  section declarations, each checked in its file: `Main.lean` solver (§17); `Second.lean` Fields.output
  (§16(c)); `Play/Run.lean` Deck.play (§16(a)); `Play/Cast.lean` finale (§16(b)), First.cast and
  Marked.transfer (§16(d)); `Play/Output.lean` Sampling, Show, Deck.output (§15); `Play/CLT.lean`
  Late.clt (§14(a)); `Play/Field.lean` Late.field (§14(b)); `Play/Span.lean` gain_step, tiny_span,
  prefix_avg (§12(a)–(c)); `Play/Predict.lean` Predict, Predict.first, Predict.second (§12(d)–(f));
  `Play/Band.lean` First.band (§9(c)); `Launch/Stock.lean` Stock, farm (§3(c)); `Launch/Silent.lean`
  silent (§3(d)); `Launch/Anchor.lean` packed (§4(c)); `Launch/Wind.lean` overhead, tune_soft (§5(c));
  `Launch/Pack.lean` primed (§7(c)); `Launch/Rehearse.lean` marked (§7(d)); `Launch/Project.lean`
  sample (§8(b)); `Play/Seat.lean` seat (§2(a)); `Launch/Keys.lean` compile (§3(a)).
- Library names are written in plain type, so that the gate does not read them as pinned-library names.

**C3. Direction of supply.**
- Needs lines cite only: Part I; Part IV §§1(b)–(c), 20; Part V; HyperfiniteLengthCategories I–IV, VI;
  Mathlib. No Needs line cites Part II or Part III; their results reach this part only as the clauses of
  Fields(O, P) and the definitions of Part I §7.
- The ids checked in the supplier filings (report): Part IV §1(b) (bill_g, the moment form), §1(c)
  (loss_g ≥ 0, its two bounds, the edge bound), §20; Part V §§4, 5, 9, 10, 11(a)–(g), 12, 13(b), 14(a),
  16(b), 17, 18, 19(a), 20(b), (d), 21(b), 22(b)–(c), 23(b), 24(a), (c);
  HyperfiniteLengthCategoriesPartII §§1(a), 2(e), 8, 12, 13, 14(a)–(d); HyperfiniteLengthCategoriesPartVI
  §§5(a), 6(a), 7, 10, 12(d), 13(d), 14, 15(a)–(c), 16(a), 16(d).
- RandomMatrices §2.5 and FloatingPointArithmetic are cited only in Classification lines. Write the
  latter's locator as its section "Beyond this roadmap", not "§5" (its Layer 5 is accumulated rounding
  factors).

**C4. The size hypothesis.** The Lean's class on a scale is `Deep` (`Play/Dials.lean`), a proposition with
one field, ledgerD ≤ G. The README writes the hypothesis ledgerD ≤ G and never calls it "deep". The
filed sentence "No deep term occurs in these files" is checked: none of the 56 files contains `sorry`,
`axiom` or `admit` (report).

**C5. One word, one object.** The library name stays as the declaration name. In prose the design gives
each object below its own name, and names each supplier homonym once in its Conventions.
- *Inside this part:*
  - *pool*: the stock's map from sets of dots to rays (§3) against the gain pool = 1/N (§6);
  - *launch*: launch(f) = √(log 2/(f·J)) (§2) against the rays launch(r, s) (§5);
  - *run*: the soft rounding run(x) (§5) against the rays run(b, v, s, j) (§6);
  - *dial*: the hard curve dial(s) (§5) against the cell curves dial(c, s) (§6);
  - *X*: X_z(r) of the stock (§3) against the singleton rays X(u, s) of a family (§6);
  - *field*: field(d, e, f, v) (§14) against the residue field R and Fields(O, P);
  - *warm*, *tail*, *hot*: constants and curves against clauses of the same name ((warm), (tail) of §7,
    (hot) of §3, the curve hot of §13);
  - *gap*: the four-ray gap of §3 against the two-cut gap of Part V §12.
- *Against the family:* Band (Part I §3, submodular bands) against the variance band of §9; grid (Part I
  §11) against grid(n) of §9; Reads (Part I §9, reading a concert) against the type Reads of §1; raw
  (Part III's raw cube) against raw(s) of §9; cells of a grain (Part I §10) against the type Cell of §1;
  Row (Part III) against the type Row of §1.
- *Against suppliers:* Page against the page of a slicing (HyperfiniteLengthCategoriesPartVI §15(b));
  full = Pairing against the full sector (same, §14); point(u) against fine and unit points (same, §10);
  displays (§8) against the displays of HyperfiniteLengthCategoriesPartVI §8; the constant clip against
  clip(X, b) (same, §7(b)); the constant K = Q_507000000 against K = 510000000
  (HyperfiniteLengthCategoriesPartII §14); Box(r) against boxes (HyperfiniteLengthCategoriesPartIV);
  "deck" against the decks of SamplingFromExpandingNets §2 and the deck of Part III §11; "walk" against
  SamplingFromExpandingNets §9 and Part III §5.

**C6. Statuses.**
- As filed: T1 for §§1–3, 5(b), the bound of 5(c), 9(c), 12(a)–(c), (e), 13(a) with the identities of
  13(b), 15 and G1; T2 for the rest. §17 is an exact composition and is T2 through §16.
- A T2 route is the Lean's ordered list of steps, each with the statement it applies. The design writes
  every step with its cited section, as filed, and never calls §16 or §17 T1.
- §12's general identity has no declaration in the library (checked: `Play/Span.lean` and
  `Play/Predict.lean` state only the residue forms).

**C7. The constants.** The Lean closes every comparison of constants by its tactics. The design writes
out each one with the facts of HyperfiniteLengthCategoriesPartII §14(a)–(d) it uses, and lists the
constants and precisions once in a table in the README's Conventions. I recomputed these by hand
(report, "Checks"); none needs changing: §1(a)–(b); §2(a), (c), (d); §3(a), (b), (d); §4(a) (the
bill with W = 0), §4(c); §5(b)–(c); §7(b)–(c); §8(b); §9(c); §12(a)–(c); §13(a)–(b); §14(d). One is
loose: in §5(c) the telescoped sum is at most dim V, not 2·res(rawRad)·dim V (G2). The filed bound is
true and the design may keep it.

**C8. Titles by mathematics.** Layers and sections take the recommended titles above, or others named by
their mathematics. Library words (bank, seat, stock, deck, wave, horn, launch, bay, melt, late, accent,
shadow, finale) may stay as names of the objects they denote, but never as titles. No title follows a
section of M2.

**C9. The acceptance test.**
- *At the pins.* None of the objects of §§1–16 exists in the pinned libraries. `Suggested.lean` states:
  - G1, with Mathlib's `MeasureTheory.condExp`;
  - G2, over ℝ;
  - the real form of §12(a): for f : ℕ → ℝ and n > 0, some i < n has f(n) − f(0) ≤ n·(f(i + 1) − f(i)).
- *The headlines.* §16(c) and §17 use only Part I's definitions (Fields, Output, NoPort, Equipped) and
  the HyperfiniteLengthCategories objects beneath them. They become statable, each with `sorry`, as
  soon as Part I's `Suggested` module exists. The design states
  them then, importing it, and records them as not yet statable until then, as Part I's triage records
  its own headlines.
- No sorried data and no `set_option` (the library files set `synthInstance.maxSize`; do not copy it).

## Final targets

Notation, constants and suppliers' objects as filed. **(H)** marks a headline. Library locators are files
under `lean/OAI/NumberTheory/EllipticRank/XTR` at commit 25d68c0 (C2).

1. **(H) §17, the extraction theorem for Gaussian flags.** For all scales G, H, signatures, length
   categories C at G and E at H, objects O of C and recipients P on E: if O has no port (Part I §5(c))
   and O is equipped for P (Part I §5(b)), then Output(P) (Part I §6(b)). Route: Fields(O, P) by Part IV
   §20, then §16(c). Library: `Main.lean` solver. Comparison: M2 Theorem 13.5 (p. 350), proof §13.2
   (pp. 352–382), with the filed differences.
2. **(H) §16(c), the second half.** For all scales G, H, length categories C at G and E at H, objects O
   of C and recipients P on E: Fields(O, P) (Part I §7(f)) implies Output(P). The route is the filed one:
   a seating (§2(a)), the compiled menu (§3(a)), Produces at Dot (Part I §7(b)), the stock (§3(c)), its
   family (§7(a)), a sampling (§8(b)), then §16(b) with §4(c) and §7(c)–(d). Library: `Second.lean`
   Fields.output. Status T2.
3. **§16(a), (b), (d)** (T2). The output from a family with the first statistics, evenness, an accent and
   Box(rawRad) under Fields(O, P) and a solid stack (a); the same from a packed tray of a room with a
   marked family (b); the two transfers along a glass and a projector (d). Library: `Play/Run.lean`
   Deck.play; `Play/Cast.lean` finale, First.cast, Marked.transfer.
4. **§15** (T1). A late, free family in Box(maxRad), safe for ok, with P(V, ok), dim V > 0, a seating,
   an accent and a sampling gives Show(P, menu), with the certificate flag(v, x) = field(v)(roll x).
   Library: `Play/Output.lean` Deck.output.
5. **Supporting theorems, final targets as filed:** §1(a)–(b); §2(a)–(d); §3(a)–(d); §4(a)–(c);
   §5(a)–(e); §6(a)–(c); §7(a)–(e); §8(a)–(b); §9(a)–(c); §10(a)–(e); §11(a)–(d); §12(a)–(f);
   §13(a)–(c); §14(a)–(e).

**General statements** (item 3 of the brief).
- **G1, the general prediction identity for exchangeable blocks** (stated and proved in §12, as filed;
  on no route of this part).
  - *Setting.* A probability space (Ω, μ), a measurable space S, n ≥ 1 and 0 ≤ k < n. X : Ω → Sⁿ is
    measurable, and its law is invariant under every permutation of the coordinates k, …, n − 1 that
    fixes the coordinates 0, …, k − 1. (The transpositions of k with each i, k < i < n, suffice.)
    E is a real Banach space and h : S → E is strongly measurable with h(X_k) integrable.
  - *ℐ_k.* The σ-algebra of the events {X ∈ B}, B ⊆ Sⁿ measurable and invariant under those
    permutations.
  - *Statement.* Each h(X_i), k ≤ i < n, is integrable, and E[h(X_k) | ℐ_k] = (n − k)⁻¹·Σ_(k≤i<n) h(X_i)
    almost surely. Hence E[Z·h(X_i)] is the same for k ≤ i < n and every bounded ℐ_k-measurable real Z,
    in particular every bounded Z measurable for X_0, …, X_(k−1).
  - *What is more general than filed.* The filing assumes invariance under all permutations and real h.
    The filed route uses only the transpositions (k i), so the hypothesis weakens to the block. For a
    Banach space E, the average is ℐ_k-measurable because the simple functions approximating it can be
    averaged over the permutation group. The filed statement is the case E = ℝ with full exchangeability
    and stays a final target.
  - *Neighbours.* Tau Ceti `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` and
    OperatorsOnBochnerSpaces §1.4 state 𝔼(ξ_j | σ(M)) = M for the sample mean M of a finite exchangeable
    family, with σ-integrability. For integrable families that is G1 at k = 0 with h = id, followed by
    the tower property (`MeasureTheory.condExp_condExp_of_le`), since σ(M) ⊆ ℐ_0. G1 does not give the
    σ-integrable case, and they do not give G1.
  - *Placement.* No active roadmap on main owns finite exchangeable families in this form: the
    Exchangeability roadmap is completed, PolyaUrnsAndExchangeableSequences is about urns, and
    OperatorsOnBochnerSpaces §1.4 conditions only on σ(M). The filing asks no supplier for it and says it
    is to move to a roadmap of its own later. It stays here.
- **G2, rounding averaged over equally spaced grid shifts** (the scalar core of §5(b)–(c); stated here).
  - *Setting.* S ≥ 1 an integer and c : ℝ → ℝ nondecreasing and 1-Lipschitz. Write
    run_S(a) = max(⌊a⌋, ⌊a⌋ + 1 + S·(a − ⌊a⌋ − 1)).
  - *Statement.* For every real a:
    - ⌊a⌋ ≤ run_S(a) ≤ a and run_S(a) ≤ ⌊a + 1/S⌋;
    - (c(run_S a) − c(⌊a⌋))² ≤ c(⌊a + 1/S⌋) − c(⌊a⌋);
    - (1/S)·Σ_(k<S) (c(⌊a + k/S⌋) − c(run_S(a + k/S)))² ≤ (c(⌊a⌋ + 1) − c(⌊a⌋))/S ≤ 1/S.
  - If c takes values in [−R, R], the last bound is also at most 2R/S, which is the filed form of §5(c)
    (c = chop, R = rawRad, S = skips, a = Kx).
  - The filed routes of §5(b)–(c) prove it. It is statable at the pins.

## Suppliers

**On the board** (designs and claimed targets; none is in `merge-order/ORDER.txt` yet; this part follows
all of them). I checked every cited id in each filed text (report).
- **ExtractionOfGaussianFlags** (Part I, design #43145): Constants (ledgerD, accuracy, certRadius, lanes,
  locPrice, locTier, rowCap); §2 (htail, howe and their residues); §4(b) (stacks); §5(a)–(c) (recipients,
  equipment, no port); §6 with (b)–(d) (temperatures, spin, σ, ray certificates, Output, testable lanes);
  §7(a)–(f) (LocStep, located cubes, Produces, Writes, flag transfer, Carries, Fields); §8.
- **ExtractionOfGaussianFlagsPartIV** (#42166, claimed): §1(b)–(c) (bill_g, loss_g, the edge bound);
  §20 (the first half).
- **ExtractionOfGaussianFlagsPartV** (#42167, claimed): §4 (patches, echo, Scripts, hlength); §5 (tilts);
  §9 (codecs); §§10–11 (ensembles, rays, metric laws, nearness); §12 (the two-cut gap); §13 (calibrated
  systems, beams); §14 (gentle and tame curves); §16 (folds, waves); §17 (rooms, pullbacks); §18
  (cables, wires, twins); §19 (glasses); §20 (costs, ladders); §21 (trays, slices); §22 (projectors,
  Follows, packed trays); §23 (keyed families); §24 (one-step Gaussian expansions).
- **HyperfiniteLengthCategories** (#42849): §§5, 8 (transfer, the horizon and testable types), §§9–12.
- **HyperfiniteLengthCategoriesPartII** (#42868): §1(a) (≼, ≺, ≤ₐ, =ₐ), §2 with (e), §§5–7 (R_G, res),
  §8 (extrema), §12 (residue sums), §13 (telescoping), §14(a)–(d) (Q_i, QS_i, Slack_i, SlackS_i, Cloud_i
  and their gaps).
- **HyperfiniteLengthCategoriesPartIII** (#42875): §1 (precisions), §4, §9, §§14–17.
- **HyperfiniteLengthCategoriesPartIV** (#42876): §§2–7, 10.
- **HyperfiniteLengthCategoriesPartVI** (#42895): §5(a), §6(a) (superadditivity of the pairing, the
  energy of a sum), §7, §10, §12 with (d), §13 with (d), §14, §15(a)–(c), §16 with (a), (d).

**On main.** None on a Needs line. Compared: RandomMatrices §2.5; FloatingPointArithmetic, "Beyond this
roadmap"; OperatorsOnBochnerSpaces §1.4.

**Libraries** (each name checked in the pinned source):
- Mathlib: `Equiv.Perm.viaEmbedding` with `Equiv.Perm.viaEmbedding_apply` and
  `Equiv.Perm.viaEmbedding_apply_of_notMem` (§2(b)); `MeasureTheory.condExp`,
  `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `MeasureTheory.condExp_condExp_of_le` (G1).
- Tau Ceti: `TauCeti.Probability.ExchangeableFamily` and
  `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` (G1, comparison).

**Additions.** None. The filing asks no supplier for an addition, and G1 and G2 are stated here.

## Consumers

- **ExtractionOfGaussianFlags** (Part I): its §8 is proved by §17 here. Parts II–V name §§16(c) and 17 in
  their Scope lines (C1).
- **VerticalFluxReduction I–III** (#42191–#42193): the vertical flux reduction takes the extraction theorem
  as one of its two inputs and cites §17.
- **Through them**, the end goals the filing names: TateShafarevichFiniteness (main),
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open pull requests).
- **G1 and G2:** later users of finite exchangeable families and of rounding averaged over shifted grids.
- Supplier coordination: HyperfiniteLengthCategoriesPartVI's triage lists its consumers by id and leaves
  out this part. Its design should add §§5(a), 6(a), 7, 10, 12(d), 13(d), 14, 15(a)–(c), 16(a), 16(d)
  for ExtractionOfGaussianFlagsPartVI.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | Theorem 13.5 (p. 350); §13.2 (pp. 352–382); §13.2.2 (p. 354); §13.2.6 (p. 365); Definition 13.14 (p. 367); §13.2.7 (p. 371); §13.2.8 (p. 375); §13.2.9 (p. 379) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | the 56 files of C2, by declaration | same repository and commit; `author-page`, certified |

Both keys are those of Parts I and III. The manuscript is machine-written and not refereed; the library
is consulted as text, and nothing was built. G1 and G2 are proved by their own routes and need no
further source. No text is missing: `needs-references.toml` is not written.

## Risks

- **R1. Foundations far above the library.** Every object rests on HyperfiniteLengthCategories I–IV and VI
  and on Parts I, IV and V of this family. These are board designs or claimed targets, none written and
  none in the merge order. Part V supplies most of the calculus this part uses (§§4–24 there), and its
  triage does not exist yet. This part can be designed against their filed numbers, but it merges only
  after them. If a supplier renumbers, the design follows that supplier's table from filed ids to its
  sections.
- **R2. T2 routes.** Most of §§4–16 are T2: an exact statement with the Lean's steps in order, not a
  complete written proof. A design review may ask for more. The filed statuses are honest, and the
  design keeps them (C6). It writes each step with its cited section, and keeps the T1 inequalities
  written out where the filing gives them.
- **R3. The acceptance test.** At the pins only G1, G2 and the real form of §12(a) are statable. The two
  headlines need only Part I's definitions and become statable once Part I's `Suggested` module exists
  (C9).
- **R4. Unrefereed source.** Everything rests on a machine-written manuscript and library. Triage checked
  by hand the headline declarations against the files (C2), the absence of `sorry` and `axiom` (C4), the
  T1 routes and the constants of C7, the four-ray inequality of §3(b), and G1 and G2 (report, "Checks").
  It found one loose constant (§5(c), C7), one wrong locator (C3) and no mathematical error.
- **R5. Size and vocabulary.** Seventeen sections restate 56 library files, with many library names and
  homonyms (C5). The design needs one table of constants and precisions and one glossary of names.
