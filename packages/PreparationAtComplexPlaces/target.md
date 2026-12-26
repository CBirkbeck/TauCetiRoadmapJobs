Verdict: design
Name: PreparationAtComplexPlaces
Base: none
Owner: none

# Preparation at complex places, Part I: switch data and kits, transport of flags, paints, tickets and brackets, and operators on ports

Filed as board issue #45485, Part I of a three-part roadmap. Parts II and III are the open targets
PreparationAtComplexPlacesPartII (#45486) and PreparationAtComplexPlacesPartIII (#45487). The design
reads the whole filed text in `packages/PreparationAtComplexPlaces/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C10, the general statements G1–G4, the addition
A1 and the notes N1–N3 below. The report (`reports/TARGET-PreparationAtComplexPlaces.md`) records
the searches and the checks.

The most important items:
- **C3 (three suppliers exist nowhere).** The filing takes its lattice, flag and stage notions from
  ArithmeticSystemsOnShiftedLattices ("AS") and "a later part" of it. It takes registers, Simple,
  pushes of flags and the Gaussian tail bound from "the roadmap of flags and Gaussian families"
  ("T-a"). It takes blocks, inflations, spectators, spectral actions, tapes, palettes and the gauge
  from "the roadmap of board systems" ("T-b").
  - None of the three is on main, in an open roadmap pull request, in a board package or in a board
    issue (searched, report). TensorizationAndEdgeCollisions' brief (its C3) found the same.
  - So the design cites them in prose and in contract paragraphs only, never on *Needs:* lines.
    Each is a named input, as filed.
- **C4 (owners of what the filing deduces or restates).**
  - Ports are IndexBoundsOnSubquotients 3.14(a).
  - The order relations ≼, ≺ are ValuationsOfOrderedFields 2.3 at the scale 2 (HyperfiniteLengthCategoriesPartII's G2).
  - Guards are RestrictionSpacesOfStations 1.3.
  - Gates are ControlledPermutationNetworks 1.1–1.2 (through ExistenceOfInitialSquares' C4).
  - The two lattice facts that the filed (C4) "deduces here" go to ContinuousRankLatticesAndFiltrationsPartIII Layer 1 as the addition A1.
- **G1–G4 (general statements, principle 3).**
  - G1: filling (§3(b)(ii)) over every number field, for paints that are real at the real places.
  - G2: tickets, brackets, tapers, prisms and holes on such paints over every number field.
  - G3: the leakage bounds at every variance.
  - G4: the cell calculus of tiles in every ring with a finite complete family of orthogonal
    idempotents (Mathlib `CompleteOrthogonalIdempotents`).
  - Each is a final target beside the filed one.
- **C6 (choice).** The library defines `upDySpec` as an opaque choice and the bracket by `.choose`.
  The design defines both without choice.
- **R1.** This part has no headline. Its sections rest on named inputs from three roadmaps that
  exist nowhere and on eight supplier designs that are not yet written. Only the ordinary
  mathematics is statable at the pins (C9).

## Scope

**Why `design`.**
- The target restates one block of the collection's Lean development, 37 files at commit 25d68c0,
  all read (report):
  - §1: `ShaFiniteness/{ActData, Layout}`, `ShaFiniteness/Jets/{ArchKit, Pool, MatrixKit}`,
    `ShaFiniteness/Arch/Test`, and their abelian copies under `ShaAV/SF/`, with
    `ShaAV/SF/Dummy`;
  - §2: `ShaFiniteness/Direct/{Spec, Contain, Warp, WarpAPI}` and `ShaFiniteness/Arch/Pass`;
  - §3: thirteen files of `ShaFiniteness/Arch` (`Paint` to `Transport`) and
    `RankCircuits/Glaze/{Lantern, Column}`;
  - §4: `ShaFiniteness/Jets/OnPort`, `ShaFiniteness/Op/PortCoeff` and `ShaFiniteness/Arch/{Aut, Control}`.

  The seven support files the filing locates (`Op/{Space, Block, Port, Power}`, `Tape/Theory`,
  `Flags/GaussianClip`, `HeckeWeil/AR/LatticeDefs`) were read as well. None of the 44 files
  contains `sorry` or an axiom.
- No roadmap on main, no open roadmap pull request and no board filing restates these files. Other
  filings only locate them:
  - PreparationAtComplexPlacesPartII names `ActData`, `Jets/ArchKit`, `Op/PortCoeff` and `Jets/Pool`
    "for the forms taken";
  - TorsionGridTransferMatricesPartV and SwitchActivationAndDetectionPartV name `Jets/MatrixKit`
    the same way.
- It continues no existing roadmap in one direction, so it is not a Part II. It is Part I of a new
  roadmap, as filed. Its Parts II and III are open targets that build on it.
- The name is used nowhere. `roadmaps grep` finds no "PreparationAtComplexPlaces" on main or at any
  open head, and the name is absent from `merge-order/ORDER.txt`. On the board only this package
  and the consumer issues below name it.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti (report, "Searches").
- *Parts II and III* (#45486, #45487, filed after this one) take from this part §§1, 3(g)–(i) and 4(a), (c),
  and §§1(c)–(g), 2(b)–(d), 3(d), (g)–(i) and 4(d) respectively. They plan other objects: frames,
  coarse and formal tests, snaps, bins, recipes, descent and the prepared flag. They are consumers,
  so there is no merge.
- *EllipticJetMatrixKits I–II* (#45532–#45533) and *TorsionGridTransferMatrices I* (#45534) build
  the matrices of the kits. They cite §1(a) (localisation), §1(c), (f), (h) and §4(a) as inputs.
  - TorsionGridTransferMatrices I's clearing lemma ends in "localizes in the sense of
    PreparationAtComplexPlaces §1(a)–(b)".
  - They are consumers.
- *SwitchActivationAndDetection II, III, V* (#45540, #45541, #45543) cite §§1(c), (f), (g), 2(a)–(d)
  and the warp calculus §2(c)(i). They are consumers.
  - SAD II's "leakage criterion" (a predicate Leakage u m f n e δ on flags) and SAD III's "ticket"
    (a fee functional, `A/Budget.lean`) are other objects with the same words (C8).
- *TateShafarevichFinitenessPartII* (#45545) cites §1(c), (h). It is a consumer.
- *RestrictionSpacesOfStations* (board design, merge order 621) restates `RC/Glaze/{Guard, Trim}`,
  the guards this part uses (C4). `RC/Glaze/{Lantern, Column}` are restated nowhere else.
- *Libraries.* Neither Mathlib nor Tau Ceti has internal types, operators over a group algebra
  K[Gate], paints, tickets, brackets, flags of a rank lattice or ports. They have what the routes
  apply:
  - Mathlib's lattice rounding (`mixedEmbedding.latticeBasis`, `ZSpan.floor`, `ZSpan.fract`,
    `ZSpan.norm_fract_le`) and `CompleteOrthogonalIdempotents` (G4);
  - Tau Ceti's singular value decomposition (§3(j)(iii)) and `TauCeti.IsCATZeroSpace` (A1).

**What this roadmap owns.** The four filed layers, in the filed order. The dependencies allow it: §2
needs §1, §3 needs §§1–2, and §4 needs §1 only. Each layer is named by its mathematics.
1. *Switch data and kits* (§1), elliptic and abelian forms side by side:
   - localisation of a matrix at the complex places;
   - the archimedean kit;
   - action data and dyadic sizes;
   - layouts and their shifts;
   - the torsion and formal tests;
   - pool and workshop;
   - the matrix-kit predicates and the matrix kit.
2. *Transport of flags* (§2): spectral blocks; containment; warps along bijective maps; the leakage
   bounds.
3. *Paints and brackets* (§3):
   - paints (one complex matrix per infinite place), filling, tickets;
   - stripes and canvases, brackets, tiles, tapers;
   - gaps of tiles, prisms and meshes; holes and transport;
   - lanterns.
4. *Operators on ports* (§4): coefficients of inflations, OnPort, controls, bijectivity of eligible
   operators.

**Headlines.** None of its own (filed: "It states no class argument and has no headline of its
own"). The roadmap's headline is Part III §6(c). The general statements G1–G4 and the existence of a
workshop (§1(f)) are the statements a reader of this part takes away.

**Imported by name and section, never restated.**
- HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7 (filed §§4–7) and
  HyperfiniteLengthCategoriesPartII's ≺, ≼, which are ValuationsOfOrderedFields 2.3(d) at g = 2.
- NonstandardExtensionsAndTransfer 5.10 (filed §10).
- ExistenceOfInitialSquares 1.1–1.3 (filed §§1–3).
- IndexBoundsOnSubquotients 3.14(a) (filed §14(a)).
- EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPointsPartV 1.1–1.2, EllipticCurveEnvironments
  1.1, 3.10, 4.11, AbelianTorsorPointsPartV 1.1 and AbelianTorsorPointsPartVI 1.1–1.3.
- LocalDifferentsThroughEmbeddings, Notation (Amb, AutC, Arch K).
- RestrictionSpacesOfStations 1.3; DenseEigenvalueAlgorithms 2.1.
- ContinuousRankLatticesAndFiltrationsPartIII 1.1 with A1.
- In words (C3): AS, T-a, T-b.

**Not in this roadmap.**
- The construction of the kit matrices and the proof that a matrix kit exists. These belong to
  EllipticJetMatrixKits and TorsionGridTransferMatrices.
- Frames, the tests' validity, and the descent to a prepared flag: Parts II and III.
- The flag theory's closed instance (`Flags/Canonical.lean`), which is T-a's. A Classification line
  names it.
- The manuscript's twenty-colour version of the bracket (M2 Definitions 25.6–25.8, Lemma 25.9). It is
  compared, not restated (C2).

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id: Layer 1 = 1.1
    (§1), Layer 2 = 2.2 (§2), Layer 3 = 3.3 (§3), Layer 4 = 4.4 (§4). Clause letters and roman
    items stay as filed.
  - The Conventions say once that "§k(x)(y)" is clause (x), item (y) of the section whose minor id is k.
  - New clauses take the next free letter or item:
    - G1 is 3.3(b)(iii);
    - G2 is 3.3(k);
    - G3 is 2.2(e);
    - G4 is 3.3(l).
  - If a check refuses ids that are not contiguous, number 1.1, 2.1, 3.1, 4.1 and give a table.
  - If a section must be split, split it by clause: 3.3 into (a)–(e), (f)–(h) and (i)–(j), and
    1.1 into (a)–(b), (c)–(f) and (g)–(h). Each part keeps its clause letters, and the table maps
    every filed §k(x) to its place.
  - Consumers cite filed ids:
    - Part II cites §1, §1(a), (c)–(f), §3(g)(ii)–(iv), (vi), §3(h)(i), (iv), §3(i), (i)(ii),
      (iv), §4(a) and (c);
    - Part III cites §1(c)–(g), §2(b), (b)(iii)–(iv), §2(c), (c)(iii), §2(d), (d)(i)–(iv), §3(d),
      §3(g)(iii), §3(h)(ii), §3(i) and §4(d);
    - EllipticJetMatrixKits I–II cite §1, §1(a), (c), (f), (h) and §4;
    - TorsionGridTransferMatrices I cites §1(a), (f) and §4(a);
    - SAD II, III, V cite §1(c), (f), (g), §2(a), (b), (b)(ii), (c), (c)(i) and (d)(ii);
    - TSF-II cites §1(c) and (h).

    No filed id may move.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by a line. Page positions equal
    printed pages; running heads were read on pp. 545, 546, 547, 553, 554 and 564:
    - §25 "Comparing translations at the complex places" (pp. 545–561); §25.1 (p. 545);
    - Definition 25.1 "Controlled transfer" and Definition 25.3 "Coarse and formal tests" (p. 546);
    - Theorem 25.5 "Measurement and preparation" (p. 547);
    - §25.4 and Definition 25.6 "Colors and their initial intervals" (p. 553);
    - Definitions 25.7 "Growth at the complex places" and 25.8 "The bracket of a family of
      matrices", and Lemma 25.9 "Compression by colors" (p. 554);
    - Proposition 26.3 "Switches on one slot" (p. 564).
  - The filed "l.N" numbers match neither `build/main.tex` at 25d68c0 (Definition 25.1 is at its
    line 45977) nor the service's text of the PDF (report). They are never README locators.
  - The filed comparisons were checked against the PDF (report):
    - the manuscript has twenty colours of length w on a circle of length 20w;
    - it rounds families of growth at most w/5 with error of growth −4w;
    - its rank bound for a family of relative rank ρ is 20ρ (Lemma 25.9).
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. Every filed
    `file:line` range lies within its file (report), but these ranges are not README locators.
- **C3. Named inputs from roadmaps that exist nowhere.**
  - AS, T-a and T-b are named inputs, written as the filing writes them: contract paragraphs headed
    "Taken, not restated", with the library files as locators.
  - They are never cited on *Needs:* lines. The section check reads a supplier that is on neither
    main nor a content pull request as UNRESOLVED in every form.
  - The sections whose filed *Needs:* name (C3) or (C4) say "uses the named inputs of the
    Conventions" in prose. The filed (C1)–(C6) become the Conventions' paragraphs. (C1), (C2), (C5)
    and (C6) cite suppliers that are on the board (C4).
  - What each named input provides, so that the design states it once:
    - *AS* (`HeckeWeil/AR/LatticeDefs.lean` and the files it opens):
      - rank lattices with len, gap and dist of cuts (filed "§2(a)");
      - flags with cut, len, gap, d1, dist, order, shift, anchor, clip, cadd, pair, displ, rate and
        InCap (filed "§§2, 3, 5, 9, 11");
      - shifted Hadamard lattices with the sorting and CN inequalities (filed "§§1(b), 3(a)"), and
        the facts that flags are tight and form such a lattice (filed "§9, §9(d)");
      - dist(x, shift(x, c)) = √rate·|c|, dist² ≤ (b − a)·d1 under InCap(a, b), and the
        integral formulas for d1 and gap (filed "§11(a)");
      - from "a later part": the stage vocabulary (objects with their rank lattice of cuts and vol;
        maps with map, comap, range, ker, Stable; the classes Full and Strict) and its calculus of
        maps.
    - *T-a*: the flag theory (the Lean's `[Flags X] [FlagTheory]` arguments); Simple, SimpleOn and
      the push of flags along a length-preserving isomorphism of rank lattices with its properties;
      the Gaussian tail bound dist(x, clip(x, −a, a))² ≤ 10⁶·v⁴/a⁶ (`Flags/GaussianClip.lean`,
      `gaussian_clip`, at every variance v); registers with their gate map.
    - *T-b* (`Op/{Space, Block, Port, Power}.lean`, `Tape/Theory.lean`):
      - block and blocks with their laws, and the facts of D.pow;
      - inflate (filed "§4(a) gives its coefficients") and OnPort;
      - Spectator, Room, SmallPort and PowTwo;
      - SpecAction and SpecRank with the two consequences the filing lists;
      - squares, tapes, Register, Colors, colour palettes, Cheap and Sp;
      - Ortho and Blocks with glue, Split, mask and flag; the gauge G and BlockConst.
  - The flag theory is an argument, not a deep term. The collection's closed instance
    (`Flags/Canonical.lean`) is named in a Classification line.
  - When any of the three roadmaps is filed, a revision moves its citations to *Needs:* lines (N1).
- **C4. Owners of filed conventions, cited and not restated.**

  | Filed | README citation |
  | --- | --- |
  | (C1) internal types, transfer ★, internal maps and products, hcard, index data | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7 (filed §§4–7; §4(c) = 2.4(c), §6(c) = 3.6(c)) |
  | (C1) standard part, HasSt | NonstandardExtensionsAndTransfer 5.10 |
  | (C1) k ≼ n, x ≺ y (filed "HLC-II §1(a)") | ValuationsOfOrderedFields 2.3(d) at g = 2 (HLC-II's G2 maps its §1(a) there) |
  | (C2) gates | ExistenceOfInitialSquares 1.1 = ControlledPermutationNetworks 1.1–1.2 at W = ℕ (EIS's C4) |
  | (C2) operators, Rat, Good, cost, Pure, Supported, Local, rank, scalar, gate, mask, matrix | ExistenceOfInitialSquares 1.2(b)–(c) |
  | (C2) Fits; scripts; D.pow (qpow, its exponent a choice there) and DivAt | ExistenceOfInitialSquares 1.2(a); 1.3(a); 1.3(b)–(c) |
  | (C3) ports HP, hpSub, hpOrth, hpPair, hpFst, hpSnd; HFin, fixed(ι) | IndexBoundsOnSubquotients 3.14(a); HyperfiniteLengthCategories 3.6(c), 2.4(c) |
  | (C5) parameters u | EllipticCurveTorsorPoints 1.1 |
  | (C5) cap, Index, lvl, arenas, switches, Hit | EllipticCurveTorsorPointsPartV 1.1, 1.2 |
  | (C5) T², G_d; the action e·g on a metrized theta model | EllipticCurveEnvironments 1.1; 3.10, 4.11 |
  | (C5) abelian parameters; Grid_g(m), Xtor(g); abelian arenas; abelian switches | AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.1, 1.2, 1.3(a) |
  | Amb, AutC, Arch K (in §1(a)–(c)) | LocalDifferentsThroughEmbeddings, Notation |
  | (C6) weight, h-guarded; the dense guard used in §3(j)(iii) | RestrictionSpacesOfStations 1.3, 1.3(b) |
  | (C4) the chain bound and dist(x ⊓ y, x ⊔ y) = dist(x, y), "deduced here" | addition A1 (ContinuousRankLatticesAndFiltrationsPartIII Layer 1) |
  | singular value decomposition, §3(j)(iii) | DenseEigenvalueAlgorithms 2.1; Tau Ceti (Suppliers) |

  - Suppliers that are only board designs (EIS, IBS, ECTP, ECTP V, ECE, ATP V, ATP VI, LDE) follow
    the board's bare form on *Needs:* lines while their designs are not on main or in a content pull
    request: `Name 1.2; Name 1.3`, full name before each id. Prose keeps "§".
  - RestrictionSpacesOfStations, HyperfiniteLengthCategories, HLC-II, NonstandardExtensionsAndTransfer,
    ValuationsOfOrderedFields, ContinuousRankLatticesAndFiltrationsPartIII and
    ControlledPermutationNetworks are in the merge order.
- **C5. Elliptic and abelian forms.** §1 states each record once with the abelian differences
  spelled out, as filed.
  - The differences are: the constants, the fixed localisation triples, the eventual quantifier in
    j, the condition d < D, the axis, the lens, the dummy register, permV, and the 2g(cap + 1)-step chain.
  - The design must not merge the two forms into one statement with a parameter that the library
    does not have.
  - A Relation line per record names the two Lean files.
- **C6. Choice.** The gate refuses choice definitions.
  - *upDy.* The library's `upDySpec` is `opaque` with body `Classical.choice` of a nonempty
    subtype (`ActData.lean`). Its value is some power of 2 in [x, 2·max(1, x)], not provably
    2^(l+1). The filed "body 2^(l+1)" describes the witness of nonemptiness, not the value.
    - The design defines upDy(x) = 2^(l+1), where l is the natural number with
      2^l ≤ ⌊max(1, x)⌋ < 2^(l+1) (Mathlib `Nat.log 2`).
    - §1(c)(i)–(iii) hold for it by the filed route. Every consumer uses only Sized.
    - A Relation line says that the library's upDy is one function with the same specification.
  - *bracket.* The library's `Canvas.bracket` (`Arch/Bracket.lean`) takes `h.choose` of a ticket at
    depth 2w. For a register tape, all such tickets have the same compress (§3(d)(v)).
    - So the design defines bracket(M), for a register t, as the common value of compress(act f)
      over the tickets f of M at depth 2w, and 0 when M has none.
    - Every clause of §3(e) assumes a register.
  - *D.pow* is ExistenceOfInitialSquares' qpow, whose exponent is a choice there. That brief's C6
    and G1 settle it, and this part cites it.
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named
  in a Scope sentence as a supplier. So Parts II–III, EllipticJetMatrixKits, TorsionGridTransferMatrices,
  SwitchActivationAndDetection, TateShafarevichFiniteness and TSF-II are named only there.
- **C8. One name per object.** One Notation table fixes each of the following.
  - *shift*: the layout gate shift(f) of §1(d) against the flag shift(x, c) of AS (both in this part).
    Rename one, for example "the marker shift" for §1(d).
  - *Rate*: growth of a paint (§3(a)) against the rate of a rank lattice (AS, used in §2(b)(v),
    (d)(ii)). Rename the paint predicate, for example "growth at most c".
  - *Station*: §1(f)'s Station(i) against the stations of RestrictionToSynchronizedIntervals §12(c).
    Rename, for example "stall".
  - *prism*: §3(h)'s family of brackets of place indicators against the family's prism statement
    PrismAPI. Rename, for example "place tiles".
  - *ticket*: §3(c) against SAD III's ticket (a fee functional). *leakage*: §2(d)'s bounds against SAD
    II's predicate Leakage.
  - *Lip(m, x)*: an entrywise bound by e^x, against Mathlib's `LipschitzWith`. Rename, for example
    "entries at most e^x".
  - *mask*: three uses. The operator mask(p) (EIS); the range of act(blocks(b, s)) (§2(a)); Blocks'
    mask (T-b). Keep the first and name the others "block range" and "the mask of Blocks".
  - *gauge*: T-b's gauge G against GaugeBridge. *compress*: §3(d)'s compress against `Glaze/Column`'s
    lemma `compress` (§3(j)(iii)).
  - *paint, palette, warp*: also ArithmeticTensorProductFormulaPartV's `paint`/`Palette`
    (`Flats/Euc/Beacon.lean`) and RankGapsOnThickCrosses 2.9's warps, which are other objects.
- **C9. The acceptance test.**
  - No headline is statable at the pins (R1).
  - `Suggested.lean` states, over Mathlib and Tau Ceti only, with no `set_option` and no sorry'd
    data:
    - (1) §1(c)(i) at the standard level: upDy as in C6, a power of 2 with x ≤ upDy(x) ≤ 2·max(1, x);
    - (2) §3(d)(i)–(ii): the arithmetic of stripes, walk and low on {0, …, 4n − 1};
    - (3) §3(a)(i): the entry bound of a product of finite complex matrices, exp(x + y + log #S);
    - (4) G1: rounding at the infinite places of every number field, in the form of 3.3(b)(iii)
      below;
    - (5) G4: the cell calculus for `CompleteOrthogonalIdempotents` in a ring;
    - (6) §3(j)(iii)–(iv): the factorisation through rank-many rows over an `RCLike` field, and
      the lantern it gives. Guards are restated with the body of RestrictionSpacesOfStations 1.3's
      Lean file;
    - (7) §4(c) for a finite index type: controls as diagonal matrices over `MonoidAlgebra K G`,
      multiplicative, units, with their coefficient formulas.
  - It reuses no declaration name of the collection (`Localizes`, `ArchKit`, `Sized`, `dyLen`,
    `upDy`, `Paint`, `Ticket`, `Canvas`, `bracket`, `Lantern`, `Guard`, `compress`, `tile`,
    `control`, …).
- **C10. Statuses as filed.**
  - Definitions have no status.
  - §1(c), (d) and the existence of a workshop in §1(f) are T1.
  - In §2: (a), (b)(i)–(iv) are T2; (b)(v), (c), (d) are T1.
  - In §3: (a), (c), (d)(i)–(ii), (f) are T1; (b), (d)(iii)–(v), (e), (g)–(j) are T2.
  - In §4: (a), (b) are T2; (c), (d) are T1.
  - G1–G4 are T1, by the filed routes with the hypotheses changed (Final targets).
  - Triage re-derived the routes of §1(c), §2(b)(v), §2(d)(i)–(iv), §3(a)(i), §3(d)(i), §3(g)(i)
    and §3(j)(iii), and checked them against the Lean (report). It found no error.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C10). The exceptions are what C3 takes in words and C4 cites. The filed text states them; they are
not repeated here. Library locators are files and declarations under `lean/OAI/NumberTheory` at
commit 25d68c0.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(b) | Coord, LocParams, Localizes; TorGood, FormalGood, ArchKit; abelian Pad, LocalizesV, formalTau, TorGoodV, FormalGoodV, ArchKitV | definitions | `ShaFiniteness/Jets/ArchKit.lean` (`Localizes`, `LocParams`, `TorGood`, `FormalGood`, `ArchKit`); `ShaAV/SF/Jets/ArchKit.lean` |
| T2 | §1(c) | action data; upDy (C6), dyLen, Sized; scales k, jScale, j; (i)–(iii) | T1 | `ShaFiniteness/ActData.lean` (`ActData`, `upDySpec`, `dyLen`, `Sized`, `Sized.large`, `.bdd`, `.le_sq`, `.small`, `dyLen_spec`, `Param.k_sized`, `Param.j_sized`); `ShaAV/SF/ActData.lean` |
| T3 | §1(d) | layouts, shift(f), perm; dummy register, spare layout, dummyGate; (i)–(iii) | T1 | `ShaFiniteness/Layout.lean`; `ShaAV/SF/Layout.lean`, `ShaAV/SF/Dummy.lean` |
| T4 | §1(e)–(f) | control, HCoord, twist, gates(β), torTest, formalTest; stations, probe, pool, workshops, derived ports and their orthogonality; existence of a workshop; testF, testO | definitions; existence T1 | `ShaFiniteness/Arch/Test.lean`, `ShaFiniteness/Jets/Pool.lean`; `ShaAV/SF/Arch/Test.lean`, `ShaAV/SF/Jets/Pool.lean` |
| T5 | §1(g)–(h) | safe, Involved, OnPort, TwoWay, Eligible, At, Clears, Low, Plain, Tri, Total, Overflow, Side, Step, Close, GaugeBridge, Endpoint, band, Translate, PBridge, Specs, MatrixKit; abelian permV, StepV, CloseV, SpecsV | definitions | `ShaFiniteness/Jets/MatrixKit.lean`; `ShaAV/SF/Jets/MatrixKit.lean` |
| T6 | §2(a)–(d) | spectral blocks; containment (i)–(v); warps (i)–(v); leakage (i)–(iv) | as C10 | `ShaFiniteness/Direct/{Spec, Contain, Warp, WarpAPI}.lean`; `ShaFiniteness/Arch/Pass.lean` (`dist_of_cuts`, `dist_sq_of_leakage`, `dist_of_leakage`, `tail`, `dist_gaussian`) |
| T7 | §3(a)–(e) | paints, wet, Lip, Rate (C8); filling; tickets; stripes and canvases; brackets | as C10 | `ShaFiniteness/Arch/{Paint, Fill, Ticket, Stripe, Canvas, Bracket}.lean` (`fill`, `Paint.Rate.good`, `Canvas.bracket`, `bracket_eq`) |
| T8 | §3(f)–(i) | tiles, cells, keep, screens; tapers; gaps of tiles, glue, prisms, meshes; Thin, Dust, Sharp and the bracket bounds | as C10 | `ShaFiniteness/Arch/{Tiles, Taper, TileGap, Prism, Holes, Mesh, Transport}.lean` |
| T9 | §3(j) | lanterns, tile(s, a); (i)–(iv) | T2 | `RankCircuits/Glaze/Lantern.lean`, `RankCircuits/Glaze/Column.lean` (`compress`, over `RCLike`) |
| T10 | §4(a)–(d) | coefficients of inflations; OnPort; controls; bijectivity | as C10 | `ShaFiniteness/Op/PortCoeff.lean`, `ShaFiniteness/Jets/OnPort.lean`, `ShaFiniteness/Arch/{Control, Aut}.lean` (`TwoWay.bijective`, `Eligible.bijective`, `Eligible.act`) |

The statements a reader of this part takes away, precisely:
- **The existence of a workshop** (§1(f)). For action data with 1 ≺ n and every standard s > 0,
  there is a port of the spectator S with shape Pool ×ᵢ Probe. Route: the stations, the pool, the
  probe and their product are small ports by §1(c)(ii)–(iii) and §1(e), and the room of the
  spectator gives a port of every small shape (T-b).
- **Leakage** (§2(d)(i)–(iv)). The four bounds as filed, for flags of a rank lattice of any rate
  under a flag theory.
- **Brackets** (§3(e)(v)). For K totally complex and a register tape, bracket is additive,
  multiplicative and unital on paints of growth at most 0. The bracket of a family that is Thin(ε)
  or Dust(w, ε) has range of length at most ε (§3(i)(iii)).

### General statements beside the filed ones (principle 3)

- **G1. Filling over every number field** (3.3(b)(iii)).
  - Statement: let K be any number field. A paint M is *real at the real places* if M_v has real
    entries at every real place v. Every such paint has a pure integral f with Rate(M − wet f, 0).
  - The lattice step, stated in `Suggested.lean`: there is a standard b such that every
    z : InfinitePlace K → ℂ with z(v) ∈ ℝ at real v has an algebraic integer a with
    |z(v) − v(a)| ≤ e^b at every v.
  - Route: the filed one. The point (z(v))_v lies in Mathlib's `mixedEmbedding.mixedSpace K` exactly
    when it is real at the real places. Then `mixedEmbedding.latticeBasis`, `ZSpan.floor` and
    `ZSpan.norm_fract_le` give the bound Σ_i ‖B_i‖ ≤ e^(Σ_i ‖B_i‖), as in `Fill.lean`'s
    `round_exists`. The library uses `IsTotallyComplex` only to embed ℂ^(complex places) in the
    mixed space.
  - The filed (b)(ii) is the totally complex case, where the condition is empty.
  - The arenas of the application contain i with i² = −1, so their fields are totally complex. The
    filed form serves them.
  - Comparison: PressureLawsAndTaggedPacketsPartIV 4.8(c) states tilings of O_K in Hartley
    coordinates for every number field. The route may cite it in place of the Mathlib names; it is
    not planned again here.
- **G2. Tickets, brackets, tapers, prisms and holes over every number field** (3.3(k)). Every clause
  of §3 whose hypothesis is "K totally complex" holds for every number field K, provided the paints
  it names are real at the real places: (c)(i), (e)(v), (g)(v), (h)(iv), (i)(iii) and (i)(iv).
  - Route: the filed routes, with G1 in place of (b)(ii).
  - The paints real at the real places form a subring. It contains wet(f) for every operator f,
    since v(a) is real at a real v, and every spot(v). So the products and tickets the routes form
    stay in it.
  - The filed clauses are the totally complex case.
- **G3. Leakage at every variance** (2.2(e)). Let v ≥ 0 and a > 0.
  - (iii′) If displ(0, x) is the Gaussian law of mean 0 and variance v, then
    dist(x, clip(x, −a, a)) ≤ √(10⁶·v⁴/a⁶).
  - (iv′) If x and y both have that law and gap(cut(x, t), cut(y, t)) ≤ ε for all t, then
    dist(x, y) ≤ 2·√(10⁶·v⁴/a⁶) + √(2a·2a·2ε).
  - Route: the filed one, with the tail bound of T-a at variance v (`gaussian_clip` is stated for
    every v : ℝ≥0). Only `Pass.lean` specialises to v = 2.
  - The filed (iii), (iv) are v = 2, with 10⁶·2⁴ = 16000000.
- **G4. The cell calculus in every ring** (3.3(l)).
  - Statement: let R be a ring and e : ι → R, ι finite, a complete family of orthogonal idempotents
    (Mathlib `CompleteOrthogonalIdempotents`). Then the algebraic clauses of §3(f) hold in R:
    - a = Σ_(i,j) e_i·a·e_j, and a is determined by its cells;
    - the product formula for cells, with the path of nonzero cells;
    - keep is additive, with its values on cells, and multiplicative under the transitivity
      condition, preserving commutation with an element commuting with all e_i and a;
    - the screen identities, and the commutation of keep with screens;
    - an element commuting with every e_i has diagonal cells.
  - Route: the filed one, expansion with Σ_j e_j = 1 and e_i·e_j = [i = j]·e_i (Mathlib
    `OrthogonalIdempotents.mul_eq`).
  - The filed (f) is R = the ring of maps of an object of a stage. Its clauses on cuts and len
    ("stability of a cut", the ranges, len range screen(s)) need the stage and stay as filed.
  - Mathlib has the family and `corner`, but no Peirce expansion. IntegralHeckeAndGaloisDeterminants
    1.3 plans the Peirce decomposition for generalized matrix algebras only. It is a comparison.

No other filed statement is a special case of a more general one that the sources support:
- §3(j)(iii) is already stated over `RCLike` (`Column.lean`), which is the filed "ℝ or ℂ".
- §2(b)(v) is stated for flags of any rate. ContinuousRankLatticesAndFiltrationsPartII 8.1(f) states
  the same shift sandwich for L² filtrations of a continuous rank lattice. The bridge from AS's
  flags to CRLF's filtrations is stated nowhere (C3), so this is a Relation line, not a citation.
- The four stripes of §3(d), the twentieth power in tiny(u) = 1/P^(20A), the constants of
  LocParams and the abelian fixed triples are the route's parameters, not restrictions of a theorem.
- The dyadic sizes need powers of 2 because ports of a room have dyadic shapes (T-b).

## Suppliers

**On main.**
- DenseEigenvalueAlgorithms 2.1 (the singular value decomposition), for §3(j)(iii).

**Open roadmap pull requests** (in the merge order, before this roadmap).
- ContinuousRankLatticesAndFiltrationsPartIII (#7443, merge order 7): 1.1 (the sorting inequality of
  exponent p), with the addition A1.
- ValuationsOfOrderedFields (#8690, merge order 525): 2.3(d) at g = 2 (≼, ≺; C4).
- ControlledPermutationNetworks (#8661, merge order 589): 1.1–1.2, through ExistenceOfInitialSquares 1.1.
- Comparisons only (Relation lines, no edge): PressureLawsAndTaggedPacketsPartIV 4.8(c) (#8422,
  merge order 561), for G1; ContinuousRankLatticesAndFiltrationsPartII 8.1(f) (#7002, merge order 570),
  for §2(b)(v).

**On the board, in the merge order.**
- HyperfiniteLengthCategories (528): 2.4, 2.5, 3.6, 3.7.
- HyperfiniteLengthCategoriesPartII (526).
- NonstandardExtensionsAndTransfer (527): 5.10.
- RestrictionSpacesOfStations (621): 1.3.

**On the board, designs not yet written** (bare form on *Needs:* lines, C4).
- ExistenceOfInitialSquares (#45324): 1.1–1.3.
- IndexBoundsOnSubquotients (#45379): 3.14(a).
- EllipticCurveTorsorPoints (#43338): 1.1. EllipticCurveTorsorPointsPartV (#43348): 1.1–1.2.
- EllipticCurveEnvironments (#43078): 1.1, 3.10, 4.11.
- AbelianTorsorPointsPartV (#45465): 1.1. AbelianTorsorPointsPartVI (#45463): 1.1–1.3(a).
- LocalDifferentsThroughEmbeddings (#43302): Notation.

None of these suppliers cites this roadmap (searched every board filing and brief), so there is no
cycle.

**Named inputs described in words** (C3; not in the merge order; they exist nowhere): AS and its
"later part"; T-a; T-b.

**Libraries** (all present at the pins, report).
- Mathlib:
  - `exists_nat_pow_near` (`Algebra/Order/Archimedean/Basic.lean`:198), `Nat.log`;
  - `NumberField.mixedEmbedding.latticeBasis` (`NumberField/CanonicalEmbedding/Basic.lean`:643),
    `latticeBasis_apply` (:661), `mem_span_latticeBasis` (:666), `mixedEmbedding.mixedSpace`;
  - `ZSpan.floor` (`Algebra/Module/ZLattice/Basic.lean`:126), `ZSpan.fract` (:165),
    `ZSpan.norm_fract_le` (:213);
  - `NumberField.IsTotallyComplex`, `NumberField.InfinitePlace.embedding`;
  - `IsUnit.map_ringInverse` (`Algebra/GroupWithZero/Units/Lemmas.lean`:32);
  - `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean`:129), `OrthogonalIdempotents.mul_eq` (:58);
  - `ProbabilityTheory.gaussianReal`;
  - compared in (C4), not applied: `dist_inf_sup` (`Analysis/Normed/Order/UpperLower.lean`:118) and
    `dist_mono_left` (:121).
- Tau Ceti:
  - `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`
    (`Analysis/Matrix/SingularValues/Decomposition.lean`:157);
  - `Matrix.rank_eq_card_support_singularValues` (`Analysis/Matrix/SingularValues.lean`:365) and
    `Matrix.singularValues_toEuclideanLin_eq_zero_of_min_le` (:358);
  - for A1: `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`.

**Addition** (to ContinuousRankLatticesAndFiltrationsPartIII, Layer 1, beside 1.1; the filing
"deduces here" what it needs in AS's setting).
- **A1 (chains and the meet–join distance in sorting lattices).** Let X be a lattice with a metric
  d that satisfies the sorting inequality of exponent p > 0 (CRLF III's form,
  d(x ⊓ y, x′ ⊓ y′)^p + d(x ⊔ y, x′ ⊔ y′)^p ≤ d(x, x′)^p + d(y, y′)^p).
  - (i) For a ≤ b ≤ c: d(a, b)^p + d(b, c)^p ≤ d(a, c)^p, so d(a, b) ≤ d(a, c) and d(b, c) ≤ d(a, c).
  - (ii) If p = 2 and X is a CAT(0) space (Tau Ceti `TauCeti.IsCATZeroSpace`), then
    d(x ⊓ y, x ⊔ y) = d(x, y).
  - Route of (i): the inequality at (x, x′, y, y′) = (a, c, b, b).
  - Route of (ii): the filed one. Put p = x ⊓ y, q = x ⊔ y and S(z) = d(p, z)² + d(z, q)².
    - The inequality at (x, x, y, x) and at (y, y, x, y) gives S(x), S(y) ≤ d(x, y)².
    - (i) gives S(x), S(y) ≤ d(p, q)².
    - The CN inequality (`IsGeodesicSegment.dist_sq_le` at t = 1/2), at the midpoint of p, q for x
      and for y and then at the midpoint of x, y for that midpoint, gives
      d(p, q)² + d(x, y)² ≤ S(x) + S(y).
    - The three bounds force d(p, q) = d(x, y).
  - The filed forms are X = the flags of a rank lattice, a shifted Hadamard lattice (AS, in words).
    For normed lattice-ordered groups with a solid norm, (ii) and the monotonicity in (i) are
    Mathlib's `dist_inf_sup` and `dist_mono_left`.
  - Searched: CRLF I–IV, CATZeroSpaces, Tau Ceti `Topology/MetricSpace/CATZero*`, Mathlib
    `Analysis/Normed/Order`. CRLF III 1.1 states only the Lipschitz bounds (a)–(c); nothing states
    (i) or (ii).
  - *Needs* lines cite it in the title form, "ContinuousRankLatticesAndFiltrationsPartIII Layer 1
    (its section on sorting lattices)", until the addition has an id.
  - *Fallback.* If CRLF III's package does not take A1, the design states it as a clause of 2.2
    with the routes above and the sentence "belongs in ContinuousRankLatticesAndFiltrationsPartIII
    Layer 1".

## Consumers

Downstream consumers (C7), all open board targets with no file on the board yet:
- PreparationAtComplexPlacesPartII (#45486) and PreparationAtComplexPlacesPartIII (#45487). Part III
  §6(c) is the roadmap's headline: the existence of prepared flags at the complex places, a theorem
  in the elliptic form and an instance of the class of Part III §1(h) in the abelian form.
- EllipticJetMatrixKits (#45532) and EllipticJetMatrixKitsPartII (#45533).
- TorsionGridTransferMatrices (#45534).
- SwitchActivationAndDetectionPartII, III and V (#45540, #45541, #45543).
- TateShafarevichFinitenessPartII (#45545), and through it the top, TateShafarevichFiniteness (main).

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. It is in the authors' repository
  openai/math at commit 25d68c0, Apache-2.0, recorded as `author-page`, certified.
  - Locators (C2): §25 and §25.1 (p. 545); Definitions 25.1, 25.3 (p. 546); Theorem 25.5 (p. 547);
    §25.4 and Definition 25.6 (p. 553); Definitions 25.7, 25.8 and Lemma 25.9 (p. 554);
    Proposition 26.3 (p. 564).
  - Machine-written and not refereed. Used for comparisons only.
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit
  25d68c0, Apache-2.0, recorded as `author-page`, certified. The key is `ShaFiniteness/Jets/MatrixKit.lean`;
  the other 43 files named in Scope were read at the same commit. Machine-written and unrefereed. It
  is read as text and cited by file and declaration name; nothing was built.
- Both are in `packages/PreparationAtComplexPlaces/sources.toml`, with the keys of
  TensorizationAndEdgeCollisions' manifest.
- No book or paper is needed. The mathematical facts the routes apply are Mathlib's and Tau Ceti's
  (Suppliers). Nothing is in `needs-references.toml`.

## Risks

- **R1. Named inputs and unwritten suppliers.**
  - Every section of §§1–4 takes objects from AS, T-a or T-b, which exist nowhere (C3).
  - §§1 and 4 rest on eight supplier designs that are not yet written (EIS, IBS, ECTP, ECTP V, ECE,
    ATP V, ATP VI, LDE).
  - The design can state everything as filed, but the section check will refuse signed citations of
    the board-only suppliers. Use the bare form (C4); placement in the merge order is the intake's
    work.
  - The roadmap goes after RestrictionSpacesOfStations (merge order 621).
- **R2. Thin acceptance test.** Internal types, operators over K[Gate], stages and flags are in
  neither library. Only the ordinary mathematics of C9 is statable. The filed sections are not.
- **R3. Size.**
  - §1 and §3 are long, and §1 states two forms. A design that restates the Lean's records field by
    field will be long.
  - C1 allows a split by clause. C5 forbids a merged parametrised form.
  - The records of §1(g)–(h) have no single printed counterpart in M2 (filed). Their Relation line
    says so.
- **R4. Homonyms** (C8): shift, Rate, Station, prism, ticket, Lip, mask, gauge, compress.
- **R5. Unrefereed sources.** M2 and the library are machine-written. Triage checked the restated
  statements against the Lean, not the Lean against the mathematics. The routes the filing marks T1
  were recomputed (C10).
