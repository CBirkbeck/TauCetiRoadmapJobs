Verdict: design
Name: TorsionGridTransferMatrices
Base: none
Owner: none

# Transfer matrices on torsion grids, Part I: the finite interface, padding and tables, graded clearing and calibration, and the abelian workshop

Filed as board issue #45534, Part I of a five-part roadmap. Parts II–V are the open targets
TorsionGridTransferMatricesPartII–PartV (#45535–#45538), filed with it. The design reads the whole
filed text in `packages/TorsionGridTransferMatrices/filed.md`. This brief records the verdict and
binds the design to the conventions C1–C10, the general statements G1–G2 and the notes N1–N3 below.
The report (`reports/TARGET-TorsionGridTransferMatrices.md`) records the searches and the checks.

The most important items:
- **Verdict.** A new roadmap, Part I of five, as filed. It restates 30 files of the collection's
  Lean that no roadmap, open pull request or board package restates. It continues no roadmap in one
  direction, and no open target or design plans its objects. Parts II–V, SwitchActivationAndDetectionPartV and
  (through Part V) TateShafarevichFinitenessPartII consume it.
- **G1 (principle 3).** The unit lemma of §1(h)(ii) and the inverse lemma (v) hold for every subring
  of a finite product R^I that contains the constants of a subring R₀ ⊆ R. Stated beside the filed
  clauses as 1.1(i).
- **G2 (principle 3).** The filing's global convention "K is a number field Galois over ℚ" is
  narrower than the Lean. §1(h) holds for every subfield K of ℂ. §3(a), §3(b) except its
  localisation clause, §3(c)(i)–(ii) and the quoting and lateness facts of §3(d) hold for every
  number field K ⊂ ℂ. These are stated at that generality, with the filed forms as their cases.
- **C6 (choice).** The library defines the clearing scalars `pay` by `.choose` and the kit's chosen
  tests by `Classical.epsilon`. The design takes the payments as data and states the calibration as
  an existence.
- **C3.** "The roadmap of board systems" ((T-d): inflation along a port, division and rank facts,
  gauge rows) exists nowhere. It is a named input in words, as in PreparationAtComplexPlaces' C3.
- **R1.** Eleven suppliers are board designs not yet written, two of them claimed targets with no
  brief (EllipticJetMatrixKits I–II). The headline is not statable at the pins. Only the ordinary
  mathematics of C9 is.

## Scope

**Why `design`.**
- The target restates one block of the collection's Lean development, at commit 25d68c0. All 30
  files were read (report):
  - §1: `ShaAV/MX/Cut`, `ShaAV/SF/Jets/{Press, FiniteAPI}`, `ShaAV/MX/Bridge/Record`;
  - §2: `ShaAV/SF/Jets/{Tiling, Replicate, Table, Packing}`;
  - §3: `ShaAV/SF/Jets/{Schedule, Clear, Transmit, Calibrate}`;
  - §4: `ShaAV/SF/Jets/{Compare, LocalPaths, Wheel, Mount, Pricing, Drive, Turn, Extras, Legs, Walk,
    Drag, Protect, Finish, PShift, RamBridge, PairBridge}` and `ShaAV/SF/Activation/Filler`;
  - §5: `ShaAV/SF/Jets/Complete` (theorem `Raw.Theory.kit`).

  The five files cited and not restated were read too: `ShaAV/SF/Jets/{ArchKit, MatrixKit}`,
  `ShaFiniteness/Jets/{Copy, Stamp}` and `RankCircuits/Place/Complete` (instance `placeAPI`). No file
  contains `sorry` or an axiom. Every filed `file:line` range lies inside its file.
- No roadmap on main, no open roadmap pull request and no board package restates these files.
  Other filings only cite them or this part by filed number (Consumers).
- It is not a Part II. Its nearest relatives are the elliptic kit (EllipticJetMatrixKits I–II, claimed
  targets) and the records it fills (PreparationAtComplexPlaces I–II, board designs). Neither is a base
  it extends in one direction: the first is a parallel construction in another setting, the second a
  supplier. It is Part I of a new roadmap, as filed.
- The name is used nowhere: not on main, at no open head (`roadmaps overlaps` finds no such roadmap),
  not in `merge-order/ORDER.txt`. On the board only this package and the filings that cite it name it.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned libraries
(report, "Searches").
- *Parts II–V* (#45535–#45538) plan Taylor packets and their evaluation matrices, right inverses,
  draws with their localisation and bridges, and the change of centre with the instances. Each takes
  from this part by filed id (§1(a)–(h), §1(h)(ii)–(v), §3, §5). They are consumers.
- *EllipticJetMatrixKits I–II* (#45532–#45533, claimed) build the elliptic kit from the files
  `ShaFiniteness/Jets/*`. This part restates the abelian files `ShaAV/SF/Jets/*`.
  - The filing's §4(h) lists seven differences: tests, chain length, step, endpoint, heights,
    lengths, fields. The elliptic form is not the case g = 1.
  - §§1–3 have no elliptic counterpart. There is no interface, no padding, no table, and the elliptic
    side clears with one scalar (EJMK II §4(c)). This part clears with graded diagonal scalings.
  - EJMK II names this part as "compared, not needed". This part imports EJMK II §§1(b), 3(b)–(d),
    4(a), (c), (h), the pieces the two workshops share. That is a supply edge in one direction (N1).
- *PreparationAtComplexPlaces I–II* (board designs) define what this part fills: action data,
  workshops, layouts, the archimedean kit, the operator predicates, the records TriV … MatrixKitV and
  SpecsV (PAC 1.1), and the frames and tests (PAC II 1.1–1.2). PAC's brief puts "the construction of
  the kit matrices and the proof that a matrix kit exists" here. They are suppliers.
- *AbelianTorsorPointsPartV–VI* (board designs) supply the parameter, the index set, the grids, the arena,
  the gauge and switches. *EllipticCurveEnvironmentsPartIV* supplies the jets. Its brief lists this part as
  a consumer of 1.1(a)–(b).
- *SwitchActivationAndDetectionPartV* (#45543) cites §4(d) and §5 as inputs. *TateShafarevichFinitenessPartII*
  (#45545) cites Part V. They are consumers.
- *SimultaneousTranslatedFlags I–IV* (#46270, #46360, #46405, #46449) and *LiftedTorsionGridInterpolation
  I–II* (#46056–#46057) speak of torsion grids, tiles and clearing. They restate other files
  (`RankCircuits/*`, `RankCircuits/Crystal/*`) and other objects: internal arrays, frames, stamps of a
  spectrum, crystal filtrations, tiles of a degree. No overlap.
- *On main*:
  - ArithmeticInterpolationDeterminants and GenericDoublePointInterpolation use "jet matrix" for Hermite
    interpolation matrices, other objects.
  - TateShafarevichFiniteness (main, revised by PR #9248) names, in prose only in its 2.5(b), the matrix
    theory and the arena step among the class arguments of its (J). It plans none of them.
- *Libraries.* Neither Mathlib nor Tau Ceti has packs, tables, schedules of divisors, record rings
  or operators over K[Gate]. They have what the routes apply (Suppliers).

**What this roadmap owns.** The three filed layers, in the filed order, which the dependencies force:
§2 needs §1, §3 needs §§1–2, §4 needs §§1–3, §5 needs all. Each layer is named by its mathematics.
1. *The finite interface* (§1):
   - truncation of power series and probe matrices;
   - joint heights, series and sloped growth, records of matrix families and local invertibility,
     with the comparisons of §1(b);
   - shapes, fits into the pad, domains, slots, spurs, packs and the charge;
   - static conditions; localisation of a matrix and of the tests;
   - margins, steps and overlaps;
   - solid and correct families and the interface ℛ(𝒜);
   - record rings and the inverse lemma; G1.
2. *Tables and calibration* (§§2–3):
   - tiles and padding with exact rank counts; replication of packs under resizes;
   - tables, scalings, calibration, directories and factories; from the interface to a directory;
   - schedules of divisors; clearing by graded diagonal scalings; transmission to tables;
   - calibration of every directory to an archimedean kit.
3. *The workshop and the kit* (§§4–5):
   - comparisons in a table; local paths and tracks;
   - the wheel, rides and hubs; turns and lifts; legs and the chain;
   - endpoints; bridges; the comparison with the elliptic form;
   - the kit.

**Headline.** §5: let 𝔇 be an abelian action datum over a parameter u with arena 𝒜. Suppose (i) the
finite interface ℛ(𝒜) holds and (ii) for every marker type M some switch with marker type M has all
zones 0. Then 𝔇 has a matrix kit in the sense of PreparationAtComplexPlaces 1.1(h): an
archimedean kit of 𝒜, the field (ii), and for every workshop at every scale s > 0, layout and switch,
branch operators satisfying SpecsV. Lean: `Raw.Theory.kit` (`ShaAV/SF/Jets/Complete.lean`). Status
T2. Neither hypothesis is proved in this part. The instances that give ℛ(𝒜) at large parameters are
Part IV §§2(j), 3(g) and Part V §§3(c), 5(e)(iii).

**Imported by name and section, never restated** (ids of C4):
- LocalDifferentsThroughEmbeddings 1.1(b), 1.2(a), 2.3, 3.6(c), 3.7, 3.8(a), (b), (d′), 4.10–4.12;
- EllipticCurveEnvironmentsPartIV 1.1(a)–(b);
- EllipticJetMatrixKits §4(a), (e)–(g) and EllipticJetMatrixKitsPartII §§1(b), 3(b)–(d), 4(a), (c), (h);
- AbelianTorsorPointsPartV 1.1, 1.1(b); AbelianTorsorPointsPartVI 1.1, 1.2(a)–(c), 1.3(a);
- EllipticCurveTorsorPoints 1.1(a);
- PreparationAtComplexPlaces 1.1(a)–(h), 4.4(a); PreparationAtComplexPlacesPartII 1.1(b)–(c), 1.2(b)–(c);
- ExistenceOfInitialSquares 1.1–1.3; IndexBoundsOnSubquotients 3.14(a);
- JetSchemesAndArcSpaces 0.1 and ArithmeticTensorPrices 2.3 (main);
- in words (C3): the roadmap of board systems.

**Not in this roadmap.**
- Taylor packets and their evaluation matrices (Part II). Right inverses (Part III). Draws,
  localisation and bridges (Part IV). Change of centre, the class statements and the instances
  (Part V).
- The records it fills (PAC 1.1), the frames and tests (PAC II), the elliptic kit (EJMK II), the jets
  (ECE IV 1.1) and the operator vocabulary (EIS 1.1–1.3, IBS 3.14(a)).
- The manuscript's one-scalar clearing (M2 Lemma 24.5) and the displacement bounds of the proof of
  M2 Lemma 26.8. They are compared, not restated (C2).

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id: Layer 1 = 1.1
    (§1); Layer 2 = 2.2 (§2), 2.3 (§3); Layer 3 = 3.4 (§4), 3.5 (§5).
  - The Conventions say once that "§k(x)(y)" is clause (x), item (y) of the section whose minor id
    is k. A table maps every filed §k(x) to its place.
  - The filed "Taken" paragraphs (T-a)–(T-d) are Conventions paragraphs, not sections. They keep
    their labels, which SAD V cites.
  - G1 is the new clause 1.1(i). G2 changes hypotheses in place and adds no id.
  - If a check refuses ids that are not contiguous, number 1.1, 2.1, 2.2, 3.1, 3.2 and give the
    table. If a section must be split, split it by clause and keep the letters: 1.1 into (a)–(c),
    (d)–(g) and (h)–(i); 3.4 into (a)–(d) and (e)–(h).
  - Consumers cite filed ids, so no filed id or clause letter may move:
    - Part II cites §1(b), (c), (g), §3 and §5;
    - Part III cites §1(g) and §5;
    - Part IV cites §1(a), (b), (c), (e), (g), (h), (h)(ii)–(v) and §5;
    - Part V cites §1, §1(a)–(d), (f), (g) and §5;
    - SAD V cites (T-b), §4(c), (d), (e), (h) and §5;
    - EJMK II compares §4, §4(c)–(h) and §5.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by a line. Printed pages equal
    page positions; running heads were read on pp. 536, 539, 569 and 572. The pages:
    - §24 "Taylor expansions at torsion points and their translates" (pp. 536–544);
    - Lemma 24.5 "Clearing denominators in the evaluation matrices" (p. 539);
    - §26.4 "Changing the centers of ordinary and coarse jets", Definition 26.7 "Floor on the coarse
      packet" and Lemma 26.8 "Varying the centers" (p. 569).
  - The proof of Lemma 26.8 runs to p. 572. It has: the transfer of a branch as a product of
    gate-conjugated transfers (p. 569); the change of pole at level D (p. 570); the decomposition of
    the path into 2g axis arcs with a telescoping product (p. 571); the change of centre of the
    coarse jet (pp. 571–572); the count of at most 2g·P^(A∗) ordinary ratios and the translation by
    the torsion endpoints (p. 572).
  - The filed comparisons (§3, §4 "M2") were checked against the PDF (report) and hold. Lemma 24.5
    clears with one nonzero algebraic integer.
  - The filed "l.N" numbers are not locators: they match neither the printed pages nor the service's
    text of the PDF (report).
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The filed
    `file:line` ranges are checked (report) but are not README locators.
- **C3. Named input in words.** The filed (T-d) takes from "the roadmap of board systems" the inflation
  of an operator along a port, the facts on division and on rank beyond EIS's definitions, the gauge
  rows and the gauge proof.
  - That roadmap is not on main, in an open pull request, in a board package or in a board issue
    (PreparationAtComplexPlaces' C3 reached the same conclusion, as its "T-b").
  - It is a contract paragraph headed "Taken, not restated", with the library files as locators. It
    is never on a *Needs:* line.
  - When it is filed, a revision moves the citations to *Needs:* lines.
- **C4. Owners of filed citations, cited and not restated.**

  | Filed | README citation |
  | --- | --- |
  | LDE §§1(b), 2(a), 3 | LocalDifferentsThroughEmbeddings 1.1(b), 1.2(a), 2.3 |
  | LDE §7 (divisors, deg, prin, arch, covers), §8(a) adelicCost | LocalDifferentsThroughEmbeddings 3.7, 3.8(a) |
  | LDE §8(b) with §8(d) and the term `RankCircuits/Place/Complete.lean:84` | LocalDifferentsThroughEmbeddings 3.8(d′), the small element without the class (its G1); 3.8(b), the class, in a Relation line |
  | LDE §§10, 11(a)–(b), 12 (worlds, field-finite functions, asum) | LocalDifferentsThroughEmbeddings 4.10, 4.11(a)–(b), 4.12 |
  | §1(b)'s comparison with Tau Ceti's height | EllipticJetMatrixKitsPartII §1(b) over a number field; LocalDifferentsThroughEmbeddings 3.6(c) for the normalisation (its G3) |
  | ECE IV §1(a)–(b) (Jet_k, cf_i, con, trunc, augmentation; flat) | EllipticCurveEnvironmentsPartIV 1.1(a)–(b) |
  | EJMK §4(a), (e)–(g); EJMK II §§1(b), 3(b)–(d), 4(a), (c), (h) | filed ids (no brief yet; if their briefs renumber, follow their tables) |
  | ATP V §1, §1(b) | AbelianTorsorPointsPartV 1.1, 1.1(b) |
  | ATP VI §1, §2(a)–(c), §3(a) | AbelianTorsorPointsPartVI 1.1, 1.2(a)–(c), 1.3(a) |
  | ECTP §1(a) (A, B, C and the base parameter) | EllipticCurveTorsorPoints 1.1(a) |
  | PAC §1(a)–(h), §4(a) | PreparationAtComplexPlaces 1.1(a)–(h), 4.4(a) |
  | PAC II §1(b)–(c), §2(b)–(c) | PreparationAtComplexPlacesPartII 1.1(b)–(c), 1.2(b)–(c) |
  | EIS §§1–3; IBS §14(a) | ExistenceOfInitialSquares 1.1–1.3; IndexBoundsOnSubquotients 3.14(a) |
  | JSAS §0.1; ATP §2.3 | JetSchemesAndArcSpaces 0.1; ArithmeticTensorPrices 2.3 (main) |

  - Suppliers that are only board designs follow the board's bare form on *Needs:* lines while their
    designs are not on main or in a content pull request: `Name 1.2; Name 1.3`, with the full name
    before each id. Prose keeps "§".
  - The design states the class-free small element (LDE 3.8(d′)) where the filing says "via §8(d) under
    the term of the class". So no statement of this part takes a class or a deep term.
- **C5. Abelian twins.** §4 states only the abelian forms.
  - Each statement of 3.4(a)–(g) carries a Relation line naming its elliptic twin in EJMK II §§2–4 by
    filed id. 3.4(h) stays the comparison of the seven differences, with no `Needs` edge to EJMK II.
  - No statement merges the two forms with a parameter the library does not have.
  - The pieces both workshops use (mounting, one-scalar clearing and Clears, row certificates;
    EJMK II §4(a), (c), (h)) are imported, never restated.
- **C6. Choice.** The gate refuses definitions by choice.
  - *Payments.* The library's `Schedule.pay` is `(can_pay D).choose` (`Clear.lean`). The design states
    §3(b)(i) as the existence of x ≠ 0 covered by twist(D). §3(b)(ii) takes a payment family as data:
    any map D ↦ pay(D) ∈ K with pay(D) ≠ 0 covered by twist(D). clear(S) and every clause of (ii)
    hold for every such family.
  - *Chosen tests.* `Directory.tor`, `Directory.formal` (`Calibrate.lean`) are `Classical.epsilon`.
    The design states §3(d)'s last theorem as the Lean's `calibration` does: every directory matches
    some archimedean kit whose tests satisfy the test conditions. It never defines the kit by choice.
  - *Tables and directories.* §2(d)(iii)–(iv) are existence statements ("a correct family gives a
    table", "ℛ(𝒜) gives a directory"), as `Correct.table` and `Theory.directory` are. A factory from a
    directory (§2(c)) is a construction from data and stays one.
- **C7. Consumers only under Downstream consumers.** The supplier reader takes a roadmap named in a
  Scope sentence of the README as a supplier. So the README names Parts II–V, SAD V, TSF II and
  TateShafarevichFiniteness only under Downstream consumers. Comparisons (EJMK II's elliptic twins) go on
  Relation lines.
- **C8. One name per object.** One Notation table fixes each of the following.
  - *pad*: three objects. A pad at q is a field isomorphism ℂ → ℂ_q (LDE). Pad(g, j) is an index set
    (PAC 1.1(a)). pad(M, d) is the padded matrix of §2(a). Keep the first two and rename the third,
    for example "the tiled matrix tile_t(M, d)".
  - *tile*: §2(a)'s tile of a finite set, against PAC 3.3(f)'s tiles (cells of a stage) and
    LiftedTorsionGridInterpolation's tiles of a degree.
  - *shift*: the layout gate shift(f) (PAC 1.1(d)) against §4(g)'s probe translation by p. Name the
    second "the p-shift".
  - *cost*: hₐ(M) ≤ c ("joint height at most c", the Lean's `Cost`) against LDE's "a covers x" (the
    Lean's `Divisor.Cost`), against the costs of margins, scalings and trims. Keep the words of the
    filing: hₐ, "covers", "of cost b".
  - *Step*: §1(f)'s step of a pack against PAC 1.1(g)'s operator predicate StepV.
  - *track*: §4(b)'s track (Y_i, z_i, a_i) at sites against EJMK §4(e)'s track of a dial.
  - *margin*: §1(f) against EJMK II §1(f)'s labels and margins.
  - *term*: term_i of the wheel against "closed term" (a proof term) and "the kit and its term" of Parts
    II–III. Name the first "the wheel factor".
  - *quote, schedule, token*: §3(a) against VerticalFluxReductionPartII's quotes and SAD VI's schedules.
  - *charge*: §1(c)'s charge(i) against SAD IV's charge of the markers.
  - *Records/record*: §1(b)'s Records of a family of matrices against EJMK §4(e)'s record of a family of
    jets, which it applies entrywise.
- **C9. The acceptance test.**
  - The headline is not statable at the pins (R2). `Suggested.lean` states, over Mathlib and Tau
    Ceti only, with no `set_option` and no sorry'd data, importing only the Mathlib modules it uses:
    - (1) §1(a): for a commutative ring R and k ∈ ℕ, the R-algebra map R⟦X⟧ → R[X]/(X^k), in the
      `AdjoinRoot` form of JetSchemesAndArcSpaces 0.1. Its clauses: coefficients, constants, the image
      of X, agreement with `PowerSeries.trunc` on polynomials, and the kernel (X^k divides f, Mathlib
      `PowerSeries.X_pow_dvd_iff`). Also the probe matrix of a matrix over R⟦X⟧, on ι × Fin k with
      the reverse-order entry formula, as a ring map.
    - (2) G1 (a) and (b).
    - (3) §2(a): tiles, the tiled matrix as `Matrix.reindex` of `fromBlocks (blockDiagonal (fun _ ↦ M))
      0 0 (diagonal d)`, its laws (difference, identity, product, determinant det(M)^n, units), the
      rank over a field n·rank M + #{r : d(r) ≠ 0}, and the density bounds.
    - (4) §1(h)(i)–(ii) for a subfield K of ℂ and a field isomorphism e : ℂ ≃+* ℂ_[q] (Mathlib
      `PadicComplex`), as the case of G1.
  - It reuses no declaration name of the collection (`psCut`, `press`, `Tile`, `pad`, `terms`, `cuts`,
    `Shape`, `Pack`, `Schedule`, `Theory`, …).
- **C10. Statuses as filed.**
  - Definitions have no status.
  - §1(a) T1; §1(b) definitions, its comparisons T1; §1(c)–(g) definitions; §1(h) T1.
  - §2(a) T1; (b) T1 given (a); (c) definitions; (d) T1 given (a)–(c).
  - §3(a) T1; (b) T1 given LDE 3.8(d′) (C4); (c) T1 given §§1–2; (d) T1 given §§1–3, ATP V 1.1 and
    the test conditions of PAC 1.1(b).
  - §4(a) T1 given §§1–3; §4(b)–(g) T2; §4(h) a comparison with no status.
  - §5 T2 (the composition is written; the fields are §4's).
  - G1, G2 T1.
  - Triage re-derived the inequalities of (T-a), §3(b), §3(d) and §4(c) (report). It found no error.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C10). The exceptions are G2's weaker hypotheses and the payments of C6. The filed text states the
targets in full; they are not repeated here. Library locators are files and declarations under
`lean/OAI/NumberTheory` at commit 25d68c0.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a) | cut_k : R⟦X⟧ → Jet_k(R) and its laws; press_k = flat ∘ cut_k, a ring map | T1 | `ShaAV/MX/Cut.lean` (`psCut`, `psCut_eq_zero`), `ShaAV/SF/Jets/Press.lean` (`press`, `press_coeff`) |
| T2 | §1(b) | K-based, hₐ ≤ c, series and sloped growth, Records, GL(O_e); the comparisons | definitions; comparisons T1 | `ShaAV/SF/Jets/FiniteAPI.lean` (`Based`, `Cost`, `SeriesCost`, `SlopedCost`, `Records`, `LocalGL`) |
| T3 | §1(c)–(f) | FitsPad, shapes, domains, slots, spurs, packs, forward, charge; Static; Localized, TestLoc; Margin, Step, Overlap | definitions | `FiniteAPI.lean` (`FitsPad`, `Shape`, `Domain`, `Pack`, `charge`, `Static`, `Localized`, `TestLoc`, `Margin`, `Step`, `Overlap`) |
| T4 | §1(g) | solid and correct families; the interface ℛ(𝒜) | definitions | `FiniteAPI.lean` (`SolCost`, `SolPath`, `SolBridge`, `Solid`, `Correct`, `Theory`) |
| T5 | §1(h), G1 | record rings terms and cuts; units; the inverse lemma; 1.1(i) | T1 | `ShaAV/MX/Bridge/Record.lean` (`terms`, `terms_unit`, `cuts`, `cuts_unit`, `inverse`) |
| T6 | §2(a)–(b) | tiles, padding, exact rank, density; resizes and replication of packs | T1 | `ShaAV/SF/Jets/Tiling.lean`, `Replicate.lean` (`Solid.resize`, `TestLoc.resize`) |
| T7 | §2(c)–(d) | boards, tables, scalings, calibration, directories, factories; ℛ(𝒜) gives a directory | definitions; (d) T1 | `Table.lean`, `Packing.lean` (`resize_best`, `Correct.table`, `Theory.directory`) |
| T8 | §3(a)–(b) | schedules, tokens, quotes; the schedule theorem; twist, payments (C6), clear(S) and its properties | T1 | `Schedule.lean` (`Quote.schedule`, `for_slope`), `Clear.lean` (`can_pay`, `scaling`, `integral`, `bound`, `localizes`) |
| T9 | §3(c)–(d) | transmission to tables; lateness; torsion and formal tests; calibration | T1 | `Transmit.lean`, `Calibrate.lean` (`tor_test`, `formal_test`, `calibration`) |
| T10 | §4(a)–(b) | trims, overlap, endpoint and walk in a table; local paths, tracks, ram and pair paths | (a) T1, (b) T2 | `Compare.lean` (`overlap`, `endpoint`, `walk`), `LocalPaths.lean` (`Track.local_path`, `ram_path`, `pair_path`) |
| T11 | §4(c)–(e) | wheel, bend, raw, term, ride, hub and their facts; turns, mounted matrices, fillers; Fekete and ordinary steps, legs, close | T2 | `Wheel.lean`, `Mount.lean`, `Pricing.lean`, `Drive.lean`, `Turn.lean`, `Extras.lean`, `ShaAV/SF/Activation/Filler.lean`, `Legs.lean`, `Walk.lean` |
| T12 | §4(f)–(g) | drags, coarse and protected endpoints, EndpointV; the p-shift, GaugeBridgeV, PBridgeV | T2 | `Drag.lean`, `Protect.lean`, `Finish.lean`, `PShift.lean`, `RamBridge.lean`, `PairBridge.lean` |
| T13 | §5 | **headline**: ℛ(𝒜) and zero switches give a matrix kit | T2 | `ShaAV/SF/Jets/Complete.lean` (`Raw.Theory.kit`) |

§4(h) is the comparison with the elliptic form (C5), with no status.

**The headline, precisely** (T13, filed §5).
- *Data.* Let u be an abelian parameter of dimension g ≥ 1 (AbelianTorsorPointsPartV 1.1). Let 𝔇 be an
  abelian action datum over u (PreparationAtComplexPlaces 1.1(c)), with arena 𝒜 over its field K, a
  number field Galois over ℚ (AbelianTorsorPointsPartVI 1.2(b)).
- *Hypotheses.*
  - (i) ℛ(𝒜): for every d ≥ 1 dividing D there are a domain of level d, shapes t_j and packs P_j
    forming a correct family (§1(g)).
  - (ii) For every marker type M there is a switch of 𝒜 with marker type M all of whose zones
    z_i(σ) are 0.
- *Conclusion.* 𝔇 has a matrix kit (PAC 1.1(h)): an archimedean kit 𝒥 of 𝒜, the field (ii), and, for
  every scale s > 0, every workshop W at s, every layout l and every switch S with marker type M,
  branch operators B(σ), σ ∈ Gal(K/ℚ), with SpecsV(W, 𝒥, l, S, B). That is:
  - each B(σ) is Eligible for the safe gates and lies on the pool;
  - B clears with cost s·X^39;
  - B(σ) = gate(permV(σ)⁻¹) for every σ when all zones of S vanish, and for every inactive σ;
  - GaugeBridgeV holds at every w : K → ℂ_q over a hot prime q;
  - At v holds for every v : K → ℂ_p;
  - PBridgeV holds at v∘σ whenever Hit(v, σ, t).
- *Route.* As filed: a directory from §2(d)(iv), a kit 𝒥 it matches from §3(d), the factory of §2(c),
  B = the hub of §4(c), and the fields from §4(c) and (g).
- Lean `Raw.Theory.kit`. Status T2.

### General statements beside the filed ones (principle 3)

- **G1. Inverse-closed subrings of a finite product** (new 1.1(i)). Let R be a commutative ring, R₀ ⊆ R a
  subring, I a finite set and S ⊆ R^I a subring that contains the constant tuples with values in R₀.
  - (a) If x ∈ S and every x_i is a unit of R₀, then x is a unit of S.
  - (b) Let m be a square matrix over S on a finite set ι, and suppose every component of det m is a
    unit of R₀. Then m is invertible over S. For every i, the i-th component of its inverse is the
    inverse of the i-th component matrix.
  - Route of (a): the filed route of §1(h)(ii). By induction on a finite s ⊆ I find y ∈ S with
    x_i·y_i = 1 for i ∈ s. To add j, let c be the constant tuple x_j⁻¹, which lies in S. Then
    y + (1 − x·y)·c works.
  - Route of (b): (a) applied to det m (Mathlib `Matrix.isUnit_iff_isUnit_det`). The i-th evaluation is
    a ring map, which preserves the inverse of a unit (Mathlib `IsUnit.map_ringInverse`).
  - The filed (ii) is R = ℂ, R₀ = slice(K, e), S = terms(K, e, z). Every x_i lies in slice(K, e) by
    (i), and the units of the valuation ring slice(K, e) are its elements of absolute value 1 (Mathlib
    `Valuation.mem_unitGroup_iff`). (iv) and (v) follow from (a) and (b) through the augmentation and
    nilpotence, as filed.
  - Mathlib has the componentwise criterion in the whole product (`Pi.isUnit_iff`), not this one.
    The filed (ii), (iv), (v) stay final targets as filed.
- **G2. Hypotheses at the generality of the Lean.** The filed Conventions fix "K ∈ Amb is a number
  field Galois over ℚ" for the whole part. The Lean asks less, and the design states:
  - §1(h) for every K ∈ Amb, that is every subfield of ℂ. `Record.lean` asks neither finiteness nor
    Galois; slice(K, e) = K ∩ O_e is a valuation ring of K for every subfield.
  - §3(a), §3(b)(i), §3(b)(ii) except its last clause (localisation), §3(c)(i)–(ii), and the quoting
    lemmas and lateness of §3(d) for every number field K ⊂ ℂ.
    - `Schedule.lean`, `Clear.lean` up to `localizes`, `Transmit.lean` up to the tables, and
      `Calibrate.lean` up to the tables assume `[NumberField K]` only. `IsGalois ℚ K` enters with the
      arena.
  - The routes are the filed ones. The filed statements are the case K Galois over ℚ, and each
    clause says so in one line.
  - Everything that names an arena, a table, a switch or a workshop keeps the Galois hypothesis, as
    the arenas of AbelianTorsorPointsPartVI 1.2(b) require.

No other filed statement is a special case of a more general one that the sources support:
- §1(a) and §2(a) are already stated over every commutative ring, the rank over every field.
- §1(b)'s comparison is stated for every finite complex matrix.
- The constants (A, B, C, the exponents of L, P, X in the charges, tests and shares) are the route's
  parameters, not restrictions of a theorem.
- The headline's hypothesis (ii) is a field of the record MatrixKitV (PAC 1.1(h)), not a restriction.

## Suppliers

**On main.**
- JetSchemesAndArcSpaces 0.1 (truncated polynomial rings; a power series is determined by its
  truncations), for §1(a).
- ArithmeticTensorPrices 2.3 (small scalars, the adelic Minkowski lemma), the known result behind
  LDE 3.8(d′), for §3(b). The filing cites it as background; the route uses LDE 3.8(d′).

**On the board, designs not yet written** (bare form on *Needs:* lines, C4).
- LocalDifferentsThroughEmbeddings (#43302): 1.1(b), 1.2(a), 2.3, 3.6(c), 3.7, 3.8(a), (b), (d′), 4.10–4.12.
- EllipticCurveEnvironmentsPartIV (#46453): 1.1(a)–(b).
- EllipticJetMatrixKits (#45532, claimed) and EllipticJetMatrixKitsPartII (#45533, claimed): filed ids
  as in C4.
- AbelianTorsorPointsPartV (#45465): 1.1, 1.1(b). AbelianTorsorPointsPartVI (#45463): 1.1, 1.2(a)–(c), 1.3(a).
- EllipticCurveTorsorPoints (#43338): 1.1(a).
- PreparationAtComplexPlaces (#45826): 1.1(a)–(h), 4.4(a). PreparationAtComplexPlacesPartII (#45823):
  1.1(b)–(c), 1.2(b)–(c).
- ExistenceOfInitialSquares (#45324): 1.1–1.3. IndexBoundsOnSubquotients (#45379): 3.14(a).

None of these cites this roadmap as an input. I searched every board filing and brief.
EllipticCurveEnvironmentsPartIV, PAC and PAC II list it as a consumer. EJMK II names it "compared, not
needed". So there is no cycle. Merge order: after all of them.

**Named input described in words** (C3; not in the merge order; it exists nowhere): the roadmap of
board systems.

**Libraries** (all present at the pins, report).
- Mathlib:
  - `PowerSeries.trunc` (`RingTheory/PowerSeries/Trunc.lean`:52), `PowerSeries.X_pow_dvd_iff`
    (`RingTheory/PowerSeries/Basic.lean`:512), `PowerSeries.isUnit_iff_constantCoeff`
    (`RingTheory/PowerSeries/Inverse.lean`:91);
  - `IsNilpotent.isUnit_add_left_of_commute` (`RingTheory/Nilpotent/Basic.lean`:80);
  - `Valuation.valuationSubring` (`RingTheory/Valuation/ValuationSubring.lean`:434),
    `Valuation.mem_unitGroup_iff` (:907);
  - `Matrix.GeneralLinearGroup` (`LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean`:43),
    `Matrix.isUnit_iff_isUnit_det` (`LinearAlgebra/Matrix/NonsingularInverse.lean`:125);
  - `Matrix.rank_diagonal` (`LinearAlgebra/Matrix/Rank.lean`:435),
    `Matrix.rank_mul_eq_left_of_isUnit_det` (:282) and its right form (:301), `Matrix.rank_mul_le_left`
    (:194), `Matrix.rank_reindex` (:375);
  - `Matrix.Pivot.exists_list_transvec_mul_diagonal_mul_list_transvec`
    (`LinearAlgebra/Matrix/Transvection.lean`:677), `Matrix.det_blockDiagonal`
    (`LinearAlgebra/Matrix/Determinant/Basic.lean`:639);
  - `Ring.inverse` (`Algebra/GroupWithZero/Units/Basic.lean`:86), `IsUnit.map_ringInverse`
    (`Algebra/GroupWithZero/Units/Lemmas.lean`:32); `Pi.isUnit_iff` (`Algebra/Group/Pi/Units.lean`:34);
  - `PadicComplex` (`NumberTheory/Padics/Complex.lean`:141), for C9 (4).
- Tau Ceti:
  - `TauCeti.absoluteLogHeightAff` (`NumberTheory/Height/ProjectiveTuple.lean`:318),
    `TauCeti.absoluteLogHeightAff_comp` (:334);
  - `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (`LinearAlgebra/Matrix/Rank.lean`:723), compared in §2(a).
- Searched and absent: the rank of a block-diagonal matrix with n equal blocks (n·rank M), in either
  library. The Lean's route through transvections does not need it. If the design writes the
  comparison route of §2(a), the step is stated there, in the route.

**Additions.** None. The filing writes none, and none is needed.

## Consumers

Downstream consumers (C7):
- TorsionGridTransferMatricesPartII–PartV (#45535–#45538, open targets with no file on the board). Their
  census of filed ids is in C1. Part V §5(e)(iii) proves the matrix theory that feeds the headline's
  hypothesis (i) at large parameters.
- SwitchActivationAndDetectionPartV (#45543): §4(d) (the trivial cases), §5 (the abelian kit as the argument of
  its activation theorem), with (T-b), §4(c), (e), (h) for the abelian forms.
- Through Part V: TateShafarevichFinitenessPartII (#45545); TensorizationAndEdgeCollisions' brief names Part V
  §4(c); and the family's end goal, TateShafarevichFiniteness (main, revised by PR #9248). Its 2.5(b)
  names the matrix theory among the class arguments of (J), in prose.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. It is in the authors'
  repository openai/math at commit 25d68c0, Apache-2.0, recorded as `author-page`, certified.
  - Locators (C2): §24 (pp. 536–544); Lemma 24.5 (p. 539); §26.4, Definition 26.7 and Lemma 26.8
    (p. 569), with its proof to p. 572.
  - Machine-written and not refereed. Used for comparisons only.
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit
  25d68c0, Apache-2.0, recorded as `author-page`, certified. The key is `ShaAV/SF/Jets/Complete.lean`;
  the other 34 files named in Scope were read at the same commit. It is machine-written and
  unrefereed, read as text, and cited by file and declaration name. Nothing was built.
- Both are in `packages/TorsionGridTransferMatrices/sources.toml`, with the keys of the family's
  manifests (PreparationAtComplexPlaces, EllipticCurveEnvironmentsPartIV).
- No book or paper is needed. The known results the routes apply are at their homes
  (JetSchemesAndArcSpaces 0.1, ArithmeticTensorPrices 2.3 through LDE 3.8(d′)) or in Mathlib and Tau Ceti.
  Nothing is in `needs-references.toml`.

## Risks

- **R1. Unwritten suppliers and a named input.**
  - Every section rests on board designs not yet written: LDE, ECE IV, ATP V–VI, ECTP, PAC I–II, EIS,
    IBS. Two suppliers, EJMK I–II, are claimed targets with no brief yet, so their ids may move (N1).
  - §4 takes the inflation, division, rank and gauge facts from a roadmap that exists nowhere (C3).
  - The section check will refuse signed citations of board-only suppliers. Use the bare form (C4);
    placement in the merge order is the intake's work.
- **R2. Thin acceptance test.** Abelian action data, arenas, switches, workshops and operators over
  K[Gate] are in neither library, so the headline and §§1(c)–(g), 2(b)–(d), 3(c)–(d), 4 are not
  statable at the pins. Only the ordinary mathematics of C9 is.
- **R3. Size.** §1 and §4 are long, and §4's T2 statements need the whole operator vocabulary of PAC
  1.1 and EIS. C1 allows a split by clause. C5 forbids a merged elliptic–abelian form.
- **R4. The height comparison** (§1(b)) goes through EJMK II §1(b) and LDE 3.6(c). The latter rests on
  LDE's addition to GlobalFields (its C5). If that addition is refused, LDE's fallback applies, and
  this part cites whichever statement LDE ends with.
- **R5. Homonyms** (C8): pad, tile, shift, cost, Step, track, margin, term, quote, charge.
- **R6. Unrefereed sources.** M2 and the library are machine-written. Triage checked the restated
  statements against the Lean, not the Lean against the mathematics. The inequalities the filing marks
  T1 were recomputed (report).

### Notes for other designs

- **N1 (for EllipticJetMatrixKitsPartII and EllipticJetMatrixKits).** This part imports EJMK §4(a), (e)–(g) and
  EJMK II §§1(b), 3(b)–(d), 4(a), (c), (h) by filed id. If their briefs renumber, they should give a
  table. EJMK II must keep this part a comparison ("compared, not needed"), never a *Needs:* entry,
  or a cycle arises.
- **N2 (for Parts II–V).** G1 adds 1.1(i) and moves no filed id. G2 weakens hypotheses only. Every
  filed id they cite stands (C1).
- **N3 (for PreparationAtComplexPlacesPartII).** Its N4 is taken: the bends at stations used in 3.4(c)–(d)
  are instances of frames over any script.
