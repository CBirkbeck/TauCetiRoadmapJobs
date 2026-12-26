Verdict: part-ii
Name: TorsionGridTransferMatricesPartII
Base: TorsionGridTransferMatrices
Owner: none

# Transfer matrices on torsion grids, Part II: sizes, slots and layout of Taylor packets, the dimension bound, and evaluation matrices with their growth bounds and costs

This target was filed as board issue #45535. It is Part II of a five-part roadmap. Part I is the open
board design DESIGN-TorsionGridTransferMatrices (#46539), and Parts III–V are open targets
(#45536–#45538). The whole filed text is in `packages/TorsionGridTransferMatricesPartII/filed.md`,
and the design reads all of it. This brief records the verdict and binds the design to conventions
C1–C11, general statements G1–G2 and notes N1–N3. The report
(`reports/TARGET-TorsionGridTransferMatricesPartII.md`) records the searches and checks.

The most important items:
- **Verdict.** This is a Part II of TorsionGridTransferMatrices, as filed. It restates 28 files of
  the collection's Lean under `ShaAV/MX/`. No roadmap, open pull request or board package restates
  them.
  - It takes from Part I only definitions: joint height, series and sloped growth, shapes, and
    "fits the pad" (Part I 1.1(b)–(c)). Part I takes nothing from it.
  - Parts III–V consume it.
- **No merge.** No open target or design plans its objects. Several plan near objects in other
  settings, and are not merges:
  - the elliptic Taylor packets of EllipticJetMatrixKits I–II;
  - the packets at a good prime of AbelianTorsorPoints I;
  - the packet map of SmallSectionsOnAmbientAbelianVarietiesPartII §10 (its 3.10);
  - the pole condition and dynamical data of AbelianTorsorPointsPartVI 2.4, which this part takes.
- **C5 (choice).** The Lean defines `evalSlack` by `Classical.epsilon`, and `evalConst` and
  `axisSlope` through it.
  - Every statement of §3(g)–(k) is proved for every slack s with GrowthProps(X, s).
  - evalConst and axisSlope take the slack as an argument.
- **G1 (principle 3).** The Lean states §1 for a dynamical datum, but uses only its parameter u and
  dim(u) = g(X).
  - §1(a) holds for every parameter u of the abelian case.
  - §1(b), (c) and (e) hold for every pair (X, u) with g(X) = dim(u).
- **G2 (principle 3).** The iterate and scaling laws of §2(a) hold for every family of homogeneous
  polynomials of one degree k over any commutative ring. The filed law data are the case k = 4.
- **R1.** Every supplier except three main roadmaps cited as known results is a board design not yet
  written. The headline is not statable at the pins. Only the ordinary mathematics of C9 is.

## Scope

**Why `part-ii`.**
- The target restates one block of the collection's Lean development (OAI26lib, commit 25d68c0).
  All 28 restated files were read (report). Below `lean/OAI/NumberTheory/ShaAV/` they are:
  - §1: `MX/{Sizes, Dimension, Packing, Layout}`;
  - §2: `MX/{Cone, ConeInf}`, `MX/RI/Short`;
  - §3: `MX/Eval/{Defs, Basic, Formula, Affine, Packet, PacketBasic, Gauss, Budget, Bounded, Add,
    Iterate, Local, Kit, Proof, Arithmetic, LocalSum, RateSum, Slope, CostAux, Cost, Short}`.
- The 15 files cited and not restated were read as well:
  - `SF/Jets/FiniteAPI` ((T-a));
  - `MX/Setup`, `MX/Eval/Pole`, `SF/Jets/Arena`, `SF/Base`, `SF/Grid` ((T-b));
  - `MX/Path/{Kit, Adm, AdmArc, Axis, Arc, Rat, Inc, Curry}`, `Inf/ActGroup` ((T-c)).
- No file contains `sorry` or an axiom. Every filed declaration sits at its filed line, and every
  filed line range lies inside its file (report).
- The roadmap continues TorsionGridTransferMatrices (Part I) in one direction. It uses Part I's
  matrix vocabulary: joint height, series growth, sloped growth (1.1(b)), shapes and the pads
  Pad(g, j) (1.1(c)). Part I's brief lists this part among its consumers and imports nothing from it.
  Parts III–V build on both.
- The name is used nowhere. It is not on main or at any open head (`roadmaps overlaps` finds no
  such roadmap), and it is not in `merge-order/ORDER.txt`. On the board only this package, Part I's
  brief and ArcsAndDiscsOnAmbientAbelianVarietiesPartIV's brief name it.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned libraries
(report, "Searches").
- *Part I* (DESIGN-TorsionGridTransferMatrices) restates `ShaAV/SF/Jets/*`, `MX/Cut` and
  `MX/Bridge/Record`: the finite interface, padding, tables, clearing, the workshop and the kit. It
  defines what this part uses in (T-a) and nothing of §§1–3. It is the base.
- *Parts III–V* (#45536–#45538) plan right inverses, the word calculus and the separator; draws,
  localisation and bridges; the change of centre, the walk and the instances. Each takes from this
  part by filed id (Consumers). They are consumers.
- *EllipticJetMatrixKits I–II* (#46540, #46544) restate `ShaFiniteness/Jets/*`. Those are Taylor
  packets and transfers on the torsion grid of an elliptic theta model, from other files and on
  another object. The filing cites neither, and neither cites this part. No overlap.
- *AbelianTorsorPoints I* (#45433) restates `SAV/Taylor/{PacketKit, Frame, Good, …}`. Its packets are
  coefficient prescriptions at a good pad, and its frames are pairs (z, i) at a pad. Those are other
  objects with homonymous names (C8).
- *SmallSectionsOnAmbientAbelianVarietiesPartII* (#43398) has the packet map onto K^Index of a
  spanning set (its §10, id 3.10, `SAV/NN/Packet`). That is another object. Its 4.15(b) holds the instances
  of NNData and NNTheory, which this part cites in the class paragraph only.
- *SmallSectionsOnAmbientAbelianVarietiesPartIV* (#45442) has the sections pulled back by [n], with
  fees and small sections (`SAV/Seed/*`). These are other objects. Neither cites the other.
- *AbelianTorsorPointsPartVI* (#45463) restates `MX/Eval/Pole` and `MX/Setup`, the pole condition and
  dynamical data (its 2.4). Its 1.1(b) and 1.2(a) give the grid count and the Fekete level. It is a
  supplier ((T-b)).
- *ArcsAndDiscsOnAmbientAbelianVarietiesPartIV* (#46522) restates `MX/Path/*` (MXP), and this part
  takes its increments, axes, admissibility and PathKit ((T-c)). Its brief lists this part as a
  consumer of 1.1(c)(4), 2.2(a)–(e), 3.3(a), (g), 3.4(c)–(d), 3.5(a)(1), (4), (5), 3.5(b)–(c). It is
  a supplier.
- *On main and at the open heads.* No roadmap names Taylor packets, EvalKit, AtomBound, GrowthProps,
  frame evaluation or pole budgets in this sense. `pathEval` occurs only in
  TimeReversalOfMarkovChains (path maps of a Markov chain), and "pole budget" only in
  PainleveEquations (another object). TateShafarevichFiniteness (main, revised by PR #9248) names the
  family's top classes in prose and plans none of this.
- *Libraries.* Neither Mathlib nor Tau Ceti has ambient abelian varieties, law data, formal arcs at
  every world, Gauss bounds on polydiscs at every world, or any evaluation of forms in a frame
  pulled back by [2^l]. They have what the routes apply (Suppliers).

**What this roadmap owns.** The filed layers are Layer 1 (§§1–2) and Layer 2 (§3). The dependencies
force this order: §1(c) uses only Hilbert data, while §3 uses §2(a) and §2(b), and §3(j) uses §1's
matrix vocabulary through (T-a). The filed "Layer 3: the manuscript (§4)" is a comparison, not a
layer (C1). Each layer is named by its mathematics.
1. *Sizes and calculus* (Layer 1, §§1–2):
   - the sizes T, rate, t, J, H, defect, N, Idx and Slot at a level l and a precision j, with the
     bounds (1)–(8);
   - the counts of indices and slots, and the dimension bound dim forms_n(X) ≤ (1 + defect)·#Slot;
   - the packing lemma, and the layout of Idx in the pad Pad(g, j);
   - the calculus of dot, the duplication step, its iterates and the addition pair on vectors over
     a ℂ-algebra, with their values on R-points;
   - short numbers Short(K, S, a) and their cost calculus; G1, G2.
2. *Evaluation* (Layer 2, §3):
   - atoms, the frame frame_(b,l), frame evaluation and its laws, and the affine form;
   - Taylor packets and path packets, with the matrices staticEval, pathEval and atomEval;
   - bounds for series (Control, sharpening, reciprocal, ratio);
   - the base slack, pole budgets, the rate and the proximity;
   - peak bounds under sums, iterated doubling and frame evaluation;
   - **the evaluation class EvalKit and its term (headline)**;
   - rationality; sums over worlds; costs; integral and short packets.

**Headline.** §3(g) is the class EvalKit with its term, under NNData, NNTheory, MetricKit and
PathKit. It is stated precisely under Final targets.

**Imported by name and section, never restated** (ids of C3):
- the base: TorsionGridTransferMatrices 1.1(b), 1.1(c);
- LocalDifferentsThroughEmbeddings Notation, 2.3, 4.10, 4.11(b), 4.12, 4.12(c);
- AmbientAbelianVarieties 1.1, 2.6(a), 2.8(b); AmbientAbelianVarietiesPartII 5.4(b);
  AmbientAbelianVarietiesPartIII 1.1, 1.3, 1.4, 1.5(a), 2.6(a)–(e), 2.10(b)–(c);
  AmbientAbelianVarietiesPartIV 1.1, 1.2, 1.3(c);
- ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c), 2.11(c), 2.15(d); ArcsAndDiscsOnAmbientAbelianVarietiesPartII
  1.1, 1.6, 1.8(b)–(d), 1.9(c)–(d); ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 1.1(a)–(b), 1.2(e), 1.4(d);
  ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 1.1(c)(4), 2.2(a)–(e), 3.3(a), 3.3(g), 3.4(c)–(d),
  3.5(a)(1), (4), (5), 3.5(b);
- SmallSectionsOnAmbientAbelianVarieties 3.8, 3.8(d)(2), 3.8(d)(3);
- AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.1, 1.1(b), 1.2(a), 2.4(a)–(b);
  EllipticCurveTorsorPoints 1.1(a);
- on main, as known results: GlobalFields 3.1 and ArithmeticTensorPrices 2.1 (the product formula,
  applied through LocalDifferentsThroughEmbeddings 4.12(c)); HeightsRationalPointsAndObstructions
  0.19, 0.20, 0.25 (compared, with no identification).

The instances named in the filed class paragraph are cited there for the record, never on a *Needs:*
line. The term of EvalKit takes the classes, not their instances. They are:
- SmallSectionsOnAmbientAbelianVarietiesPartII 4.15(b);
- AmbientAbelianVarietiesPartIII 2.6(e); AmbientAbelianVarietiesPartIV 1.3(e);
- ArcsAndDiscsOnAmbientAbelianVarietiesPartII 4.19; ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 2.14(c);
  ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 3.5(c).

**Not in this roadmap.**
- These belong to Part I, the base: the finite interface, padding, tables, graded clearing,
  calibration, the workshop and the matrix kit.
- These belong to Parts III–V: right inverses of the evaluation matrices, the word calculus, the
  separator, draws, localisation, bridges, the change of centre, the walk and the instances.
- These belong to the suppliers: the pole condition and dynamical data (AbelianTorsorPointsPartVI
  2.4), the increments, axes, admissibility and PathKit (ArcsAndDiscsOnAmbientAbelianVarietiesPartIV),
  Hilbert data (SmallSectionsOnAmbientAbelianVarieties 3.8), and slacks, sizes, weights and heights
  (AmbientAbelianVarietiesPartIII).
- These are compared, not restated: the manuscript's clearing integer, the Minkowski argument and
  the common frame at level D (M2 Lemma 24.5 and §25.2).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does. Layer 1 = 1.1 (§1) and 1.2 (§2); Layer 2 = 2.3
    (§3).
  - The filed §4 is a closing subsection, "Relation to the manuscript", not a `### k.n` target. No
    layer is named after the manuscript.
  - Clause letters and the numbered items stay as filed: §1(a)(1)–(8), §3(a)(1)–(5), §3(d)(1)–(5),
    §3(f)(1)–(4), §3(i)(1)–(4), §3(j)(1)–(4), §3(k)(1)–(4), and the five fields of GrowthProps.
  - The Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n, and they
    carry a table from every filed §k(x) to its place.
  - G1 is the new clause 1.1(f). G2 is the new clause 1.2(c).
  - If a check refuses ids that are not contiguous, number 1.1, 1.2, 2.1 and give the table.
  - If 2.3 must be split, split it by clause and keep the letters: 2.3 into (a)–(c), (d)–(g) and
    (h)–(k).
  - Consumers cite filed ids, so no filed id or clause letter may move:
    - Part III cites §2(a), §2(b), §3(a), §3(a)(4)–(5), §3(c), §3(e), §3(g), §3(h), §3(k)(2),
      §3(k)(4);
    - Part IV cites §§1–3, §3(e), §3(g);
    - Part V cites §1, §1(a)(1)–(3), §1(c), §1(e), §2(b), §3(a), §3(c), §3(g)–(k), §3(h), §3(j)(1),
      §3(k)(2).
- **C2. Locators.**
  - M2 is OAI26TSF. It is cited by printed number and printed page, never by a line. Printed pages
    equal page positions; running heads were read on pp. 537, 540, 548 and 549. The pages:
    - Definition 24.1 "Taylor packet" (p. 536);
    - Lemma 24.3 "Surjectivity of evaluation on the torsion grid" (p. 537);
    - Definition 24.4 "Forward evaluations" (p. 538);
    - Lemma 24.5 "Clearing denominators in the evaluation matrices" (p. 539);
    - Lemma 24.7 "Denominators after truncation of a path" (p. 540, in §24.3);
    - §25.2 "Bounding the evaluation matrices in a common frame" (p. 548), with display (25.5)
      (p. 549).
  - The filed "l.N" numbers (l.25737 … l.26363) are not locators. They match neither the printed
    pages nor the service's text (report).
  - The filed comparison (§4) was checked against the PDF and holds (report): the index set, the
    counts m = d^(2g)·e·C(J − 1, g) and N = d^(2g)·e·J^g/g!, the one clearing integer of Lemma 24.5,
    and the orders J·L and (J + m)·L of (25.5).
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The filed
    `file:line` ranges were checked (report) but are not README locators.
- **C3. Supplier ids.** Cite each supplier at the ids its triage fixes. The family's rule is filed
  § = minor id.

  | Filed | README citation |
  | --- | --- |
  | Part I §1(b), §1(c) | TorsionGridTransferMatrices 1.1(b), 1.1(c) |
  | LDE Notation; §3; §10; §11(b); §12, §12(c) | LocalDifferentsThroughEmbeddings Notation, 2.3, 4.10, 4.11(b), 4.12, 4.12(c) |
  | AAV: forms_d, "defined over", "rational over", Algebraic; linear parameters | AmbientAbelianVarieties 1.1, 2.6(a); 2.8(b) |
  | AAV II §4(b) | AmbientAbelianVarietiesPartII 5.4(b) |
  | AAV III §1; §3; §4; §5(a); §6(a) laws (9), (10), §6(b)–(e); §10(b)–(c) | AmbientAbelianVarietiesPartIII 1.1, 1.3, 1.4, 1.5(a), 2.6(a)–(e), 2.10(b)–(c) |
  | AAV IV §1; §2, §2(a); §3(c); §3(e) | AmbientAbelianVarietiesPartIV 1.1, 1.2, 1.2(a), 1.3(c), 1.3(e) |
  | ADAAV §4(c); §11(c); §15(d) | ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c), 2.11(c), 2.15(d) |
  | ADAAV II §1, §1(e); §6; §8(b)–(d); §9(c)–(d); §19 | ArcsAndDiscsOnAmbientAbelianVarietiesPartII 1.1, 1.1(e), 1.6, 1.8(b)–(d), 1.9(c)–(d), 4.19 |
  | ADAAV III §1(a)–(b); §2(e); §4(d); §14(c) | ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 1.1(a)–(b), 1.2(e), 1.4(d), 2.14(c) |
  | ADAAV IV §1(c)(4); §2(a)–(e); §3(a), (g); §4(c), (d); §5(a)(1), (4), (5); §5(b); §5(c) | ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 1.1(c)(4), 2.2(a)–(e), 3.3(a), 3.3(g), 3.4(c)–(d), 3.5(a)(1), (4), (5), 3.5(b), 3.5(c) |
  | SSAAV §8, §8(a), §8(d)(2), §8(d)(3) | SmallSectionsOnAmbientAbelianVarieties 3.8, 3.8(a), 3.8(d)(2), 3.8(d)(3) |
  | SSAAV II §15(b) | SmallSectionsOnAmbientAbelianVarietiesPartII 4.15(b) |
  | ATP V §1 | AbelianTorsorPointsPartV 1.1 |
  | ATP VI §1, §1(b); §2(a); §4(a); §4(b) | AbelianTorsorPointsPartVI 1.1, 1.1(b), 1.2(a), 2.4(a), 2.4(b) |
  | ECTP §1(a) (A = 2000, B = 2·10^8) | EllipticCurveTorsorPoints 1.1(a) |
  | GlobalFields §3.1; ArithmeticTensorPrices §2.1; HRPO §§0.19, 0.20, 0.25 | as filed (main) |

  - The filed "Taken" paragraphs (T-a)–(T-c), with (P1)–(P3) and (Q1)–(Q4), are Conventions
    paragraphs, not sections. Each item names its owner by the ids above. (Q1)–(Q4) are hypotheses
    the statements take through PathKit, AdmKit and the cited clauses, never new axioms.
- **C4. Board-only suppliers.** Every supplier except the three main roadmaps is a board design, not
  on main or in a content pull request.
  - Follow the board's bare form on *Needs:* lines, as Part I's C4 does: `Name 1.2; Name 1.3`, with
    the full name before each id. Prose keeps "§".
  - Where the section check refuses a signed id of a board-only supplier, use name-only *Needs*
    with the ids in *Dependencies*.
- **C5. The chosen slack.**
  - The Lean defines `evalSlack X` as `Classical.epsilon (GrowthProps X)` (`Kit.lean`). It defines
    `evalConst X = rateConst X (evalSlack X) e` and `axisSlope X b l = evalSlope X b l (evalSlack X) 0`
    (`Slope.lean`).
  - The design proves every statement of §3(g)–(k) that names evalSlack for every slack s with
    GrowthProps(X, s). This is stronger, needs no choice, and the filing itself says that no
    statement uses more of evalSlack than GrowthProps.
  - Write evalConst(X, s) = rateConst(X, s, e(X)) and axisSlope(X, b, l, s) = evalSlope(X, b, l, s, 0).
  - Under EvalKit such an s exists for X standard and algebraic with g(X) ≠ 0.
  - The name evalSlack(X) may be kept for the consumers only as AmbientAbelianVarietiesPartIII C5
    keeps slack_X: an ε-definition, if the gate accepts it. Its forms are then the instances
    s = evalSlack(X). If the gate refuses it, the evaluation forms are the only ones (N2).
  - slack_X, weight_w, height, asum and param(X) are the suppliers' data, used as their triages fix
    them (AmbientAbelianVarietiesPartIII C5, LocalDifferentsThroughEmbeddings, SmallSectionsOnAmbientAbelianVarieties
    C10). This part defines no datum by choice.
- **C6. Classes.**
  - The term of §3(g) has exactly the class arguments NNData, NNTheory, MetricKit and PathKit.
    `SAV.MX.evalKit` is declared with `[NNTheory] [MetricKit] [PathKit]` over the section's
    `[NNData]`.
  - The term's lemma `Start.props` gives GrowthProps(X, s) for every standard algebraic X, also when
    g(X) = 0. State this stronger form, as filed. The class EvalKit keeps g(X) ≠ 0.
  - Each statement names exactly the classes it takes. The statements of §1(d), §2 and §3(a), (b),
    (d) take none. No statement takes a deep term as a hypothesis.
- **C7. Consumers only under Downstream consumers.** The supplier reader takes a roadmap named in a
  Scope sentence of the README as a supplier. So the README names Parts III–V, and through them the
  family's top, only under Downstream consumers. It never puts "supplier" on a line that names a
  consumer.
- **C8. One name per object.** One Notation table fixes each of the following.
  - *pad*: a pad at p (a field isomorphism ℂ → ℂ_p, LocalDifferentsThroughEmbeddings 2.3) and Pad(g, j)
    (an index array, Part I 1.1(c)), as filed.
  - *packet*: the Taylor packet of §3(c); Part I's packs; AbelianTorsorPoints I's packet class;
    SmallSectionsOnAmbientAbelianVarietiesPartII's packet map; EllipticJetMatrixKits' elliptic
    packets. Write "Taylor packet" and "path packet".
  - *frame*: frame_(b,l), a form of degree 4^l. Others use the word for a pair (z, i) at a pad
    (AbelianTorsorPoints I §4(b)) and for the frames of PreparationAtComplexPlacesPartII. Write "the
    pole frame".
  - *budget*: a pole budget D of b at (y, w) (§3(e)). Others use the word for Budget(S, w, C) of a
    square system (ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §9) and for the budgets of fields
    (AbelianTorsorPointsPartV §4). Always write "pole budget".
  - *rate*: rate(l) of §1(a) against evalRate(s, l, w, D) of §3(e).
  - *slack*: slack functions (AmbientAbelianVarietiesPartIII 1.1), slack(X) ∈ ℕ (NNData), slack_X,
    the base slack B_X and the evaluation slacks of C5.
  - *weight*: the weights wt of NNData against weight_w (AmbientAbelianVarietiesPartIII 2.6(b)).
  - *step*: the duplication step of §2(a) against Part I's Step of a pack and StepV
    (PreparationAtComplexPlaces 1.1(g)). Write "the duplication step".
  - *cost*: the cost a of Short(K, S, a) against joint height ("joint height at most c", the Lean's
    `Raw.Cost`). Keep the filing's words.
  - The letters with two uses (T, t, J, N, D, A, g) as filed.
- **C9. The acceptance test.**
  - The headline is not statable at the pins (R2). Ambient abelian varieties, law data, formal
    arcs, worlds with Gauss bounds, NNData, MetricKit and PathKit are in neither library.
  - `Suggested.lean` states, over Mathlib and Tau Ceti only, with no `set_option` and no sorry'd
    data, importing only the Mathlib modules it uses:
    - (1) §1(d): for a finite type I, q : I → ℕ and j, c ∈ ℕ with 0 < c and #I ≤ j·c, an
      embedding I ↪ Fin c × Fin j satisfying (i) and (ii) whenever every level set of q has at most
      c/2 elements;
    - (2) G2 (a)–(c), the iterate and scaling laws for a family of homogeneous polynomials of
      degree k, with Mathlib `MvPolynomial.IsHomogeneous.eval_smul` as the one-step case;
    - (3) §2(b) for a subfield K of ℂ: Short(K, S, a), with the finite worlds read as ring
      isomorphisms e : ℂ ≃+* ℂ_[p] (Mathlib `PadicComplex`) and the archimedean world as the usual
      absolute value; and its rules mono, zero, one, neg, mul, pow, add, sub and both sum rules.
  - It may add G1's sizes (1)–(8), stated for real parameters τ, P with the inequalities of (T-b),
    if they read cleanly.
  - It reuses no declaration name of the collection (`pack`, `fitsPad`, `Short`, `step`, `iter`,
    `Atom`, `frameEval`, `EvalKit`, …).
- **C10. Statuses as filed.**
  - Definitions have no status.
  - §1(a): definitions, with (1)–(8) T1. §1(b)–(e) T1.
  - §2: definitions; T1.
  - §3: definitions. (a)–(e), (f)(1) and (h)–(k) T1; (f)(2)–(4) T2; the term of (g) T2, given NNData,
    NNTheory, MetricKit and PathKit.
  - G1 and G2 are T1.
  - Triage re-derived the T1 inequalities of §1(a)–(e), the exponent of §3(f)(4), the exponents of the
    route of §3(g) and the inequalities of §3(i)(1)–(2). It found no error (report).
- **C11. The matrix vocabulary of the base.** (T-a) applies Part I's joint height, series growth and
  sloped growth to matrices on arbitrary index sets: rows I × Idx(wt, N), I any set, and any column
  set κ. The Lean's `Cost`, `SeriesCost` and `SlopedCost` (`SF/Jets/FiniteAPI.lean`) assume no
  finiteness. This part relies on Part I stating them so (N1).

## Final targets

Each filed statement is a final target at the filed generality, with the filed hypotheses and status
(C10). The exceptions are C5's slack argument and the general statements G1–G2, which stand beside
the filed ones. The filed text states the targets in full, and they are not repeated here. Library
locators are files and declarations under `lean/OAI/NumberTheory/ShaAV/` at commit 25d68c0.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a) | T, rate, t, J, H, defect, N, Idx, Slot; full and coarse levels; (1)–(8) | defs; T1 | `MX/Sizes.lean` (`level_bound`, `T_bounds`, `rate_bounds`, `defect_bounds`, `t_all`, `t_bounds`, `H_le`, `J_le`, `H_ge`, `J_bounds`, `N_le`, `N_bounds`, `dF_lt`) |
| T2 | §1(b)–(c) | #Idx = e·C(H − 1 + g, g), #Slot = (4^l)^g·#Idx, eventual bounds; dim forms_n ≤ (1 + defect)·#Slot | T1 | `MX/Dimension.lean` (`card_idx`, `card_slot`, `card_idx_bound`, `card_slot_bound`, `dimension_bound`) |
| T3 | §1(d) | packing: an injection into {0, …, c − 1} × {0, …, j − 1} with monotone pages; fitting the pad | T1 | `MX/Packing.lean` (`pack`, `pack_copies`, `fitsPad`) |
| T4 | §1(e) | the shape of (l, j) and its layout in Pad(g, j) with density 1 − ε, fek: 2^l = d_F | T1 | `MX/Layout.lean` (`shape`, `shape_edge_eq`, `fit`) |
| T5 | §2(a) | dot, step, iter, pair; their laws, and values on R-points | defs; T1 | `MX/Cone.lean`, `MX/ConeInf.lean` (`iter_smul`, `pair_smul`, `step_coord`, `pair_coord`, `iter_coord`) |
| T6 | §2(b) | Short(K, S, a) and its eleven rules | defs; T1 | `MX/RI/Short.lean` (`Short`, `mul`, `pow`, `prod`, `add`, `sum'`, `sum`) |
| T7 | §3(a)–(b) | atoms, frame, frameEval and its laws (1)–(5); transition, affinePole, the affine formula | defs; T1 | `MX/Eval/{Defs, Basic, Formula, Affine}.lean` (`frameEval_map`, `frameEval_atom`, `frameEval_affine`, `transition_succ`) |
| T8 | §3(c) | packetPoint, pathPoint, packet, pathPacket, staticEval, pathEval, atomEval and their laws | defs; T1 | `MX/Eval/{Packet, PacketBasic}.lean`, `Arithmetic.lean` (`nsmul_packetPoint`) |
| T9 | §3(d)–(e) | homogeneous bound, Control, sharpen, reciprocal, ratio; B_X, pole budgets, evalRate, prox, (P3) | defs; T1 | `MX/Eval/Gauss.lean`, `Budget.lean` (`Pole.bound_base`, `Pole.budget_proximity`) |
| T10 | §3(f) | Enough, PeakBound; coordinates, sums, iterated doubling, frame evaluation | (1) T1; (2)–(4) T2 | `MX/Eval/Bounded.lean` (`of_coord`), `Add.lean` (`add`), `Iterate.lean` (`iterate`), `Local.lean` (`frame_atom`) |
| T11 | §3(g) | **headline**: AtomBound, GrowthProps, EvalKit and its term | defs; T2 | `MX/Eval/Kit.lean`, `Proof.lean` (`Start.props`, `evalKit`) |
| T12 | §3(h) | conjugation and rationality of frames, atoms, frameEval, packets and pathEval | T1 | `MX/Eval/Arithmetic.lean` |
| T13 | §3(i) | mass, rateConst, the local sum over atoms, the asum of the rate, evalSlope, evalConst, axisSlope; the entry bound | defs; T1 | `MX/Eval/{LocalSum, RateSum, Slope}.lean` (`atom_sum_le`, `evalRate_asum`, `Pole.slope_bound`) |
| T14 | §3(j) | cost of short matrices; BothCosts; costs of pathEval; static, axis and path costs | defs; T1 | `MX/Eval/{CostAux, Cost}.lean` (`cost_of_short`, `bothCosts_of_bound`, `Pole.costs`, `Pole.cost_static`, `Pole.cost_axis`, `Pole.cost_path`) |
| T15 | §3(k) | integral and short packets | T1 | `MX/Eval/Short.lean` (`Pole.packet_bound`, `Pole.integral_atomEval`, `Pole.short`, `Pole.short_packet`) |
| T16 | G1 | §1 for every abelian parameter u with dim(u) = g(X) | T1 | (the same files; the Lean uses only `A.u` and `A.dim`) |
| T17 | G2 | iterates of homogeneous polynomial maps of degree k | T1 | (`MX/Cone.lean` is its case k = 4) |

The closing section (filed §4) is the comparison with M2 (C2). It has no status.

**The headline, precisely** (T11, filed §3(g)). The setting is NNData, with X standard, e = e(X),
p = param(X), and B_X the base slack of §3(e).
- *AtomBound(X, s, t)*, for a slack s and an arc t in one variable, says the following. Take any
  K ∈ Amb, any pole vector b over K (AbelianTorsorPointsPartVI 2.4(a)), any l, m, n, any x ∈ X, any
  world w, any pole budget D of b at (2^l·x, w), any atom a of type (l, m, n), and any exponents d
  (in T) and k (in the variable of t). Then
  |coeff_k coeff_d pathPacket(b, l, m + n, lift(x) + t, atom a)|_w ≤ (s(w)^(l+1)·D)^(4^l·m + n + |d| + |k|).
- *GrowthProps(X, s)* is the conjunction of five fields:
  - (le) B_X ≤ s;
  - (atom) AtomBound(X, s, t) for t = 0 and for every axis arc t = axis_a;
  - (adm) for every arc t in one variable with base 0 that is admissible over some K ∈ Amb, there is
    a slack s′ ≥ s with AtomBound(X, s′, t);
  - (packet) Gauss_w(r, aff_i(packetPoint(l, x))_j, loss2) with all radii r = (s(w)^(l+1))⁻¹, for
    all l, x, w, every peak i of x at w and every j;
  - (path) the same bound for aff_i(pathPoint(l, lift(x) + t))_j, for t = 0 and for t = axis_a.
- *EvalKit* (over NNData) has one field: every X that is standard and algebraic with g(X) ≠ 0 has a
  slack s with GrowthProps(X, s).
- *Theorem.* Under NNData, NNTheory, MetricKit and PathKit, every standard algebraic X, also with
  g(X) = 0, has a slack s with GrowthProps(X, s). Hence EvalKit holds. Lean `SAV.MX.evalKit` and
  `Start.props` (`MX/Eval/Proof.lean`). Status T2.
- *Route* (as filed, exponents recomputed by triage):
  - start: s_0 from `enough_exists`, and c of (Q3), the slack of ArcsAndDiscsOnAmbientAbelianVarietiesPartIV
    3.5(a)(5);
  - axes: c′ of (Q4) for the axis arcs, admissible by 3.5(b);
  - the peak bounds s^(l+7), s^(l+35) and s^(l+63), from §3(f)(1)–(2);
  - Q = s(w)^(100(l+1))·D in §3(f)(4), since 29l + 69 ≤ 100(l + 1);
  - Cauchy's estimate (ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c)), giving GrowthProps(X, s^100).

### General statements beside the filed ones (principle 3)

- **G1. Sizes for every abelian parameter** (new clause 1.1(f)).
  - Let u be a parameter of the abelian case (AbelianTorsorPointsPartV 1.1). The sizes T(l), rate(l),
    t(l, j), J(l, j), H(l, j) and defect(l), with full and coarse levels relative to D(u), depend on u
    alone. The bounds (1)–(8) of §1(a) hold for every such u, with d_F = d_F(u)
    (AbelianTorsorPointsPartVI 1.2(a)).
  - Let X be an ambient abelian variety with g(X) = dim(u) under NNData. Then N, Idx and Slot, and
    §1(b), (c) and (e), hold for the pair (X, u). "Eventually" depends on u, l, e(X), slack(X), and on
    ε in (e).
  - The route is the filed one. It uses only the facts of (T-b) about u.
  - The filed statements, for a dynamical datum Δ (AbelianTorsorPointsPartVI 2.4(b)), are the case u =
    the parameter of Δ. The Lean (`MX/Sizes.lean`, `Dimension.lean`, `Layout.lean`) takes
    `A : DynData X` and uses only `A.u` and `A.dim`.
- **G2. Iterates of homogeneous polynomial maps** (new clause 1.2(c)). Let A be a commutative ring,
  ι a finite type, k ∈ ℕ, and P = (P_i)_(i∈ι) a family in A[x_ι], each P_i homogeneous of degree k.
  For a commutative A-algebra R and u ∈ R^ι, put step_P(u)_i = P_i(u) and iter_l = step_P^l.
  - (a) iter_(a+b) = iter_a∘iter_b, and iter_l commutes with every A-algebra map R → R′.
  - (b) iter_l(r·u) = r^(k^l)·iter_l(u) for r ∈ R. If k ≥ 1, iter_l(0) = 0.
  - (c) For Q ∈ A[x_(ι×ι)] homogeneous of degree k′, Q evaluated at the products (r·u_a)(r′·v_b)
    equals (r·r′)^(k′) times Q evaluated at the products u_a·v_b.
  - Route: Mathlib `MvPolynomial.IsHomogeneous.eval_smul` (`RingTheory/MvPolynomial/Homogeneous.lean`)
    for one step, then induction on l; algebra maps commute with `aeval`.
  - The filed §2(a) is A = ℂ, P = (M_(2,i))_i with k = 4 (AmbientAbelianVarietiesPartII 5.4(b)),
    Q = A_(i,j) with k′ = 2. It stays a final target as filed.

No other filed statement is a special case of a more general statement the sources support:
- §1(d) is stated for every finite set and every q : I → ℕ.
- §2(b) is stated for every subfield K of ℂ and every set S of primes.
- §3(d) holds at every world, for series in any finite set of variables.
- §3(j)(1)–(2) hold for matrices on any index sets.
- The constants (A, B, 200A, 2000A, 190A, 100, 90, 20g, the exponents 7, 28, 35, 63, 100) are the
  route's parameters, not restrictions of a theorem.
- The class EvalKit's g(X) ≠ 0 is a field restriction of the class. The term's lemma is stated
  without it (C6).

## Suppliers

**The base, on the board** (design #46539, not yet written): TorsionGridTransferMatrices 1.1(b)
(joint height, series growth, sloped growth) and 1.1(c) (shapes, fits the pad, Pad(g, j)). Its brief
lists this part as a consumer and imports nothing from it.

**On the board, designs not yet written** (bare form on *Needs:* lines, C4):
- LocalDifferentsThroughEmbeddings (#43302): Notation, 2.3, 4.10, 4.11(b), 4.12, 4.12(c).
- AmbientAbelianVarieties (#43359): 1.1, 2.6(a), 2.8(b). AmbientAbelianVarietiesPartII (#43358): 5.4(b).
  AmbientAbelianVarietiesPartIII (#43370): 1.1, 1.3, 1.4, 1.5(a), 2.6(a)–(e), 2.10(b)–(c).
  AmbientAbelianVarietiesPartIV (#43368): 1.1, 1.2, 1.2(a), 1.3(c), and 1.3(e) in the class paragraph.
- ArcsAndDiscsOnAmbientAbelianVarieties (#43380): 1.4(c), 2.11(c), 2.15(d).
  ArcsAndDiscsOnAmbientAbelianVarietiesPartII (#43381): 1.1, 1.1(e), 1.6, 1.8(b)–(d), 1.9(c)–(d), and
  4.19 in the class paragraph. ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (#43382): 1.1(a)–(b), 1.2(e),
  1.4(d), and 2.14(c) in the class paragraph. ArcsAndDiscsOnAmbientAbelianVarietiesPartIV (#46522):
  1.1(c)(4), 2.2(a)–(e), 3.3(a), 3.3(g), 3.4(c)–(d), 3.5(a)(1), (4), (5), 3.5(b), and 3.5(c) in the
  class paragraph.
- SmallSectionsOnAmbientAbelianVarieties (#43379): 3.8, 3.8(a), 3.8(d)(2), 3.8(d)(3).
  SmallSectionsOnAmbientAbelianVarietiesPartII (#43398): 4.15(b), in the class paragraph.
- AbelianTorsorPointsPartV (#45465): 1.1. AbelianTorsorPointsPartVI (#45463): 1.1, 1.1(b), 1.2(a),
  2.4(a)–(b). EllipticCurveTorsorPoints (#43338): 1.1(a).

I read the cited clauses in the suppliers' filed texts. They state what the filing takes (report).
Examples:
- ArcsAndDiscsOnAmbientAbelianVarieties §15(d) is #Idx(ω_(z,e), em − 1) = e·C(m − 1 + g, g) for
  m > 0, also on {0, …, g − 1} with weight 1 at the last index.
- SmallSectionsOnAmbientAbelianVarieties §8(d)(2) is the upper Hilbert bound, and §8(d)(3) makes
  param(X) defined over F.
- ArcsAndDiscsOnAmbientAbelianVarietiesPartIV §5(a)(1), (4), (5) and §5(b) are (Q1)–(Q3) and the
  axes.
- ArcsAndDiscsOnAmbientAbelianVarietiesPartII §8(d) gives ν_(mn)(p) = ν_m(np)·ν_n(p)^(m²).
- AbelianTorsorPointsPartV §1 and EllipticCurveTorsorPoints §1(a) give the scales of (T-b).

None of these suppliers cites this part as an input. I searched every board filing and brief, and
the issue texts of SwitchActivationAndDetection I–VI and TateShafarevichFinitenessPartII. Only Part
I and ArcsAndDiscsOnAmbientAbelianVarietiesPartIV name it, both as a consumer. So there is no cycle.
- Merge order: after all of them and after the base, before Parts III–V. None of the family is in
  `merge-order/ORDER.txt` yet. Only EllipticCurveEnvironments, an indirect supplier, is.

**On main** (cited as known results, not *Needs* of a statement):
- GlobalFields 3.1 (the product formula);
- ArithmeticTensorPrices 2.1 (its logarithmic form), applied as LocalDifferentsThroughEmbeddings
  4.12(c);
- HeightsRationalPointsAndObstructions 0.19, 0.20, 0.25 (Néron–Tate heights, positivity, quartic
  duplication), compared with AmbientAbelianVarietiesPartIII's height and the law data, with no
  identification.

**Libraries** (all present at the pins, report).
- Mathlib:
  - power series: `MvPowerSeries.rename` (`RingTheory/MvPowerSeries/Rename.lean`:114),
    `MvPowerSeries.subst` (`RingTheory/MvPowerSeries/Substitution.lean`:217) with
    `MvPowerSeries.HasSubst.sumElim` (:139), the inverse over a field
    (`RingTheory/MvPowerSeries/Inverse.lean`: `Inv` instance :192, `MvPowerSeries.mul_inv_cancel`
    :235, `MvPowerSeries.mul_inv_rev` :254, `MvPowerSeries.inv_pow` :274),
    `MvPowerSeries.isUnit_iff_constantCoeff` (:135);
  - polynomials: `MvPolynomial.IsHomogeneous.eval_smul`
    (`RingTheory/MvPolynomial/Homogeneous.lean`:345), for §2(a) and G2;
  - binomials: `Nat.choose_le_pow_div` (`Data/Nat/Choose/Bounds.lean`:37),
    `Nat.choose_add_le_add_one_pow` (:63), `Nat.ascFactorial_eq_factorial_mul_choose`
    (`Data/Nat/Choose/Basic.lean`:260), `Nat.add_one_mul_choose_eq` (:133), `Nat.choose_le_choose`
    (:353), `Nat.pow_succ_le_ascFactorial` (`Data/Nat/Factorial/Basic.lean`:278);
  - analysis: `Real.add_one_le_exp` (`Analysis/Complex/Exponential.lean`:659),
    `Real.tendsto_exp_div_pow_atTop` (`Analysis/SpecialFunctions/Exp.lean`:260);
  - `PadicComplex`, for C9 (3).
- Compared, not used: Mathlib's `MvPowerSeries.gaussNorm` (`RingTheory/MvPowerSeries/GaussNorm.lean`)
  is a supremum of weighted coefficients. Gauss_w of AmbientAbelianVarietiesPartIV 1.1 is a supremum
  of values on a polydisc. The two agree at finite worlds (ArcsAndDiscsOnAmbientAbelianVarietiesPartIII
  §2(a)), not at archimedean ones.
- Searched and absent:
  - the iterate law of G2 for a family of homogeneous polynomials (Mathlib has the one-step
    scaling only);
  - the packing lemma of §1(d) under any name;
  - an identification of ℂ⟦σ ⊔ τ⟧ with ℂ⟦σ⟧⟦τ⟧ for multivariate power series (Mathlib has
    `HasSubst.sumElim` and `uncurry` for substitutions, not the curried ring). The currying is
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 2.2(d)–(e), cited.

**Additions.** None. The filing writes none, and none is needed: every cited fact is stated where it
is cited.

## Consumers

Downstream consumers (C7):
- TorsionGridTransferMatricesPartIII (#45536). It cites §2(a) (the cone calculus, as its (H2)), §2(b)
  (short elements, (H1)), §3(a), (a)(4)–(5) and (c) (evaluation packets, (H3), (E1)), §3(e) ((P3)),
  §3(g), §3(h) ((E4)), and §3(k)(2) and (4) ((E2)–(E3)), with evalSlack (N2).
- TorsionGridTransferMatricesPartIV (#45537). It cites §§1–3 (sizes (S0), the cone calculus, atoms,
  frames and frameEval, the evaluation matrices), §3(e) and §3(g) (EvalKit and evalSlack, with
  bound(evalSlack(X)) ≤ L in its "room").
- TorsionGridTransferMatricesPartV (#45538). It cites §1, §1(a)(1)–(3), (c), (e), §2(b), §3(a),
  (c), (g)–(k), (h), §3(j)(1) and §3(k)(2), with evalConst and evalSlack (N2), and Part II §3(g) among
  the kits of its assembly.
- Through Part V: SwitchActivationAndDetectionPartV (#45543) and TateShafarevichFinitenessPartII
  (#45545), and the family's end goal, TateShafarevichFiniteness (main, revised by PR #9248).

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. It is in the authors'
  repository openai/math at commit 25d68c0, under Apache-2.0, recorded as `author-page`,
  certified.
  - Locators (C2): Definition 24.1 (p. 536), Lemma 24.3 (p. 537), Definition 24.4 (p. 538),
    Lemma 24.5 (p. 539), Lemma 24.7 (p. 540), §25.2 (p. 548) and (25.5) (p. 549).
  - It is machine-written and not refereed, and is used for the closing comparison only.
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit
  25d68c0, under Apache-2.0, recorded as `author-page`, certified.
  - The key is `ShaAV/MX/Eval/Proof.lean`. The other 42 files named in Scope were read at the same
    commit.
  - It is machine-written and unrefereed. It is read as text and cited by file and declaration name.
    Nothing was built.
- Both are in `packages/TorsionGridTransferMatricesPartII/sources.toml`, with the keys of the
  family's manifests (TorsionGridTransferMatrices, PreparationAtComplexPlaces).
- No book or paper is needed. The known results the routes apply are at their homes on main
  (GlobalFields 3.1, ArithmeticTensorPrices 2.1, HeightsRationalPointsAndObstructions 0.19, 0.20,
  0.25), with the suppliers, or in Mathlib. Nothing is in `needs-references.toml`.

## Risks

- **R1. Unwritten suppliers.**
  - Every section rests on board designs not yet written: the base, LDE, AAV I–IV, ADAAV I–IV,
    SSAAV I–II, ATP V–VI and ECTP. Their ids follow their triages (C3). If a design renumbers,
    follow its table.
  - The section check may refuse ids of board-only suppliers. Use the bare form, or name-only
    *Needs* with ids in *Dependencies* (C4). Placement in the merge order is the intake's work.
- **R2. Thin acceptance test.** Ambient abelian varieties, law data, formal arcs, worlds with Gauss
  bounds and the classes are in neither library. So the headline and §1(a)–(c), (e), §3 are not
  statable at the pins. Only the ordinary mathematics of C9 is.
- **R3. Size.** §3 has eleven clauses, (f)(2)–(4) and the term are T2, and (a)–(k) use almost the whole
  vocabulary of AAV III–IV and ADAAV II–IV. C1 allows a split of 2.3 by clause.
- **R4. Data chosen by the Lean.** evalSlack, slack_X, weight_w, asum and the data of NNData are
  choices or class data. C5 removes this part's own choice. The others follow their suppliers'
  conventions, and the consumers' readings (N2) must match.
- **R5. Homonyms** (C8): pad, packet, frame, budget, rate, slack, weight, step, cost, and the letters
  T, t, J, N, D, A, g.
- **R6. Unrefereed sources.** M2 and the library are machine-written. Triage checked the restated
  statements against the Lean, not the Lean against the mathematics. The inequalities of the filed T1
  routes and the exponents of the T2 routes were recomputed (report).
- **R7. The base's vocabulary.** §3(j) applies Part I's joint height and growth notions to matrices
  on infinite index sets (C11). If Part I's design restricts them to finite matrices, §3(j)(3)–(4)
  must restrict to finite I and κ, or Part I must widen them (N1).

### Notes for other designs

- **N1 (for TorsionGridTransferMatrices, Part I).** Keep 1.1(b)'s joint height, series growth and
  sloped growth for matrices on arbitrary index types, as `SF/Jets/FiniteAPI.lean` defines them. Only
  the comparison with Tau Ceti's height needs finiteness. This part applies them to pathEval, whose
  rows are I × Idx(wt, N) for any set I and whose columns are any set κ. Keep 1.1(c)'s FitsPad for
  finite index types, as filed.
- **N2 (for Parts III–V).** Under C5 this part proves §3(g)–(k) for every slack s with GrowthProps(X, s).
  - Where a consumer writes evalSlack(X), evalConst(X) or axisSlope(X, b, l), it fixes one such s
    (one exists under EvalKit for X standard and algebraic with g(X) ≠ 0) and reads evalConst(X, s)
    and axisSlope(X, b, l, s).
  - Hypotheses such as "evalSlack(X) = 1 at every pad outside S" or "bound(evalSlack(X)) ≤ L" become
    statements about that fixed s. A slack is 1 at all but finitely many primes, so S can still be
    chosen finite.
  - If the gate accepts an ε-definition of evalSlack (as AmbientAbelianVarietiesPartIII C5 allows for
    slack_X), the filed readings stand unchanged.
- **N3 (for Parts III–V).** G1 adds 1.1(f) and G2 adds 1.2(c). Neither moves a filed id. Every filed
  id they cite stands (C1). §4 becomes the closing comparison and is cited by none of them.
