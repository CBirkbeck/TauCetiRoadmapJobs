Verdict: part-ii
Name: TorsionGridTransferMatricesPartV
Base: TorsionGridTransferMatrices
Owner: none

# Transfer matrices on torsion grids, Part V: change of centre of jet packets along paths, the walk through coordinate arcs, the two class statements on matrix kits of arenas, and the matrix theory under eight classes

Filed as board issue #45538. It is Part V, the closing part, of the five-part roadmap
TorsionGridTransferMatrices.
- Parts I–III are board designs: `packages/TorsionGridTransferMatrices/target.md` (#46539),
  `packages/TorsionGridTransferMatricesPartII/target.md` (#46751) and
  `packages/TorsionGridTransferMatricesPartIII/target.md` (#46750).
- Part IV is the claimed target #45537. It has no brief yet. Its filed text is the body of its board
  issue.

The design reads the whole filed text in `packages/TorsionGridTransferMatricesPartV/filed.md`. This
brief records the verdict. It binds the design to the conventions C1–C11, the general statements
G1–G2 and the notes N1–N4 below. The report (`reports/TARGET-TorsionGridTransferMatricesPartV.md`)
records the searches and the checks.

The most important items:
- **Verdict.** A Part of an existing roadmap, as filed: Part V of TorsionGridTransferMatrices.
  - It restates 20 files of the collection's Lean (`ShaAV/MX/Path/*`, `ShaAV/MX/Assembly/*`,
    `ShaAV/MX/Theory`, `ShaAV/SF/ArenaImpossible`, `ShaAV/MX`). No roadmap, open pull request, board
    package or other filing restates them.
  - Parts I–IV supply it. TateShafarevichFinitenessPartII (#45545) plans to consume its two classes
    and its headline.
- **C3 (one owner for rows).** The rows Row(G, ω, N, k) and their keys of filed §1(b) are the probe
  rows of Part IV §2(f). The collection's Lean defines them twice, with one formula
  (`MX/Path/Key.lean`, `MX/Loc/Rows.lean`). The design cites Part IV for them. 1.1(b) keeps only
  the clauses Part IV does not state.
- **G1 (principle 3).** The support, action and inverse of probe-side matrices (filed §1(d)(iii)–(vi))
  and the three shear lemmas (§1(e)(i)–(iii)) hold over every commutative ring. They need no
  admissibility. This is new 1.1(g).
- **G2 (principle 3).** Each of the eight classes of the headline has an instance in a filed part,
  none of them a deep term. So the matrix theory holds with no class argument. This is new 2.5(f).
- **R1.** Every supplier but two Mathlib facts is a board design or a target. Part IV has no brief.
  The headline is not statable at the pins. The acceptance test states the ordinary mathematics
  (C10): rows, block matrices of operators on power series, and G1.

## Scope

**Why `part-ii`.**
- The filing is Part V of TorsionGridTransferMatrices. It continues the family in one direction:
  - It takes from Part I the vocabulary of packs and its conditions: margins, steps, overlaps, the
    interface ℛ(𝒜) and the kit (Part I §§1, 5).
  - It takes from Part II the sizes, the dimension bound, the frames and frameEval, the evaluation
    kit and the costs (Part II §§1–3).
  - It takes from Part III the four right-inverse classes with their instances (Part III §§9, 13,
    14).
  - It takes from Part IV the draws, the three kit classes, the kernel rank lemma and the probe rows
    (Part IV §§1, 2(d)(i), 2(f)).
- Nothing in Parts I–IV uses Part V as an input. Part IV's filing names "Part V §3(c)" as the place
  of the walk instance, and Part I's brief names Part V §§3(c), 5(e)(iii) as the instances that give
  ℛ(𝒜). Both are forward pointers in prose (N1).
- The name is used nowhere. `roadmaps overlaps` reports no such roadmap on main or in an open pull
  request. It is not in `merge-order/ORDER.txt`, on the job branch or on origin/main. On the board,
  only this package, the family's briefs and the filings that cite it name it.

**The files restated** (OAI26lib, commit 25d68c0; all fetched and read; report):
- §1: `ShaAV/MX/Path/{Chain, Key, Block, Side, Shear, Forward}`;
- §2: `ShaAV/MX/Path/{Space, Rank, Translate, Compare, Overlap}`;
- §3: `ShaAV/MX/Path/WalkProof`;
- §4: `ShaAV/SF/ArenaImpossible`, `ShaAV/MX/Theory`;
- §5: `ShaAV/MX/Assembly/{Basic, Price, Realize, Costs, Combine}` and `ShaAV/MX`.

Cited and not restated, and read:
- `MX/Path/{Tracks, Change}` ((T-a));
- `MX/Loc/{Rows, Rank}` and `MX/Assembly/API` ((T-d));
- `SF/Jets/MatrixKit`, `SF/ActData` and `SF/Switches` ((T-e)).

No restated file contains `sorry` or an axiom. `Classical.choose` occurs once, inside the proof of
`realize`. Every filed `file:line` and every declaration named with a line lands on that declaration
(file line = extraction line − 4).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned libraries.
The report, under "Searches", has the details.
- *TorsionGridTransferMatricesPartIV* (#45537, claimed) is a supplier.
  - It owns draws, packs of draws, the classes LocalizationKit, WalkKit and BridgeKit (its §1), the
    kernel rank lemma (§2(d)(i)), and the slot and probe rows with (down) and the coefficient rule
    (§2(f)).
  - Part V's rows and keys (§1(b)) are its probe rows, by object (C3). This is one definition that two
    filings state. It is settled by citation, not by a merge.
  - Everything else in Part V is outside Part IV: blocks of operators, sides and shears, spaces of
    simultaneous evaluations, translation, the change of centre, the walk, the class statements and
    the assembly.
- *TorsionGridTransferMatrices I–III* (board designs) are suppliers. Their briefs plan none of filed
  §§1–5 and list Part V as a consumer.
- *ArcsAndDiscsOnAmbientAbelianVarietiesPartIV* (board design #46522) owns the formal calculus: tracking,
  admissibility, AdmKit, PathKit, axes, increments and changes of probe (its §§2–5). Part V uses them
  ("taken", (T-a)). It restates none of its 22 files, and its brief lists Part V's citations.
- *TateShafarevichFinitenessPartII* (#45545, target) cites Part V §4(b), §4(c) and §5(e)(iii).
  - It plans the term of the arena step (its §§3–4) and the junction and period bound that take both
    classes (its §§5–6).
  - It defines neither class. It is a consumer.
- *TateShafarevichFiniteness* (main) plans neither class.
  - Its open revision, PR #9248 (draft, head 1cffb36), names `SAV.MX.Theory` and `ArenaTheory` in
    prose in the period-bound paragraph (b) of its Provenance section.
  - That section states that it "plans nothing". It is a consumer in prose.
- *SwitchActivationAndDetectionPartV* (#45543) names Part V §4(b) and §5(e)(iii) in prose. It is a
  consumer in prose.
- *EllipticJetMatrixKits I–II* (board designs) restate the elliptic files `ShaFiniteness/Jets/*`.
  Their change of poles and their overlap and overflow bounds (EllipticJetMatrixKits 1.1(d), (f)) are
  the elliptic twins of §2(c)–(d) and §1(e). That is another setting: theta functions on an elliptic
  curve, with no shift law and no packet shear. These are comparisons on Relation lines (C5), not
  merges.
- *PreparationAtComplexPlaces* (board design) owns abelian action data and matrix kits (its 1.1(c),
  (h)). *AbelianTorsorPointsPartVI* (board design) owns dynamical data, arenas, switches, offsets and
  "prepared" (its 1.1–1.3, 2.4–2.5). Both are suppliers.
- *FrobeniusShearsOnGrids*, *SimultaneousTranslatedFlags I–V* and *LiftedTorsionGridInterpolation I–II*
  (open targets) speak of shears, torsion grids and transfers of grid signals. Their objects differ:
  matrices of determinant ±1 on tiles, Fourier multipliers on registries, and crystal filtrations.
  Their files differ too (`RankCircuits/*`).
- *Libraries.*
  - Mathlib has rank–nullity, the rank of a product, substitution in power series and the
    compositional inverse (`PowerSeries.substInvOfIsUnit`).
  - Neither Mathlib nor Tau Ceti has block matrices of operators on truncated series, tracking
    operators, packet shears, spaces of simultaneous evaluations or the classes (report).

**What this roadmap owns.** The two filed layers, in the filed order, which the dependencies force:
§2 needs §1, §3 needs §§1–2, §4 needs nothing of §§1–3, and §5 needs §§1–4. Each layer is named by its
mathematics.
1. *Paths* (§§1–3):
   - axis chains: a path with base 0 is a sum of 2g reparametrized axis arcs (§1(a));
   - row labels beyond Part IV's probe rows (§1(b), C3);
   - block matrices of operator families on R⟦U, σ⟧ (§1(c));
   - sides, probe sides and packet shears with their matrices (§1(d)–(e), with G1);
   - forward matrices of a draw (§1(f));
   - spaces of simultaneous evaluations, the rank bound, translation under the shift law, the
     comparison of two centres and the overlap (§2);
   - the walk and the instance of WalkKit (§3).
2. *Matrix kits of arenas* (§§4–5):
   - "an arena has a kit", the matrix theory and the arena step (§4);
   - the assembly of Parts I–IV: basic facts, price inequalities, realization of draws, costs, the
     compositions and the headline (§5, with G2).

**Not in this roadmap.**
- The formal calculus of arcs, AdmKit, PathKit and changes of probe (ArcsAndDiscsOnAmbientAbelianVarietiesPartIV).
- Packs, the conditions on them, ℛ(𝒜) and the kit (Part I).
- Sizes, frames, evaluation matrices, EvalKit and costs (Part II).
- Right inverses and their classes (Part III).
- Draws, the kit classes, the kernel rank lemma, probe rows, localization and bridges (Part IV).
- Arenas, dynamical data and "prepared" (AbelianTorsorPointsPartVI). Action data and matrix kits
  (PreparationAtComplexPlaces).
- The term of the arena step, which TateShafarevichFinitenessPartII plans.
- The manuscript's statements on registers: Proposition 24.9, Definition 24.10, Lemmas 24.11, 24.13,
  24.14, Theorem 24.12 and Lemma 26.8. They are compared, not restated (C2).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does. Layer 1 = 1.1, 1.2, 1.3 (§§1–3); Layer 2 = 2.4,
    2.5 (§§4–5).
  - Clause letters and numbered items stay as filed: §1(a)–(f), §1(d)(i)–(vi), §1(e)(i)–(iii),
    §1(f)(i)–(iv), §2(a)(i)–(iii), §5(a)(i)–(vi), §5(b)(i)–(vi), §5(d)(i)–(iv), §5(e)(i)–(iii).
  - The Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n. They carry
    a table from every filed §k(x) to its place.
  - New clauses take the next free letter: 1.1(g) (G1), 2.5(f) (G2).
  - The filed "Taken" paragraphs (T-a)–(T-f) are Conventions paragraphs headed "Taken, not restated".
    They keep their labels and are never sections. The labels (P1)–(P4) (PathKit's fields) stay.
  - Consumers cite filed ids, so none may move:
    - TateShafarevichFinitenessPartII cites §4(b), §4(c), §5(e)(iii);
    - SwitchActivationAndDetectionPartV cites §4(b), §5(e)(iii);
    - Part IV's filing cites §3(c); Part I's brief cites §§3(c), 5(e)(iii);
    - TensorizationAndEdgeCollisions' brief names §4(c).
  - If a check refuses ids that are not contiguous, number 1.1–1.3, 2.1–2.2 and give the table.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by a line. Printed pages equal
    page positions; running heads were read on pp. 541–545 and 569–572. The pages:
    - Proposition 24.9 "The graph of the change of center" (p. 541);
    - Definition 24.10 "Transfer between torsion grids", with the rank identity after it, and
      Lemma 24.11 "An integral inverse on a common germ" (p. 542);
    - Theorem 24.12 "Simultaneous paths" (p. 543);
    - Lemma 24.13 "One polynomial for all parameter substitutions" (p. 544);
    - Lemma 24.14 "The loss of rows at an unramified place" (p. 545);
    - Lemma 26.8 "Varying the centers" (p. 569). Its proof contains "Changing the pole at level
      d = D" (p. 570), "Decomposing a path into coordinate arcs" (p. 571) and "Changing the center of
      the coarse jet" (pp. 571–572).
  - The filed "l.N" numbers are not locators. They match neither the printed pages nor the service's
    text (report).
  - The filed comparisons (§1(e), §2(b), §2(d), §3, §4 "Manuscript") were checked against the PDF and
    hold (report).
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name, with the names
    unbackticked. The filed `file:line` ranges are checked but are not README locators.
- **C3. Rows have one owner.**
  - Part V's Row(G, ω, N, k) = (G × Idx(ω, N)) × {0, …, k − 1}, with key(x) the exponent of
    U^(k−1−i)·T^α, is Part IV §2(f)'s probe rows with idx = key and X₀ = U.
    - `MX/Path/Key.lean` (Row, key) and `MX/Loc/Rows.lean` (probeRows) define the same type with the
      same formula, (single () i.rev).sumElim α.
  - The design cites TorsionGridTransferMatricesPartIV 2.2(f) for the rows, the keys, (down), the
    degree bound and the order of probe indices.
  - 1.1(b) states only what Part IV does not:
    - visibility;
    - keys determine rows at one site;
    - visible exponents are closed downwards;
    - every visible exponent is the key of a row at every site;
    - the degree bound with no finiteness of σ (Part IV's assumes σ finite).
  - If Part IV's design drops or renames its probe rows, 1.1(b) defines them as filed and says so in
    one line. If its brief renumbers, follow its table.
- **C4. Owners of filed citations, cited and not restated.** The family's rule is filed § = minor id.
  The suppliers' briefs fix these ids.

  | Filed | README citation |
  | --- | --- |
  | Part I §1(a)–(d), (f), (g); §5 | TorsionGridTransferMatrices 1.1(a)–(d), (f), (g); 3.5 |
  | Part II §1(a), (c), (e); §2(b); §3(a), (c), (g)–(k), (j)(1), (j)(4), (k)(2) | TorsionGridTransferMatricesPartII 1.1(a), (c), (e); 1.2(b); 2.3(a), (c), (g)–(k), (j)(1), (j)(4), (k)(2) |
  | Part III §9(b)–(e); §13(a)–(b); §14(a)–(b); (H1), (H3) | TorsionGridTransferMatricesPartIII 2.9(b)–(e), 3.13(a)–(b), 4.14(a)–(b); short entries and E_x at Part II 1.2(b), 2.3(c) (Part III's N2) |
  | Part IV §1(a)–(e); §2(d)(i); §2(f); §2(j); §3(g) | TorsionGridTransferMatricesPartIV 1.1(a)–(e), 2.2(d)(i), 2.2(f), 2.2(j), 3.3(g) (family rule; no brief yet) |
  | ADAAV IV §2(a), (b), (e), (f); §3(a)–(c), (g)(2), (4), (5); §4(a)–(d), (e)(1)–(6); §5(a)(1)–(4), (b)–(d) | ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 2.2(a), (b), (e), (f); 3.3(a)–(c), (g)(2), (4), (5); 3.4(a)–(d), (e)(1)–(6); 3.5(a)(1)–(4), (b)–(d) (its C1 lists these) |
  | ADAAV §4(c), §11; ADAAV II §6, §19; ADAAV III §1(b), §14 | ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c), 2.11; …PartII 1.6, 4.19; …PartIII 1.1(b), 2.14 |
  | AAV §1(b); AAV II §4(b) | AmbientAbelianVarieties 1.1(b); AmbientAbelianVarietiesPartII 5.4(b) |
  | AAV III §1, §3, §6(b), (c), (e), §10, §10(c), §11(c), (d) | AmbientAbelianVarietiesPartIII 1.1, 1.3, 2.6(b), (c), (e), 2.10, 2.10(c), 3.11(c), (d); 3.11a for ShiftLaw with no class |
  | AAV IV §1, §2(b)–(d), §3(a)–(e), §4(d), (f), §6(a), (c), §7(b), (c); "Owned elsewhere" | AmbientAbelianVarietiesPartIV 1.1, 1.2(b)–(d), 1.3(a)–(e), 1.4(d), (f), 2.6(a), (c), 2.7(b), (c); the owners its list names |
  | SSA §8(a), (d), (d)(3); SSA II §15(b) | SmallSectionsOnAmbientAbelianVarieties 3.8(a), (d), (d)(3); …PartII 4.15(b); 4.15(c) (its G1) for G2 |
  | LDE §§1–2; §3; §§10–12 | LocalDifferentsThroughEmbeddings 1.1–1.2; 2.3; 4.10–4.12 |
  | ATP V §1(a)–(b) | AbelianTorsorPointsPartV 1.1(a)–(b) |
  | ATP VI §1; §2; §3; §4, §4(a), (c); §5 | AbelianTorsorPointsPartVI 1.1, 1.2, 1.3, 2.4, 2.4(a), (c), 2.5 ("large A" is 2.4(d)) |
  | PAC §1(c), (h) | PreparationAtComplexPlaces 1.1(c), (h) |

  - The table assumes that Part IV's triage keeps the family rule. If its brief renumbers, follow its
    table.
  - "The roadmap of board systems" (the type of spectators, (T-e)) exists nowhere. It is named in
    words only, as Part I's C3 and PreparationAtComplexPlaces' C3 do. No field of a spectator is used.
- **C5. Board-only suppliers and twins.**
  - Every supplier is a board design or a target, not on main or in a content pull request. Follow the
    board's bare form on *Needs:* lines (`Name 1.2; Name 1.3`, the full name before each id), as Part
    II's C4 does. Prose keeps "§". Where the section check refuses an id of a board-only supplier,
    use a name-only *Needs* with the ids in *Dependencies*, as each "k.n uses …" clause.
  - The elliptic twins are named on Relation lines only, never on *Needs:* lines:
    - 1.2(c)–(d) against EllipticJetMatrixKits 1.1(d) (change of poles);
    - 1.1(e) against EllipticJetMatrixKits 1.1(f) (overlap and overflow).
    - EllipticJetMatrixKits treats the abelian family as "compared, not needed" (Part I's N1).
- **C6. Classes, instances and choice.**
  - §4(b) and §4(c) are classes of propositions.
    - The matrix theory is stated under ArchTorusKit only (the Lean's `SAV.MX.Theory`).
    - The arena step has no class argument (`ArenaTheory`).
    - §4(a), "B has a kit", is a definition (`ArenaV.HasKit`).
  - Each statement names exactly the classes the Lean names:
    - WalkKit's instance (§3(c)): NNData, NNTheory, ArchTorusKit, PathKit, ShiftLaw, SmoothKit;
    - §2(c): AdmKit, ShiftLaw;
    - §2(d), §3(a): NNData, NNTheory, ArchTorusKit, PathKit, ShiftLaw;
    - §2(e): NNData, NNTheory, PathKit, SmoothKit, ArchTorusKit;
    - §5(c): NNData, ArchTorusKit, RIKit;
    - §5(d): ArchTorusKit, NNData, NNTheory, PathKit, EvalKit, MetricKit, with (i) without MetricKit;
    - §5(e)(i): ArchTorusKit, NNData, NNTheory, PathKit, WalkKit, BridgeKit, LocalizationKit;
    - §5(e)(ii): ArchTorusKit, MetricKit;
    - the headline §5(e)(iii): SmoothKit, DiscKit, MetricKit, TorusKit, ArchTorusKit, ShiftLaw,
      NNData, NNTheory.
  - PathKit, EvalKit, RIKit, WordKit, WordLocalKit, GridRIKit, LocalizationKit, WalkKit and BridgeKit
    are installed in the proof of the headline, never assumed by it. The order is that of `theory`.
  - *evalSlack.* Follow Part II's C5 and N2.
    - State §5(d) for every slack s with GrowthProps(X, s), with evalConst(X, s) in (ii)–(iii).
    - (iv) uses only that every slack is 1 at the pads over all but finitely many primes.
    - The filed readings stand if the gate accepts Part II's ε-definition.
  - *Choice.* No definition of this part uses choice. §5(c) is an existence ("a draw exists"). The
    matrices R_j are chosen inside its proof, as in `realize`.
  - *The arena step is stated, not proved.* Its term is planned in TateShafarevichFinitenessPartII
    §§3–4. That pointer is Downstream-consumers prose (C7).
- **C7. Consumers only under Downstream consumers.** The supplier reader takes every roadmap named in a
  Scope sentence or a *Dependencies* remark of the README as a supplier.
  - So the README names TateShafarevichFinitenessPartII, TateShafarevichFiniteness and
    SwitchActivationAndDetectionPartV only under Downstream consumers.
  - That covers the filed "its term is TateShafarevichFinitenessPartII §4" (§4(c)) and the filed
    "Use." paragraph of §4. TateShafarevichFinitenessPartII is a filed target only: write "plans",
    never "is TateShafarevichFinitenessPartII's".
  - The filed "TateShafarevichFiniteness §4(b)" is a number of that roadmap's filing. The roadmap on
    main is numbered 1.1–3.5. Write "the period-bound paragraph (b) of the Provenance section of its
    open revision (PR #9248)", as TensorizationAndEdgeCollisions' C11 does.
- **C8. One name per object.** One Notation table fixes each of these.
  - *Theory*: the Lean has two. `Jets.Raw.Theory` is Part I's interface ℛ(𝒜), and `SAV.MX.Theory` is
    the matrix theory of §4(b). Always write "the interface ℛ(𝒜)" and "the matrix theory".
  - *Step / step*: Part I's Step of a pack; the shear's relation ⇝ (the Lean's `Shear.Step`);
    PreparationAtComplexPlaces' StepV; Part II's duplication step. Write ⇝ "the load order".
  - *block*: block(T) of §1(c) against Part I's tiles, Mathlib's `Matrix.blockDiagonal` and "the block
    length T_l − 1" of §2(d). Write "the block matrix of an operator family".
  - *shear*: §1(e)'s against FrobeniusShearsOnGrids' block shears and RecordingOnMatchedPairs' shear
    cost. Write "packet shear".
  - *side*: write "substitution side" and "probe side".
  - *chain*: §1(a)'s chains against Part I's legs and chain. Write "axis chain".
  - *key*: the key of a row against AbelianTorsorPointsPartVI 3.8(b)'s keys.
  - *price*: §5(b)'s inequalities against Part I's price clause of (static), ArithmeticTensorPrices
    and Part III's residue cost. Write "the price inequalities".
  - *walk, overlap, margin*: the conditions (walk), (overlap) and margins are Part I's. "The walk" of
    §3 is their instance. Keep the filed words.
  - *space*: write "evaluation space" for space_n(x).
  - *rows*: Part IV's slot rows and probe rows (C3).
  - Letters with several uses: A (the constant 2000, a dynamical datum, a common slack C of §1(d)),
    e (e(X), a pad, an axis in §2(d)), p (parameters, a prime, the step constant), P (the parameter
    size, packs P_j), D (D = P^B, the matrix of the kernel rank lemma), U (the probe variable, the
    matrices U_0, U_1 of §2(b)). The table renames the matrices U_d of §2(b)–(d), for example W_d, so
    that U names the probe variable only.
- **C9. Statements as the Lean has them.**
  - §1(a): the axis index runs over {1, …, g} (the Lean's `Fin X.g`); "j ≤ g" in the filing means
    1 ≤ j ≤ g.
  - §2(b) needs no V_0 invertibility beyond V_0 = 1. Name the manuscript's pivot elimination on a
    Relation line only.
  - §4(b): "for all large u of dimension g" is the filter of AbelianTorsorPointsPartV 1.1(b). The
    quantifier order is the Lean's: ∃ S, eventually in u, ∀ A with A.u = u, F ⊆ A.K and
    need(A) ∩ S = ∅.
  - §4(c): C is a real number and L = L(u). There is no variety in the statement.
- **C10. The acceptance test.**
  - The headline is not statable at the pins (R2). `Suggested.lean` states, over Mathlib only, with no
    `set_option` and no sorry'd data, importing only the Mathlib modules it uses (for example
    `Mathlib.RingTheory.MvPowerSeries.Substitution`, `Mathlib.RingTheory.PowerSeries.Substitution`,
    `Mathlib.Data.Finsupp.Weight`, `Mathlib.LinearAlgebra.Matrix.Defs`):
    - (1) 1.1(b): rows on (G × {α : σ →₀ ℕ // weight ω α ≤ N}) × Fin k, keys in Unit ⊕ σ →₀ ℕ, and
      visibility, with the five clauses. These are local definitions (C3).
    - (2) 1.1(c)(i)–(v) for a family of R-linear endomorphisms of MvPowerSeries (Unit ⊕ σ) R, R a
      commutative ring, with tracking defined locally as ArcsAndDiscsOnAmbientAbelianVarietiesPartIV
      2.2(f) has it.
    - (3) G1 (i)–(ii), with Mathlib's `MvPowerSeries.subst` and `PowerSeries.substInvOfIsUnit`.
    - (4) The load and the load order of 1.1(e), reflexive and additive.
  - It reuses no declaration name of the collection (`Row`, `key`, `Visible`, `block`, `Side`,
    `ProbeSide`, `Shear`, `Step`, `load`, `space`, `out`, `Comes`, `Theory`, `ArenaTheory`, …).
- **C11. Statuses as filed** (definitions have no status).
  - §1(a) T2; §1(b) T1; §1(c) T1; §1(d)(i), (iii)–(vi) T1, (ii) T2; §1(e) T1; §1(f)(i)–(ii) T1, (iii)–(iv)
    T2.
  - §2(a) T1; §2(b) T1 given Part IV 2.2(d)(i); §2(c)–(d) T2; §2(e) T1 given (T-a), (T-b), (T-d).
  - §3 T1.
  - §4: definitions.
  - §5(a)(i), (iii), (iv) T1, (ii), (v), (vi) T2; §5(b)(iv), (vi) T1, the others T2; §5(c)–(d) T2;
    §5(e) T1 as compositions, given the instances of Parts I–IV and of
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIV.
  - G1 T1; G2 T1 as a composition, given the instances it names (C4), with their statuses.
  - Triage recomputed the inequalities of §1(e), §1(f)(i), §2(d) steps 2–5 and §5(b)(iv), (vi)
    (report). It found no error.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C11). The exceptions are C3 (rows cited from Part IV) and C6 (the slack argument of §5(d)). The
general statements G1–G2 stand beside the filed ones. The filed text states the targets in full; they
are not repeated here. Library locators are files and declarations under
`lean/OAI/NumberTheory/ShaAV` at commit 25d68c0.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1(a)–(b) | axis chains of a path with base 0; visibility and keys at one site (C3) | (a) T2; (b) T1 | `MX/Path/Chain.lean` (round, rounds, exists_chain), `MX/Path/Key.lean` (Visible, key_ext, degree_key_le, Visible.mono, Visible.exists_key) |
| 1.1 | §1(c) | block(T) of an operator family; support, identity, error, exactness, products | T1 | `MX/Path/Block.lean` (block, block_support, block_id, block_error, block_exact, block_mul) |
| 1.1 | §1(d) | substitution sides, their matrices M_(N,k,t): K-based, bounded; probe sides: tracking, support, action, inverse | (ii) T2; others T1 | `MX/Path/Side.lean` (Side, mem, bound, ProbeSide, symm, tracks, support, action, mul_symm) |
| 1.1 | §1(e) | packet shears; load and the load order; tracking, support, overflow | T1 | `MX/Path/Shear.lean` (Shear, load, Step, tracks, support, overflow) |
| 1.1 | §1(f) | forward matrices of a draw: joint height, margins, spot, signal, entries, identity | (i)–(ii) T1; (iii)–(iv) T2 | `MX/Path/Forward.lean` (price, margin, spot, signal, forward, identity) |
| 1.1(g) | G1 | probe sides and packet shears over every commutative ring | T1 | routes of `Side.lean`, `Shear.lean` |
| 1.2 | §2(a)–(b) | evaluation spaces, products, extension, monotonicity; the rank bound | T1 | `MX/Path/Space.lean` (out, space, space_mul, extend_out, space_mono), `MX/Path/Rank.lean` (Comes, rank_bound) |
| 1.2 | §2(c)–(e) | translation under the shift law; comparison of two centres with rank loss P^(−20A); the overlap | (c)–(d) T2; (e) T1 | `MX/Path/Translate.lean` (moved, translate), `MX/Path/Compare.lean` (compare), `MX/Path/Overlap.lean` (overlap) |
| 1.3 | §3 | one step; the path conditions; the instance of WalkKit | T1 | `MX/Path/WalkProof.lean` (single_step, solution, walkKit) |
| 2.4 | §4 | "B has a kit"; the matrix theory; the arena step | definitions | `SF/ArenaImpossible.lean` (ArenaV.HasKit, ArenaTheory), `MX/Theory.lean` (Theory) |
| 2.5 | §5(a)–(b) | torsion heights, the idle switch, dyadic divisors, degrees, constant coefficients, (perm); price inequalities | as C11 | `MX/Assembly/Basic.lean` (height_tor, idle, level_dyadic, good_degree, cc_eval, eval_still, perm), `MX/Assembly/Price.lean` |
| 2.5 | §5(c)–(d) | realization of draws; local invertibility, centre cost, the cost conditions | T2 | `MX/Assembly/Realize.lean` (realize), `MX/Assembly/Costs.lean` (Draw.gl, Draw.center_cost, Draw.sol_cost, costs) |
| 2.5 | §5(e) | the compositions and the **headline** | T1 as compositions | `MX/Assembly/Combine.lean` (transfers, ofTransfers), `MX.lean` (theory) |
| 2.5(f) | G2 | the matrix theory with no class argument | T1 given the instances | composition, no Lean declaration |

**The headline, precisely** (2.5(e)(iii), filed §5(e)(iii)).
- *Classes.* SmoothKit, DiscKit, MetricKit, TorusKit, ArchTorusKit, ShiftLaw, NNData, NNTheory.
- *Conclusion.* The matrix theory (2.4(b)) holds. That is: let X be an ambient abelian variety that is
  algebraic and standard, of dimension g ≥ 1, and let F be a number field over which X is defined.
  Then there is a finite set S of primes with the following property. For all large parameters u of
  dimension g (AbelianTorsorPointsPartV 1.1(b)), every dynamical datum A of X with parameter u,
  F ⊆ A.K and need(A) ∩ S = ∅ has a kit for arena(A). That is, for every spectator sp, the abelian
  action datum over u formed of sp, A.K and arena(A) has a matrix kit (PreparationAtComplexPlaces
  1.1(h)). X is not asked to be simple.
- *Route* (as filed).
  - Install PathKit (ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 3.5(c)), EvalKit
    (TorsionGridTransferMatricesPartII 2.3(g)), GridRIKit (TorsionGridTransferMatricesPartIII
    3.13(b)), BridgeKit and LocalizationKit (TorsionGridTransferMatricesPartIV 3.3(g), 2.2(j)) and
    WalkKit (1.3(c)). RIKit, WordKit and WordLocalKit are then found (Part III 2.9(c), (e), 4.14(b)).
  - Apply (ii) with the kit (TorsionGridTransferMatrices 3.5) as its first hypothesis.
  - Its second hypothesis is (i), fed by (c) and (d)(iv), with the idle switch of (a)(ii).
- Lean: `SAV.MX.theory` (`ShaAV/MX.lean`). Status T1 given the instances.

### General statements beside the filed ones (principle 3)

- **G1. Probe sides and packet shears over every commutative ring** (new 1.1(g)). Let R be a commutative
  ring, σ a finite set, G a set, ω : σ → ℕ, N, k ∈ ℕ, and take the rows and keys of 1.1(b).
  - (i) A *change of variable over R* is a pair (c, c⁻) of series in R⟦U⟧ with zero constant
    coefficients and c(c⁻) = U = c⁻(c).
    - By Mathlib `PowerSeries.substInvOfIsUnit`, `PowerSeries.subst_substInvOfIsUnit_left`,
      `PowerSeries.subst_substInvOfIsUnit_right` and `PowerSeries.eq_substInvOfIsUnit_of_subst_eq_X`,
      every c with zero constant coefficient and unit coefficient of U is the first member of exactly
      one such pair.
    - Let fac_q (q ∈ G) be units of R⟦U, σ⟧ and op_t(q) : f ↦ fac_q^t·f(ext c). Then every op_t(q)
      tracks ≤.
    - The matrices M_(N,k,t) = block(op_t) satisfy the conclusions of 1.1(d)(iv)–(vi). The inverse
      side is (c⁻, c) with the factors (fac_q⁻¹)(ext c⁻).
  - (ii) Let e ≥ 1 with ω_i ≤ e for all i. Let dst_i ∈ R⟦U, σ⟧ (i ∈ σ) have zero constant coefficients
    and dst_i(U ↦ 0) = T_i. Then substitution by var (U ↦ U, T_i ↦ dst_i) tracks the load order. Its
    matrices M_(N,k,0) satisfy the conclusions of 1.1(e)(ii)–(iii).
  - *Route (T1).* The filed routes of 1.1(d)(iii)–(vi) and 1.1(e)(i)–(iii). They use only:
    - HasSubst for families with zero constant coefficients (Mathlib
      `MvPowerSeries.hasSubst_of_constantCoeff_zero`);
    - the composition of substitutions (`MvPowerSeries.subst_comp_subst_apply`);
    - the coefficient formula (`MvPowerSeries.coeff_subst`);
    - tracking of products and substitutions (ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 2.2(f),
      stated over any commutative ring: `MX/Path/Tracks.lean`, Tracks.mulLeft and Tracks.subst);
    - 1.1(c), which the filing already states over R.
  - In the Lean, `ProbeSide`, `Change` and `Shear` carry admissibility fields, and their lemmas sit
    under `[AdmKit] [NumberField K]`. The proofs of tracks, support, action, mul_symm and overflow use
    neither. Admissibility enters only 1.1(d)(i)–(ii) and 1.1(f).
  - The filed 1.1(d)(iii)–(vi) and 1.1(e)(i)–(iii) are the case R = ℂ with admissible data. They stay
    final targets as filed.
  - The search found neither statement in Mathlib or Tau Ceti (report).
- **G2. The matrix theory with no class argument** (new 2.5(f)). The matrix theory (2.4(b)) holds. It
  is a proposition under the instance of ArchTorusKit.
  - *Route (T1, a composition).* 2.5(e)(iii) with the instances:
    - SmoothKit, ArcsAndDiscsOnAmbientAbelianVarietiesPartII 4.19 (no class argument);
    - MetricKit, AmbientAbelianVarietiesPartIII 2.6(e);
    - DiscKit, ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 2.14 (no hypothesis, its C8);
    - TorusKit and ArchTorusKit, AmbientAbelianVarietiesPartIV 2.7(b)–(c), under DiscKit;
    - ShiftLaw, AmbientAbelianVarietiesPartIII 3.11a (no class argument);
    - NNData and NNTheory, SmallSectionsOnAmbientAbelianVarietiesPartII 4.15(c) (its G1: Hilbert data
      for which NNTheory holds, no class argument).
  - The class of 2.4(b) depends on ArchTorusKit alone, a proposition. It does not depend on the Hilbert
    data. So the conclusion does not depend on which data 4.15(c) provides.
  - Status: that of the weakest instance. AmbientAbelianVarietiesPartIII 2.6(e) is T2.
  - *Why here.* This part owns the class and its instance. The filing says that none of the eight
    classes is a deep term. AmbientAbelianVarietiesPartIII 3.11a and SmallSectionsOnAmbientAbelianVarietiesPartII
    4.15(c) close their classes the same way.
  - The filed 2.5(e)(iii) stays a final target as filed.

No other filed statement is a special case of a more general one that the sources support:
- §1(b)–(c) are stated for every set of sites, every weight and every commutative ring.
- §§2–3 and §5 are stated for every algebraic (standard) X, every dynamical datum and every draw,
  under the named classes. The constants (A = 2000, the exponents of P and L) are the route's
  parameters.
- The kernel rank lemma, which holds over every field, is Part IV's (N1).

## Suppliers

**On the board** (bare form on *Needs:* lines, C5; ids of C4):
- TorsionGridTransferMatrices (#46539): 1.1(a)–(d), (f), (g), 3.5.
- TorsionGridTransferMatricesPartII (#46751): 1.1(a), (c), (e), 1.2(b), 2.3(a), (c), (g)–(k).
- TorsionGridTransferMatricesPartIII (#46750): 2.9(b)–(e), 3.13(a)–(b), 4.14(a)–(b).
- TorsionGridTransferMatricesPartIV (#45537, claimed, no brief): 1.1(a)–(e), 2.2(d)(i), 2.2(f),
  2.2(j), 3.3(g).
- ArcsAndDiscsOnAmbientAbelianVarietiesPartIV (#46522): 2.2(a), (b), (e), (f), 3.3(a)–(c), (g),
  3.4(a)–(e), 3.5(a)–(d).
- ArcsAndDiscsOnAmbientAbelianVarieties (#43380) 1.4(c), 2.11; ArcsAndDiscsOnAmbientAbelianVarietiesPartII
  (#43381) 1.6, 4.19; ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (#43382) 1.1(b), 2.14.
- AmbientAbelianVarieties (#43359) 1.1(b); AmbientAbelianVarietiesPartII (#43358) 5.4(b);
  AmbientAbelianVarietiesPartIII (#43370) 1.1, 1.3, 2.6(b), (c), (e), 2.10(c), 3.11(c), (d), 3.11a;
  AmbientAbelianVarietiesPartIV (#43368) 1.1–1.3, 1.4(d), (f), 2.6(a), (c), 2.7(b), (c).
- SmallSectionsOnAmbientAbelianVarieties (#43379) 3.8(a), (d); SmallSectionsOnAmbientAbelianVarietiesPartII
  (#43398) 4.15(b), (c).
- LocalDifferentsThroughEmbeddings (#43302) 1.1–1.2, 2.3, 4.10–4.12.
- AbelianTorsorPointsPartV (#45465) 1.1(a)–(b); AbelianTorsorPointsPartVI (#45463) 1.1–1.3, 2.4(a)–(d),
  2.5.
- PreparationAtComplexPlaces (#45826) 1.1(c), (h).

None of these cites Part V as an input.
- I searched every board brief and the filings of the family (report).
- Part IV's filing names Part V §3(c) as a forward pointer (N1). Part I's brief names §§3(c),
  5(e)(iii) in its headline paragraph, in prose.
- ArcsAndDiscs IV, Parts II and III list Part V as a consumer.
- So there is no cycle. Merge order: after all of them, and after Parts I–IV. None of these is in
  `merge-order/ORDER.txt` yet (job branch and origin/main).

**Named input described in words** (C4): the roadmap of board systems, for the type of spectators. It
is not in the merge order; it exists nowhere.

**Libraries** (all present at the pins; report).
- Mathlib:
  - `LinearMap.finrank_range_add_finrank_ker` (`LinearAlgebra/FiniteDimensional/Lemmas.lean`:173),
    the known result behind the kernel rank lemma;
  - `Matrix.rank_mul_le_right` (`LinearAlgebra/Matrix/Rank.lean`:200), for §2(d) step 4;
  - `Nat.dvd_prime_pow` (`Data/Nat/Prime/Basic.lean`:233), for §5(a)(iii);
  - `MvPowerSeries.HasSubst`, `MvPowerSeries.hasSubst_of_constantCoeff_zero`,
    `MvPowerSeries.coeff_subst`, `MvPowerSeries.subst_comp_subst_apply`, `MvPowerSeries.subst_self`
    (`RingTheory/MvPowerSeries/Substitution.lean`:77, 182, 337, 504, 262);
  - `PowerSeries.substInvOfIsUnit` and its laws (`RingTheory/PowerSeries/Substitution.lean`:563–605),
    for G1(i);
  - `MvPowerSeries.coeff_mul`, `MvPowerSeries.coeff_monomial`, `MvPowerSeries.X_pow_dvd_iff`
    (`RingTheory/MvPowerSeries/Basic.lean`:218, 159, 603); `PowerSeries.coeff_mul_X_pow'`
    (`RingTheory/PowerSeries/Basic.lean`:419); `Finsupp.weight` (`Data/Finsupp/Weight.lean`:81).
- Tau Ceti: nothing is cited. `TauCeti.TangentIntegralSeries.substInvOfIsUnit` is
  ArcsAndDiscsOnAmbientAbelianVarietiesPartIV's citation for changes of probe, not this part's.
- Searched and absent: block matrices of operators on truncated series, tracking operators, the load
  order, packet shears, spaces of simultaneous evaluations, and G1 in any form.

**Additions.** None. The filing writes none, and none is needed: G1 and G2 are stated here.

## Consumers

Downstream consumers (C7):
- TateShafarevichFinitenessPartII (#45545, target). It cites §4(b) (the matrix theory, with the set
  S₁ of its junction), §4(c) (the arena step, whose term it plans in its §§3–4) and §5(e)(iii). Both
  classes are planned as arguments of its junction and period bound (its §§5–6). 2.5(f) (G2) lets it
  drop the matrix theory as a class argument (N2).
- SwitchActivationAndDetectionPartV (#45543, target). It names §4(b) and §5(e)(iii) in prose, as the way
  the abelian kit is met at large parameters.
- TensorizationAndEdgeCollisions (board design #45786). Its brief names §4(c) as the arena step that the
  term of TateShafarevichFinitenessPartII takes.
- The family's end goal, TateShafarevichFiniteness (main). Its open revision, PR #9248, names
  `SAV.MX.Theory` and `ArenaTheory` in prose in its Provenance paragraph (b) (C7).
- Library consumers of 1.1(b)–(c) and G1: matrix descriptions of triangular operators on truncated
  multivariate power series, for example changes of variable in jet spaces.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository
  openai/math at commit 25d68c0. Apache-2.0, recorded as `author-page`, certified.
  - Locators (C2): Proposition 24.9 (p. 541), Definition 24.10 and Lemma 24.11 (p. 542), Theorem 24.12
    (p. 543), Lemma 24.13 (p. 544), Lemma 24.14 (p. 545), Lemma 26.8 (p. 569) with its proof
    (pp. 570–572).
  - It is machine-written and not refereed. It is used for the filed comparisons only.
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit
  25d68c0. Apache-2.0, recorded as `author-page`, certified, keyed by `ShaAV/MX.lean`.
  - The other 19 restated files and the eight cited files of Scope were read at the same commit
    through the sources service.
  - It is machine-written and unrefereed. It is read as text and cited by file and declaration name.
    Nothing was built.
- Both are in `packages/TorsionGridTransferMatricesPartV/sources.toml`, with the keys of the family's
  manifests. `sources check` reports 0 problems.
- No book or paper is needed. The known results the routes apply are in Mathlib (rank–nullity, the
  rank of a product, substitution and the compositional inverse) or with the suppliers
  (ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c), ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 1.1(b)).
  Nothing is in `needs-references.toml`.

## Risks

- **R1. Unwritten suppliers.**
  - Every section rests on board designs not yet written: Parts I–III, ArcsAndDiscs I–IV, AAV I–IV,
    SSA I–II, LDTE, ATP V–VI, PAC.
  - Part IV is a claimed target with no brief. Its ids (C4) and its probe rows (C3) may move.
    1.1(b), 1.1(f), 1.2(b), (d), (e), 1.3 and 2.5(c)–(e) rest on it.
  - The section check will refuse signed citations of board-only suppliers. Use the bare form, or a
    name-only *Needs* with ids in *Dependencies* (C5).
- **R2. Thin acceptance test.** Ambient abelian varieties, frames, arcs, draws, arenas and the classes
  are in neither library. So §1(a), (d)(i)–(ii), (f), §§2–5 and G2 are not statable at the pins. Only
  C10's items are: 1.1(b)–(c), the load order and G1.
- **R3. Size.** Five T2 statements have long routes (§1(a), §2(c), §2(d), §5(c), §5(d)), and §5 uses the
  vocabulary of all four earlier parts.
  - C1 allows no split of a section across ids.
  - If a section must be split, split it by clause and keep the letters: 1.1 into (a)–(c) and (d)–(g);
    1.2 into (a)–(b) and (c)–(e); 2.5 into (a)–(b), (c)–(d) and (e)–(f).
- **R4. Chosen data.** evalSlack, evalConst (Part II's C5), slack_X and the data of NNData are choices
  or class data of the suppliers. C6 follows Part II's reading.
- **R5. Homonyms** (C8): Theory, Step, block, shear, side, chain, key, price, walk/overlap/margin,
  space, rows, and the letters A, e, p, P, D, U.
- **R6. Unrefereed sources.** M2 and the library are machine-written. Triage checked the restated
  statements against the Lean, not the Lean against the mathematics. The inequalities of the T1 routes
  and the arithmetic of §2(d) were recomputed (report).

### Notes for other designs

- **N1 (for TorsionGridTransferMatricesPartIV).**
  - Part V cites Part IV §1(a)–(e), §2(d)(i), §2(f), §2(j) and §3(g) by filed id (family rule 1.1, 2.2,
    3.3). Keep them.
  - Part IV's §1(e) sentence "the instance of WalkKit is Part V §3(c)" and its Known-sources mention of
    Part V are forward pointers. They belong under Downstream consumers, never on a *Needs:* line, or a
    cycle arises.
  - Keep 2.2(f) stating the probe rows with their site, idx = (k − 1 − i; α), (down), the degree bound
    and the order of probe indices. Part V cites them for its rows and keys (C3).
  - The kernel rank lemma (§2(d)(i)) holds over every field, with the same route
    (`LinearMap.finrank_range_add_finrank_ker` holds over division rings). It may be stated at that
    generality beside the complex form.
- **N2 (for TateShafarevichFinitenessPartII).** Cite this part at 2.4(b), 2.4(c) and 2.5(e)(iii).
  2.5(f) (G2) gives the matrix theory with no class argument. The term of the arena step consumes
  2.4(c). Never put Part V on the far side of a *Needs:* edge from a section of yours.
- **N3 (for TorsionGridTransferMatrices, Part I).** Its C1 records "Part V cites §1, §1(a)–(d), (f), (g)
  and §5". Part V cites 1.1(a)–(d), (f), (g) and 3.5 and nothing else of Part I.
- **N4 (for TorsionGridTransferMatricesPartII and PartIII).** Part V cites Part II 1.1(a), (c), (e),
  1.2(b), 2.3(a), (c), (g)–(k) and Part III 2.9(b)–(e), 3.13(a)–(b), 4.14(a)–(b), as both briefs record.
  Following Part III's N2, short entries and E_x are cited at Part II directly.
