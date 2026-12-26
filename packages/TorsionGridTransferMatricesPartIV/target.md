Verdict: part-ii
Name: TorsionGridTransferMatricesPartIV
Base: TorsionGridTransferMatrices
Owner: none

# Transfer matrices on torsion grids, Part IV: draws of right inverses and their three classes, localization at the complex places, and bridges at finite places

Filed as board issue #45537, Part IV of the five-part roadmap TorsionGridTransferMatrices.
- Parts I–III (#45534–#45536) are board designs (DESIGN #46539, #46751, #46750), with briefs in
  `packages/TorsionGridTransferMatrices/target.md` and `packages/TorsionGridTransferMatricesPartII/target.md`,
  `packages/TorsionGridTransferMatricesPartIII/target.md`.
- Part V (#45538) is an open target with no file on the board.

The design reads the whole filed text in `packages/TorsionGridTransferMatricesPartIV/filed.md`. This
brief records the verdict. It binds the design to the conventions C1–C10, the general statement G1
and the notes N1–N4 below. The report (`reports/TARGET-TorsionGridTransferMatricesPartIV.md`) records
the searches and the checks.

The most important items:
- **Verdict.** A Part of an existing roadmap, as filed: Part IV of TorsionGridTransferMatrices.
  - It restates 20 files of the collection's Lean (`ShaAV/MX/Draw`, `MX/Assembly/API`, `MX/Loc/*`,
    `MX/Bridge/*`). No roadmap, open pull request, board package or other filing restates them.
  - Parts I and II supply it. Part V consumes it (§1(a)–(e), §2(d)(i), §2(f), §2(j), §3(g)). It does
    not use Part III: its draws assume their right inverses.
- **C3 (two corrections of filed citations).**
  - The filing calls RestrictedPowerSeries §7.1 the home of Cauchy's estimate at a finite pad. On main,
    7.1 is series on an open disc in one variable. The estimate this part applies is
    ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c), at every world. Its general ultrametric form is the
    addition (A1) that ArcsAndDiscsOnAmbientAbelianVarieties writes into RestrictedPowerSeries Layer 7, a
    comparison on a Known line only.
  - For Cauchy's inequalities over ℂ the filing names a main roadmap at its §1.4 (filed "Why it matters"
    and the route of §2(c)). That roadmap's name is on the worker's never-cite list, and the full
    gate refuses any mention of it in the README or `Suggested.lean`, in prose too. The README names
    it nowhere. The Known line over ℂ cites Tau Ceti
    `HasFPowerSeriesOnBall.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_le` and Mathlib
    `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` instead.
- **C5 (choices).** The term of LocalizationKit uses Part II's ε-chosen evalSlack. §2(h) uses the
  chosen extension arch(v) and the chosen torus data of ArchTorusKit. The design states 2.2(h)–(j)
  for every slack s with GrowthProps(X, s), every family arch(v) extending v, and the class data as
  their triages fix them. No definition of this part uses choice.
- **G1 (principle 3).** The two rank lemmas of §2(d) hold over every field. New 2.2(d)(iii).
- **R1.** Every supplier except one main roadmap, cited as a comparison, is a board design. The
  classes and draws are not statable at the pins. The acceptance test states the ordinary
  mathematics (C9).

## Scope

**Why `part-ii`.**
- The filing is Part IV of TorsionGridTransferMatrices. It continues the family in one direction:
  - it takes from Part I the finite interface: packs, localized matrices, the clauses of a solid
    family and the record rings (Part I 1.1(a)–(c), (e), (g), (h));
  - it takes from Part II the sizes, the slots, the shape, the cone calculus, the packet evaluation
    matrices and EvalKit (Part II 1.1(a)–(c), (e), 1.2(a), 2.3(a), (c), (e), (g));
  - Part V takes from it the draws, the three classes, the kernel rank lemma, the coefficient rule of
    probe rows, and the terms of two classes.
- Part III is not used. The filing says that a draw assumes its right inverses and that Part III,
  which constructs them, "is not used here". Part III's brief agrees (its Consumers).
- The name is used nowhere. `roadmaps grep` finds no "TorsionGridTransferMatrices" on main or at an
  open head. `merge-order/ORDER.txt` does not have it. On the board only this package, the briefs of
  Parts I–III, EllipticJetMatrixKits and ArcsAndDiscsOnAmbientAbelianVarietiesPartIV (all as a
  consumer) name it.

**The files restated** (OAI26lib, commit 25d68c0, all 20 read through the sources service; report):
- §1: `ShaAV/MX/Draw`, `ShaAV/MX/Assembly/API`;
- §2: `ShaAV/MX/Loc/{Hermitian, Padding, Peaks, Cutoff, Rank, Packet, Rows, Criteria, Config, Margins,
  Kit}`;
- §3: `ShaAV/MX/Bridge/{Newton, Plate, OnPlate, Frame, Interpolate, Spans, Proof}`.

No file contains `sorry`, `admit`, an axiom, `Classical.choose` or `Classical.epsilon` (`open Classical`
occurs, for decidability only). Every filed `file:line` locator lands on the declaration it names
(the Lean line is the extraction line minus the four header lines).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned libraries.
The report, under "Searches", has the details.
- *TorsionGridTransferMatrices I* (design #46539) owns the finite interface ℛ(𝒜), packs, localized
  matrices, the clauses (static) … (meet), and the record rings terms and cuts with the inverse lemma.
  This part proves that draws satisfy (loc), (ram) and (meet). It plans none of Part I's objects. Part
  I is the base.
- *TorsionGridTransferMatrices II* (design #46751) owns sizes, slots, the shape, atoms, the pole
  frame, frameEval, the packet evaluation matrices and EvalKit. This part takes them as (S0)–(S4),
  (E0)–(E3). It is a supplier.
- *TorsionGridTransferMatrices III* (design #46750) constructs right inverses with short entries. It
  plans no draw, no localization and no bridge. Neither part cites the other.
- *TorsionGridTransferMatrices V* (#45538) proves the term of WalkKit and assembles the kits. It cites
  this part (Consumers).
- *EllipticJetMatrixKits* (design #46540) restates the elliptic files `ShaFiniteness/Jets/*`: padding
  on a grid of the elliptic torus, clustering of cleared tests (its 2.3), integral interpolation, dials,
  records and tracks (its 3.4).
  - This part restates the abelian files, on ambient abelian varieties. Its padding (§2(b)) is a
    corollary of EJMK 2.3(a)(iii), applied coordinatewise. Its rank facts are EJMK 2.3(b). Its §3
    replaces the elliptic tracks on a dial by plates, spans and a Newton step (the filed "Difference"
    lines).
  - EJMK's brief lists this part as a consumer of 2.3(a)(iii), 2.3(b), 3.4(a), (f), (g). That is a
    supply edge in one direction.
- *ArcsAndDiscsOnAmbientAbelianVarietiesPartIV* (design #46522) owns admissibility, increments, axes
  and PathKit. Its brief lists this part as a consumer. *AbelianTorsorPointsPartVI* (design #45463)
  owns dynamical data, arenas, switches, Follows and Hit. Both are suppliers.
- *PreparationAtComplexPlaces I–II* (designs) own the localization predicate of the elliptic kit and
  the frames and tests of the complex places. This part uses Part I's localized matrices (Part I
  1.1(e)), not theirs.
- *On main and at the open heads.* `roadmaps grep` for the classes, draws, peak forms, padded labels,
  rings of records, plates, Newton steps, kernel and displacement ranks, and reproducing kernels found
  no owner. The hits are other objects: "padded labels" of TopologicalQuantumOrderAndSpectralStability,
  the Newton step of ManifoldOptimization, the (burst) rule of ArithmeticTensorProductFormulaPartIII,
  kernel ranks of isogenies (PELModuli).
- *Libraries.* Neither Mathlib nor Tau Ceti has draws, packs, array data, cutoffs by powers of linear
  forms, rows with (down), plates or spans. They have what the routes apply (Suppliers).

**What this roadmap owns.** The three filed layers, in the filed order, which the dependencies force:
§§2 and 3 each need §1 (draws and the classes) and neither needs the other. Each layer is named by
its mathematics.
1. *Draws and the three classes* (§1): the domain of level 2^l, good right inverses at scale j, draws
   with their column forms and packs, and the classes LocalizationKit, WalkKit and BridgeKit.
2. *Localization at the complex places* (§2):
   - peak forms (a), padding on (ℝ/ℤ)^n (b), array data, bursts and the cutoff (c);
   - two rank lemmas (d, with G1), localization on rows (e), slot and probe rows (f);
   - scales and samples (g), the array of the torsion grid (h), the two scales (i);
   - the term of LocalizationKit (j).
3. *Bridges at finite places* (§3):
   - rings of records of every order and the Newton step (a), plates (b);
   - families of points on a plate (c), frame evaluations on a plate (d);
   - nice pads and interpolation (e), spans with (ram) and (meet) (f);
   - the term of BridgeKit (g).

The filed "Manuscript" paragraphs after §2 and §3 become one closing subsection, "Relation to the
manuscript" (C2). The filed "Difference from the elliptic …" sentences of §2(b) and §3(f) stay, as
Relation lines.

**Not in this roadmap.**
- The finite interface, packs, the clauses of a solid family, terms and cuts (Part I).
- Sizes, slots, packets, the evaluation matrices and EvalKit (Part II).
- The construction of right inverses (Part III, not used).
- The term of WalkKit, the change of centre and the assembly of the nine kits (a later part).
- Dynamical data, arenas, switches, Follows and Hit (AbelianTorsorPointsPartVI). Admissibility,
  increments, axes and PathKit (ArcsAndDiscsOnAmbientAbelianVarietiesPartIV). The elliptic padding,
  rank facts, integral interpolation and inertia circles (EllipticJetMatrixKits). Cauchy's estimate
  (ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c)).
- The manuscript's route of §25.3 (Gram matrices of a reproducing kernel, singular values, a random
  mesh) and its lifts by formal étaleness (Theorem 24.12, Lemma 24.14). They are compared, not
  restated.

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id, as the family
    does: Layer 1 = 1.1 (§1); Layer 2 = 2.2 (§2); Layer 3 = 3.3 (§3).
  - The Conventions say once that "§k(x)(y)" is clause (x), item (y) of the section whose minor id is
    k, and carry a table from every filed §k(x) to its place. Clause letters and items stay as filed:
    §1(a)–(e); §2(a)(i)–(iii), (b)–(c), (d)(i)–(ii), (e)–(j); §3(a)–(b)(i)–(ii), (c)(i)–(iv), (d)–(e),
    (f) with (ram) and (meet), (g).
  - G1 is the new item 2.2(d)(iii).
  - The filed "Taken" paragraphs (from Part II: (S0)–(S4), (E0)–(E3); from AbelianTorsorPointsPartVI;
    from ArcsAndDiscsOnAmbientAbelianVarietiesPartIV) are Conventions paragraphs headed "Taken, not
    restated", never sections. Each item names its owner by the ids of C3.
  - Consumers cite filed ids, so none may move. Part V cites §1(a)–(d), §1(d)–(e), §2(d)(i), §2(j) and
    §3(g); the filing adds "the coefficient rule that ends §2(f)". Part I's brief names §§2(j), 3(g) in
    prose.
  - If a check refuses ids that are not contiguous, number 1.1, 2.1, 3.1 and give the table. If a
    section must be split, split it by clause and keep the letters: 2.2 into (a)–(d), (e)–(g) and
    (h)–(j); 3.3 into (a)–(b), (c)–(e) and (f)–(g).
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by a line. Printed pages equal
    page positions; running heads were read on pp. 542–546 and 548–552. The pages:
    - Lemma 24.11 "An integral inverse on a common germ" (p. 542);
    - Theorem 24.12 "Simultaneous paths" (p. 543); Lemma 24.13 "One polynomial for all parameter
      substitutions" (p. 544); Lemma 24.14 "The loss of rows at an unramified place" (p. 545);
    - Definition 25.3 "Coarse and formal tests" (pp. 546–547);
    - §25.2 "Bounding the evaluation matrices in a common frame" (p. 548), with (25.5) (p. 549);
    - §25.3 "Approximating jets at a complex place" (pp. 550–553), with (25.6) (p. 550), (25.7)
      (p. 551) and (25.8) (p. 552).
  - The filed "l.N" numbers are not locators. They match neither the printed pages nor the service's
    text of the PDF.
  - The filed comparisons were checked against the PDF and hold (report): Lemma 24.13 evaluates one
    polynomial at W_σ = v(h_σ)(1 + X); Lemma 24.14 uses T = X and T = X + p; the proof of Theorem 24.12
    lifts "by formal étaleness"; the proof of Lemma 24.14 lifts at zero without naming it; §25.3 uses
    Gram matrices, a reproducing kernel with Gaussian decay, small singular values bounded through the
    product formula, and a randomly translated mesh.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The filed
    `file:line` ranges are checked (report) but are not README locators.
- **C3. Owners of filed citations, cited and not restated.**

  | Filed | README citation |
  | --- | --- |
  | Part I Conventions, (T-a), §1(a)–(c), (e), (g), (h), (h)(ii)–(v) | TorsionGridTransferMatrices Conventions, (T-a), 1.1(a)–(c), (e), (g), (h), (h)(ii)–(v); the units of 3.3(a) also follow from its 1.1(i) (Part I's G1) |
  | Part II §1(a), (a)(2), (a)(5)–(7), (b), (c), (e); §2(a); §3(a), (c), (e), (g) | TorsionGridTransferMatricesPartII 1.1(a), (a)(2), (a)(5)–(7), 1.1(b), (c), (e); 1.2(a); 2.3(a), (c), (e), (g) |
  | ATP V §1, §1(a) | AbelianTorsorPointsPartV 1.1, 1.1(a) |
  | ATP VI §2(b)–(c), §3(a), §4(a)–(d), §5(a)–(d) | AbelianTorsorPointsPartVI 1.2(b)–(c), 1.3(a), 2.4(a)–(d), 2.5(a)–(d) |
  | ECTP §1(a) | EllipticCurveTorsorPoints 1.1(a) |
  | AAV III §3, §4, §4(e), §6, §6(c) | AmbientAbelianVarietiesPartIII 1.3, 1.4, 1.4(e), 2.6, 2.6(c) |
  | AAV IV §1, §2, §2(c), §§3–4, §3(d), §4(c), §4(d), §5, §6(c), §7(c) | AmbientAbelianVarietiesPartIV 1.1, 1.2, 1.2(c), 1.3–1.4, 1.3(d), 1.4(c), 1.4(d), 2.5, 2.6(c), 2.7(c) |
  | ADAAV §4(c), §§10–11 | ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c), 2.10–2.11 |
  | ADAAV II §1(e), §6, §8, §13, §14(c), §15(c) | ArcsAndDiscsOnAmbientAbelianVarietiesPartII 1.1(e), 1.6, 1.8, 3.13, 3.14(c), 3.15(c) |
  | ADAAV III §1(b), §2(e), §4(c) | ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 1.1(b), 1.2(e), 1.4(c) |
  | ADAAV IV §3(a)–(c), (g)(2), (g)(5), §4(b)–(d), §5(a)(3)–(5), §5(b), §5(c) | ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 3.3(a)–(c), 3.3(g)(2), (5), 3.4(b)–(d), 3.5(a)(3)–(5), 3.5(b), 3.5(c) |
  | SSA §8, §8(d)(3) | SmallSectionsOnAmbientAbelianVarieties 3.8, 3.8(d)(3) |
  | EJMK §3(a)(iii), §3(b), §4(a)(i)–(ii), §4(g) | EllipticJetMatrixKits 2.3(a)(iii), 2.3(b), 3.4(a)(i)–(ii), 3.4(g) |
  | "the fact cited at EJMK §4(f)" (|v(x)| < 1 gives |v(x)| ≤ 1/p at an unramified prime) | LocalDifferentsThroughEmbeddings 3.8(g), statement 3 (EJMK's C4(c); Tau Ceti `RingHom.norm_pow_localDegree`) |
  | "a pad extending w∘τ (as in §4(g) there)" | LocalDifferentsThroughEmbeddings 1.2(b) (EJMK's C4(b)) |
  | Cauchy's inequalities over ℂ, the filed main roadmap at §1.4 (a never-cite name) | Tau Ceti `HasFPowerSeriesOnBall.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_le` (`Analysis/Complex/PowerSeries/MultiIndex.lean`:209) and Mathlib `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` (`Analysis/Complex/Liouville.lean`:48), on a Known line only; the roadmap's name is written nowhere |
  | Cauchy's estimate at a finite pad, "RestrictedPowerSeries §7.1 with the addition (A1)" | ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c) on the *Needs* side; RestrictedPowerSeries 7.1 (one variable) and ADAAV's addition to RestrictedPowerSeries Layer 7 "series on an open polydisc", by title, on a Known line only |
  | Mathlib, rank–nullity | `LinearMap.finrank_range_add_finrank_ker` (`LinearAlgebra/FiniteDimensional/Lemmas.lean`:173) |

  - Pads, worlds, Amb and Arch K are Part I's Conventions, which cite LocalDifferentsThroughEmbeddings
    for them. This part keeps them through Part I and adds only 1.2(b) and 3.8(g) above.
  - Suppliers that are only board designs take the board's bare form on *Needs* lines and in the
    Dependencies paragraphs together, while they are not on main or in a content pull request:
    `Name 1.2; Name 1.3`, with the full name before each id. Prose keeps "§". No supplier of this part
    has an open roadmap pull request (job index of 2026-12-26). A Conventions bullet that describes
    this form must not contain the literal *Needs* marker followed by signed examples of board-only
    names.
- **C4. Classes and their terms.**
  - LocalizationKit, WalkKit and BridgeKit (1.1(d)) are classes of propositions over NNData, NNTheory,
    ArchTorusKit and PathKit, as `MX/Assembly/API.lean` declares them. X ranges over standard
    algebraic X with g(X) ≠ 0 (`NeZero X.g`).
  - Their terms are theorems whose types are the classes. Say "the term of the class", as
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIV's C6 does. They take exactly the Lean's class
    arguments:
    - `localizationKit` (2.2(j)): NNData, NNTheory, ArchTorusKit, PathKit, EvalKit;
    - `bridgeKit` (3.3(g)): NNData, NNTheory, PathKit, MetricKit, ArchTorusKit, SmoothKit, DiscKit.
  - The filed 1.1(e) says that a later part proves the term of WalkKit. Write it so, without a § id
    of Part V (C7).
  - The theorems 2.2(j) and 3.3(g) are stronger than the classes: 2.2(j) does not ask the cost
    clauses, and 3.3(g) asks neither F nor F ⊆ K. State them as filed; the classes follow.
  - PathKit, EvalKit and the classes of AmbientAbelianVarieties enter only through the facts
    displayed as taken, as filed. The class of AmbientAbelianVarietiesPartIV 2.6(a) is no argument.
- **C5. Choices.** No definition of this part is made by choice. Three inputs are chosen in the Lean:
  - *evalSlack.* `localizationKit` uses `evalSlack X`, which Part II defines by `Classical.epsilon`.
    Follow Part II's C5 and N2. State 2.2(j) for every slack s with GrowthProps(X, s): its room
    condition is bound(s) ≤ L, and (E3) is read with s. The term obtains s from EvalKit inside its
    proof; L ≥ bound(s) holds for all large A, by the first fact of large(X).
  - *arch(v).* config_v (2.2(h)) uses the chosen extension arch(v) of v ∈ Arch K. Follow
    AbelianTorsorPointsPartVI's C6: state 2.2(h)–(j) for every family arch(v) with arch(v)|_K = v.
  - *The torus data.* C_X and the maps t_e of ArchTorusKit are as AmbientAbelianVarietiesPartIV 2.6(c)
    fixes them; point_l, iso and lens are AbelianTorsorPointsPartVI 2.5(b)'s.
  - In 2.2(b) the label is "chosen as a function of the address" inside the proof of an existence
    statement. That is no definition.
- **C6. Statements as the Lean has them.**
  - A draw (1.1(c)) is a structure with data (the divisibility 2^l | D, m, n_j, R_j) and one property
    (R_j good for all large j), as `Draw` is.
  - The axes of 1.1(a) are axis_i for i < g (`Fin A.u.dim`).
  - "Meets the cost clauses" is the Lean's `SolCost` of the family of packs (Part I 1.1(g)); the
    conclusions are `TestLoc` with factor 1/2, `SolPath` and `SolBridge`.
  - The filed note in the Taken paragraph on the pole condition keeps its own sentence: |b_i|_e ≤ 1 at
    pads with slack_X(e) = 1 is a consequence, not a clause. Its route is TorsionGridTransferMatricesPartII
    2.3(e) (size_e(0) ≤ slack_X(e) under MetricKit, for X algebraic).
- **C7. Consumers only under Downstream consumers.** The supplier reader takes a roadmap named in a
  Scope sentence or on a *Needs* line of the README as a supplier.
  - So the README names Part V, TateShafarevichFinitenessPartII and TateShafarevichFiniteness only under
    Downstream consumers.
  - Part III is named only in the family paragraph, with no § id ("constructs right inverses; not
    used here").
  - Parts I and II are suppliers and are cited by id.
- **C8. One name per object.** One Notation table fixes each of these.
  - *full*: "l is full" (2^l = D, (S0)) against the ring full(K, e, Y) of 3.3(a). Rename the ring, for
    example "the ring of complete records rec(K, e, Y)".
  - *cut*: §2(e)'s "f is a cut of r away from s" against Part I's cut_k and cuts(K, e, Y, k), and the
    cuts of the length-category roadmaps. Rename it, for example "f screens r away from s".
  - *plate*: §3(b)'s plates against VerticalFluxReduction's plates. Use "record plate".
  - *span*: §3(f)'s Span(A, e, Y, o, z) against linear spans and AbelianTorsorPoints' spans at two
    frames. Use "bridge span".
  - *Room*: "A has room" (2.2(h)) against TateShafarevichFinitenessPartII's Room(S, u). Use "A has torus
    room".
  - *peak*: the peak form peak_x (2.2(a)) against the peak indices of AmbientAbelianVarietiesPartIII 1.3.
    Write "peak form" and "peak index".
  - *burst*: burst_N(s) against the (burst) rule of ArithmeticTensorProductFormulaPartIII. Write "peak
    burst".
  - *Fits*: "ξ fits x" (2.2(c)) against Part I's FitsPad and Part III's Fits. Rename it, for example
    "ξ hugs x".
  - *Rows, Scale, Sample*: row data on ι (2.2(e)) against rows of a matrix; Scale(…) against the scale
    j; samples against EllipticJetMatrixKits' padded decomposition of a sample. Write "row data",
    "the scale conditions Scale(…)", "array sample".
  - *good, nice*: a good right inverse (1.1(b)) against a good pad (3.3(g)) and good primes elsewhere.
    Always qualify.
  - *track*: the Lean lemma `track` of 3.3(g)'s route against Part I's tracks and EllipticJetMatrixKits'
    tracks of a dial. Keep the word out of the README's statements.
  - The filed letters with several uses (e, p, R, A, L) stay, with the filed table. A is both a
    dynamical datum and the constant 2000, as in Part II.
- **C9. The acceptance test.**
  - Draws, packs, ambient abelian varieties, arenas and the classes are in neither library (R2).
    `Suggested.lean` states, over Mathlib and Tau Ceti only, with no `set_option` and no sorry'd data,
    importing only the Mathlib modules it uses:
    - (1) 2.2(a)(iii) on vectors: for a finite type ι and nonzero v, v′ ∈ EuclideanSpace ℂ ι, with
      size = the largest |v_i|, wedge = the largest |v_i v′_k − v_k v′_i| and chord = wedge/(size·size′)
      defined locally, |⟨v′, v/‖v‖⟩|/‖v′‖ ≤ 1 − chord(v, v′)²/(8·(#ι + 1)). The design checks the
      encoding against AmbientAbelianVarietiesPartIII 1.3.
    - (2) 2.2(b), padding on `UnitAddTorus (Fin n)` (Mathlib `Topology/Instances/AddCircle/Real.lean`),
      whose distance is the largest coordinate distance.
    - (3) G1, the two rank lemmas over a field (`Matrix.rank`, `Module.finrank`).
    - (4) The coefficient rule of probe rows (2.2(f), last clause) for `MvPowerSeries (Unit ⊕ σ) ℂ`.
    - (5) 3.3(b): record plates in a commutative ℂ-algebra with an augmentation (a ℂ-algebra map to
      ℂ), the division rule, and the plate property of the ring of polynomial values at close centres,
      for K : Subfield ℂ and e : ℂ ≃+* ℂ_[q] (Mathlib `PadicComplex`).
  - It reuses no declaration name of the collection (`peak`, `gap`, `Padded`, `padding`, `ArrayData`,
    `burst`, `Fits`, `Cutoff`, `kernel_rank`, `approx`, `Rows`, `Cut`, `Scale`, `Sample`, `Room`,
    `config`, `Plate`, `Centers`, `Nodes`, `full`, `On`, `Nice`, `Span`, `Draw`, `GoodRI`, `terms`,
    `cuts`, `polys`, `slice`, the three classes, …).
- **C10. Statuses as filed** (definitions have no status).
  - 1.1(a), (b), (d) definitions; (c) T1 given (E1); (e) as at 2.2(j) and 3.3(g).
  - 2.2(a), (c)–(g) T1; (b) T1 given EllipticJetMatrixKits 2.3(a)(iii); (h) T1 given
    AbelianTorsorPointsPartV 1.1 and the datum as taken; (i) T1 given (S1)–(S4), AbelianTorsorPointsPartV
    1.1 and τ_F (Part I 1.1(e)); (j) T1 given (E0)–(E3) and the datum as taken.
  - 3.3(a) T1 given Part I 1.1(h); (b) T1; (c)–(g) T2.
  - G1 T1. The closing comparison has no status.
  - Triage recomputed the inequalities of the T1 routes of §2(a)–(c), (g)–(i) and the Newton step of
    §3(a) (report). It found no error.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status.
The exceptions are C5 (the slack, arch(v)) and G1, which stands beside the filed lemmas. The filed text
states the targets in full; they are not repeated here. Library locators are files and declarations
under `lean/OAI/NumberTheory/ShaAV/MX` at commit 25d68c0.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1(a)–(c) | §1(a)–(c) | paths of A, still, axes, dom_l; good right inverses at scale j; draws, column forms, packs; center_j(z) = E_z·R_j, center_j(0) = 1 for large j | defs; (c) T1 given (E1) | `Draw.lean` (`Path`, `still`, `axis`, `dom`, `GoodRI`, `Draw`, `col`, `pack`, `col_mem`, `center_eq_mul`, `identity`) |
| 1.1(d)–(e) | §1(d)–(e) | **headline**: LocalizationKit, WalkKit, BridgeKit; their terms | defs; as at 2.2(j), 3.3(g) | `Assembly/API.lean` (`LocalizationKit`, `WalkKit`, `BridgeKit`) |
| 2.2(a) | §2(a) | peak forms (i)–(iii) | T1 | `Loc/Hermitian.lean` (`peak`, `peakCoeff_le`, `peak_self_ge`, `peak_decay`), `Loc/Peaks.lean` (`peak_mem`) |
| 2.2(b) | §2(b) | padding on (ℝ/ℤ)^n for two families, any R > 0, #bad ≤ (ε/4)·#ι | T1 given EJMK 2.3(a)(iii) | `Loc/Padding.lean` (`gap`, `Padded`, `padding`) |
| 2.2(c) | §2(c) | array data, peak bursts, hugging arcs; the cutoff | T1 | `Loc/Peaks.lean` (`ArrayData`, `burst`, `Fits`, `Cutoff`), `Loc/Cutoff.lean` (`cutoff`) |
| 2.2(d) | §2(d), G1 | the kernel rank lemma and the approximation lemma; both over every field (iii) | T1 | `Loc/Rank.lean` (`kernel_rank`, `approx`) |
| 2.2(e)–(f) | §2(e)–(f) | row data, monotone weights, screening; localization on rows; slot and probe rows; the coefficient rule | T1 | `Loc/Packet.lean` (`Rows`, `Weights`, `Cut`, `localize`), `Loc/Rows.lean` (`slotRows`, `probeRows`, `probeRows_rev`, `coeff_probe_shift`) |
| 2.2(g) | §2(g) | the scale conditions, array samples, read; localization from two samples | T1 | `Loc/Criteria.lean` (`Scale`, `Sample`, `Sample.read`, `localize`) |
| 2.2(h)–(i) | §2(h)–(i) | torus room, config_v, the radius inequality, localization on the torsion grid; the stationary and moving scales | T1 | `Loc/Config.lean` (`tiny_le`, `Room`, `room`, `config`, `localized`), `Loc/Margins.lean` (`stationary`, `moving`) |
| 2.2(j) | §2(j) | **headline**: draws localize their tests with factor 1/2; the term of LocalizationKit | T1 | `Loc/Kit.lean` (`torSample`, `read_tor`, `pathSample`, `read_path`, `testLoc`, `localizationKit`) |
| 3.3(a)–(b) | §3(a)–(b) | the ring of complete records, its units, the Newton step; record plates, close centres and nodes, descent, packs of series | T1 | `Bridge/Newton.lean` (`full`, `full_unit`, `pi_aeval_mem`, `through_implicit`), `Bridge/Plate.lean` (`Plate`, `Centers`, `Nodes`, `Plate.div`, `Centers.plate`, `Nodes.plate`, `Centers.descend`, `packRing`, `Nodes.pack_plate`) |
| 3.3(c)–(d) | §3(c)–(d) | families of points on a plate (i)–(iv); frame evaluations on a plate | T2 | `Bridge/OnPlate.lean` (`On`, `On.map`, `On.of_aff`, `On.aff`, `On.const`, `On.add`, `Plate.iter_mem`), `Bridge/Frame.lean` (`On.column`) |
| 3.3(e)–(f) | §3(e)–(f) | nice pads, cofinitely many; interpolation; bridge spans with (ram) and (meet) | T2 | `Bridge/Interpolate.lean` (`Nice`, `cofinite_nice`, `den_peak`, `Nice.interpolate`), `Bridge/Spans.lean` (`Span`, `ram_span`, `meet_span`) |
| 3.3(g) | §3(g) | **headline**: good pads; records of draws along spans; the term of BridgeKit | T2 | `Bridge/Proof.lean` (`bridgeKit`, with the private steps `Good`, `cofinite_good`, `track`, `packet`, `bridge`, `all_bridges`) |

The closing subsection compares §2 with M2 §25.3 and §3 with M2 Lemmas 24.11, 24.13, 24.14 and
Theorem 24.12 (C2). It has no status.

**The headlines, precisely.**
- *The classes* (1.1(d), over NNData, NNTheory, ArchTorusKit, PathKit). A draw meets the cost clauses
  if its family of packs satisfies (static), (tor), (formal) and (growth) of Part I 1.1(g). For every
  standard algebraic X with g(X) ≥ 1:
  - LocalizationKit: for all large A, every l and every draw W of A at level l that meets the cost
    clauses, for all large j the pack W_j localizes its tests at scale j with factor 1/2 (Part I
    1.1(e));
  - WalkKit: under the same quantifiers, (W_j) satisfies (walk) and (overlap);
  - BridgeKit: for every number field F ∈ Amb over which X is defined, for all large A with F ⊆ K,
    every l and every such draw, (W_j) satisfies (ram) and (meet).
- *Localization* (2.2(j); NNData, NNTheory, ArchTorusKit, PathKit, EvalKit). Let X be standard and
  algebraic with g ≥ 1, s a slack with GrowthProps(X, s) (C5), and A a dynamical datum with torus room,
  bound(s) ≤ L and e(X) ≤ L, for any family arch(v) extending v. For every draw W of A at level l,
  for all large j, W_j localizes its tests at scale j with factor 1/2. Hence the term of
  LocalizationKit. Route as filed: the torsion test through 2.2(h) with slot rows when 2^l < D, the
  formal test through 2.2(h) with probe rows when 2^l = D, the scales of 2.2(i), and (E1)–(E3).
- *Bridges* (3.3(g); NNData, NNTheory, PathKit, MetricKit, ArchTorusKit, SmoothKit, DiscKit). A pad at
  q is good for X if it is nice for param(X) (3.3(e)) and the coefficients of the coordinates of every
  increment inc_l lie in its valuation ring. At all but finitely many primes every pad is good. Let W be
  a draw of A at level l, q a needed prime, e a good pad at q, I finite and a bridge span
  Span(A, e, Y, o, z). Then there are paths a_i, all equal to still if z is constant, such that for
  all large j the family i ↦ eval_j(z_i, a_i) records at e for the nodes Y. Hence, if every pad at
  every needed prime of A is good, (W_j) satisfies (ram) and (meet), and the term of BridgeKit follows.
  Route as filed: interpolation (3.3(e)) for p = param(X), the packet arcs on the pack of series
  (3.3(b)(ii), (c)), the frame evaluations (3.3(d)) with M = R_j and (avoid), then (ram) by
  3.3(f)(ram) with (follows), and (meet) by 3.3(f)(meet) at p.

### General statement beside the filed ones (principle 3)

- **G1. The two rank lemmas over every field** (new 2.2(d)(iii)).
  - (a) Let k be a field, ι finite, V a matrix over k on ι, E a finite-dimensional k-space, src, dst :
    E → k^ι linear, and r_j ∈ E with src(r_j) the j-th unit vector and dst(r_j) the j-th column of V.
    Then for every f : ι → E, #ι + rank[dst(f_j)_i − (V·src(f_j))_i]_(i,j) ≤ dim E.
  - (b) The filed (ii), with V, O and the f_j over a field F, a field homomorphism e : F → L into a
    normed field L, and G a matrix over L.
  - Route (T1): the filed routes. (a) uses only rank–nullity
    (`LinearMap.finrank_range_add_finrank_ker`). (b) uses subadditivity of rank, its invariance under a
    field homomorphism applied entrywise (Mathlib `Matrix.rank_map`, `LinearAlgebra/Matrix/Rank.lean`:339),
    the bound by a number of nonzero rows or columns (EllipticJetMatrixKits 2.3(b)), and the triangle
    inequality in L.
  - The filed (i) and (ii) are the case k = F = L = ℂ. They stay final targets as filed. Part V's
    rank bound applies the filed (i); it may cite (a).
  - The Lean (`kernel_rank`, `approx`) is over ℂ; its proofs use nothing of ℂ. Neither library has
    either statement (report).

No other filed statement is a special case of a more general one that the sources support:
- 2.2(a) uses only the coordinates of points; it holds on every projective set of
  AmbientAbelianVarietiesPartIII 1.3, and C9 (1) states it on vectors.
- 2.2(b) is stated for every set S, every n and every R > 0; 2.2(e)–(g) for every finite ι, every
  finite set of variables and every ring homomorphism e : ℂ → ℂ.
- 3.3(a)–(b) are stated for every K ∈ Amb and every augmented commutative ℂ-algebra; their units
  are the case of Part I's G1 (1.1(i)).
- 2.2(j) and 3.3(g) are already stronger than the classes (C4).
- The constants (A, B, C, the exponents of L and P in the scales, 10^8, 1/2) are the route's
  parameters, not restrictions of a theorem.

## Suppliers

**The base, on the board** (design #46539, not yet written): TorsionGridTransferMatrices Conventions,
(T-a), 1.1(a)–(c), (e), (g), (h), (h)(ii)–(v), and 1.1(i) for the units of 3.3(a). Its brief lists this
part as a consumer and imports nothing from it.

**On the board, designs not yet written** (bare form on *Needs* lines, C3):
- TorsionGridTransferMatricesPartII (#46751): 1.1(a), (a)(2), (a)(5)–(7), 1.1(b), (c), (e), 1.2(a),
  2.3(a), (c), (e), (g).
- AbelianTorsorPointsPartV (#45465): 1.1, 1.1(a). AbelianTorsorPointsPartVI (#45463): 1.2(b)–(c), 1.3(a),
  2.4(a)–(d), 2.5(a)–(d). EllipticCurveTorsorPoints (#43338): 1.1(a).
- AmbientAbelianVarietiesPartIII (#43370): 1.3, 1.4, 1.4(e), 2.6, 2.6(c).
  AmbientAbelianVarietiesPartIV (#43368): 1.1, 1.2, 1.2(c), 1.3, 1.3(d), 1.4, 1.4(c), 1.4(d), 2.5, 2.6(c),
  2.7(c).
- ArcsAndDiscsOnAmbientAbelianVarieties (#43380): 1.4(c), 2.10–2.11.
  ArcsAndDiscsOnAmbientAbelianVarietiesPartII (#43381): 1.1(e), 1.6, 1.8, 3.13, 3.14(c), 3.15(c).
  ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (#43382): 1.1(b), 1.2(e), 1.4(c).
  ArcsAndDiscsOnAmbientAbelianVarietiesPartIV (#46522): 3.3(a)–(c), 3.3(g)(2), (5), 3.4(b)–(d),
  3.5(a)(3)–(5), 3.5(b), and 3.5(c) in the class paragraph.
- SmallSectionsOnAmbientAbelianVarieties (#43379): 3.8, 3.8(d)(3).
- EllipticJetMatrixKits (#46540): 2.3(a)(iii), 2.3(b), 3.4(a)(i)–(ii), 3.4(g).
- LocalDifferentsThroughEmbeddings (#43302): 1.2(b), 3.8(g) statement 3 (with the Notation through
  Part I).

I read the cited clauses in the suppliers' briefs and filed texts; they state what the filing takes
(report). None of these cites this part as an input. EllipticJetMatrixKits, ArcsAndDiscsOnAmbientAbelianVarietiesPartIV
and Parts I–III list it as a consumer or say it is unrelated. So there is no cycle. Merge order: after
all of them, before Part V. None of the family is in `merge-order/ORDER.txt` yet.

**On main** (a Known line only; no *Needs* edge):
- RestrictedPowerSeries 7.1 (series on an open disc, one variable; Tau Ceti `PowerSeries.OnOpenDisc`).
  The several-variable ultrametric estimate is ADAAV's addition to its Layer 7 (C3).
- The filed second main roadmap (Cauchy over ℂ) is on the never-cite list and is replaced by library
  declarations (C3).

**Libraries** (present at the pins; report).
- Mathlib: `LinearMap.finrank_range_add_finrank_ker` (`LinearAlgebra/FiniteDimensional/Lemmas.lean`:173);
  `Matrix.rank` (`LinearAlgebra/Matrix/Rank.lean`:132), `Matrix.rank_map` (:339), `Matrix.rank_transpose`
  (:582); `Submodule.finrank_map_le` (`LinearAlgebra/Dimension/Constructions.lean`:405);
  `UnitAddCircle`, `UnitAddTorus` (`Topology/Instances/AddCircle/Real.lean`:51, 55); `EuclideanSpace`
  (`Analysis/InnerProductSpace/PiL2.lean`:113); `MvPowerSeries.coeff_mul`
  (`RingTheory/MvPowerSeries/Basic.lean`:218); `PadicComplex` (`NumberTheory/Padics/Complex.lean`:141).
- Tau Ceti: `RingHom.norm_pow_localDegree` (through LocalDifferentsThroughEmbeddings 3.8(g));
  `HasFPowerSeriesOnBall.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_le`
  (`Analysis/Complex/PowerSeries/MultiIndex.lean`:209), the Known line over ℂ (C3).
- Mathlib, also: `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`
  (`Analysis/Complex/Liouville.lean`:48), the one-variable Cauchy inequality.
- Searched and absent: G1 in any form; padding lemmas on tori; cutoffs by powers of linear forms; rows
  with a downward closure condition; plates; Newton iteration in subrings of products of truncated
  power series.

**Additions.** None. The filing writes none ("This part writes no addition to a roadmap of the tree"),
and none is needed: G1 is stated here.

## Consumers

Downstream consumers (C7):
- TorsionGridTransferMatricesPartV (#45538, open target).
  - Its (T-d) takes the paths, domains, draws, packs and the three classes (§1(a)–(d)) and the kernel
    rank lemma (§2(d)(i)).
  - Its §3 proves the term of WalkKit (its §3(c)). Its §5 installs the terms of LocalizationKit and
    BridgeKit (§§2(j), 3(g)) among the nine kits.
  - The filing adds the coefficient rule that ends §2(f).
- Part I's brief names §§2(j), 3(g) in prose, as the instances that give ℛ(𝒜) at large parameters
  through Part V.
- Through Part V: SwitchActivationAndDetectionPartV (#45543), TateShafarevichFinitenessPartII (#45545) and
  the family's end goal, TateShafarevichFiniteness (main, revised by PR #9248). Its 2.5(b) names the
  matrix theory among the class arguments of its (J), in prose.
- Library consumers of G1: rank counts by kernels in linear algebra over any field.

Not consumers: TorsionGridTransferMatricesPartIII (#45536), and Part II.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository
  openai/math at commit 25d68c0. Apache-2.0, recorded as `author-page`, certified. Locators (C2):
  Lemma 24.11 (p. 542), Theorem 24.12 (p. 543), Lemma 24.13 (p. 544), Lemma 24.14 (p. 545),
  Definition 25.3 (pp. 546–547), §25.2 (p. 548) with (25.5) (p. 549), §25.3 (pp. 550–553) with (25.6)–(25.8)
  (pp. 550–552). It is machine-written and not refereed, and is used for the closing comparison only.
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit
  25d68c0. Apache-2.0, recorded as `author-page`, certified, keyed by `ShaAV/MX/Assembly/API.lean`. The
  other 19 restated files were read at the same commit through the sources service. It is
  machine-written and unrefereed, read as text, and cited by file and declaration name. Nothing was
  built.
- Both are in `packages/TorsionGridTransferMatricesPartIV/sources.toml`, with the keys of the family's
  manifests. `sources check` reports 0 problems.
- No book or paper is needed. The known results the routes apply are at their homes:
  ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c) (Cauchy), EllipticJetMatrixKits 2.3(a)(iii), 2.3(b),
  3.4(a), LocalDifferentsThroughEmbeddings 3.8(g), Part I 1.1(h), and Mathlib. Nothing is in
  `needs-references.toml`.

## Risks

- **R1. Unwritten suppliers.**
  - Every section rests on board designs not yet written: Parts I–II, AbelianTorsorPointsPartV–VI,
    AmbientAbelianVarietiesPartIII–IV, ArcsAndDiscs I–IV, SmallSections, EllipticJetMatrixKits,
    LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints. If a design renumbers, follow its
    table (C3).
  - Part II's treatment of evalSlack (its C5, N2) and AbelianTorsorPointsPartVI's of arch(v) (its C6)
    fix how 2.2(h)–(j) read (C5). If either design changes its form, 2.2(j) follows it.
  - The section check will refuse signed citations of board-only suppliers. Use the bare form on *Needs*
    lines and in Dependencies together (C3).
- **R2. Thin acceptance test.** Ambient abelian varieties, dynamical data, arenas, draws, packs and the
  classes are in neither library. So the headlines and most of §§1–3 are not statable at the pins.
  Only C9's items are.
- **R3. Size.** §2 has ten clauses, with long numerical routes ((c), (g)–(i)), and §3's (c)–(g) are T2
  routes through the vocabulary of AmbientAbelianVarietiesPartIII–IV and ArcsAndDiscs II–IV. C1 allows a
  split by clause.
- **R4. Homonyms** (C8): full, cut, plate, span, Room, peak, burst, Fits, Rows, Scale, Sample, good,
  track, and the letters e, p, R, A, L.
- **R5. Unrefereed sources.** M2 and the library are machine-written. Triage checked the restated
  statements against the Lean, not the Lean against the mathematics. The inequalities of the T1 routes
  were recomputed (report).
- **R6. The home of Cauchy's estimate** (C3). The filed citation of RestrictedPowerSeries 7.1 is
  replaced. If ADAAV's addition to RestrictedPowerSeries Layer 7 lands with an id, the Known line may
  cite that id; the *Needs* side stays ADAAV 1.4(c).

### Notes for other designs

- **N1 (for TorsionGridTransferMatricesPartV).** Cite this part at 1.1(a)–(e), 2.2(d)(i), 2.2(f) and
  2.2(j), 3.3(g). Its kernel rank lemma may cite G1 (2.2(d)(iii)(a)). The term of WalkKit is yours; this
  part names it without a § id.
- **N2 (for TorsionGridTransferMatricesPartII).** This part takes 1.1(a), (a)(2), (a)(5)–(7), 1.1(b),
  (c), (e), 1.2(a), 2.3(a), (c), (e), (g) by filed id; keep them. It reads evalSlack as your N2 says.
- **N3 (for EllipticJetMatrixKits).** This part takes 2.3(a)(iii) at level 0 (the grid is all of the
  torus), 2.3(b) and 3.4(a)(i)–(ii), 3.4(g). Keep 2.3(a)(iii) stated for p : ι → G_d with d = 0 allowed,
  as the filing states it (its (i) asks d ≥ 1, its (iii) does not).
- **N4 (for TorsionGridTransferMatrices, Part I).** Its C1 records "Part IV cites §1(a), (b), (c), (e),
  (g), (h), (h)(ii)–(v) and §5". This part names §5 only in the family paragraph. The units of 3.3(a)
  may cite Part I's 1.1(i) (its G1).
