Verdict: part-ii
Name: TorsionGridTransferMatricesPartIII
Base: TorsionGridTransferMatrices
Owner: none

# Transfer matrices on torsion grids, Part III: short right inverses of evaluation matrices, the word calculus at the origin and the separator of the torsion grid

Filed as board issue #45536, Part III of the five-part roadmap TorsionGridTransferMatrices.
- Part I (#45534) is a board design: `packages/TorsionGridTransferMatrices/target.md`.
- Parts II, IV and V are open targets #45535 (claimed), #45537 and #45538, filed with it.

The design reads the whole filed text in `packages/TorsionGridTransferMatricesPartIII/filed.md`.
This brief records the verdict. It binds the design to the conventions C1–C10, the general
statements GA–GB and the notes N1–N4 below. The report
(`reports/TARGET-TorsionGridTransferMatricesPartIII.md`) records the searches and the checks.

The most important items:
- **Verdict.** A Part of an existing roadmap, as filed: Part III of TorsionGridTransferMatrices.
  - It restates 26 files of the collection's Lean (`ShaAV/MX/RI/*`, `ShaAV/MX/GridRI/*`). No roadmap,
    open pull request, board package or other filing restates them.
  - Part II supplies it, and Part V consumes it (§§9, 13, 14). Part IV does not use it.
- **C3 (no re-planning).** The filed §2(b)–(c) are the cases n_p = 0 and n_p = 1 of
  EllipticCurveTorsorPointsPartII 1.1(c) (`adelic_target`), as the Lean's `approx_unit` and
  `approx_residue` show.
  - The design cites 1.1(c) for them. It does not re-derive the approximation through
    ArithmeticTensorPrices 2.5, the filed route.
  - The filer's reason for that route was the class of place data. That class has an instance
    (LocalDifferentsThroughEmbeddings 3.8(g)), so 1.1(c) takes no class and no deep term.
- **GA (principle 3).** The two local lemmas of §4 hold over every field with a valuation, not only
  at a finite world of ℂ. New 1.4(c).
- **GB (principle 3).** The lift of right inverses of §12(a) holds for power series over every
  commutative ring. New 3.12(c).
- **R1.** Every supplier but three roadmaps on main is a board design or a claimed target. Part II
  (#45535, claimed) has no brief yet, and §§9–14 rest on its (H1)–(H3), (E1)–(E4) and EvalKit. The
  headline is not statable at the pins. The acceptance test states the ordinary mathematics (C10).

## Scope

**Why `part-ii`.**
- The filing is Part III of TorsionGridTransferMatrices. It continues the family in one direction:
  - it takes from Part II the short numbers, the cone calculus, the evaluation packets and their
    costs (Part II §§2–3);
  - Part V takes from it the four classes and their instances.
- It does not use Part I mathematically. Part I is the family's base, named in the family
  paragraph only.
- Nothing here uses Parts IV or V. Part IV's filing says that its draws assume their right inverses
  and that Part III "is not used here".
- The name is used nowhere. `roadmaps grep` and `roadmaps overlaps` find no such roadmap on main or
  in an open pull request. `merge-order/ORDER.txt` does not have it. On the board only this
  package, the filings of the family and the brief of ArcsAndDiscsOnAmbientAbelianVarietiesPartIV
  (as a consumer) name it.

**The files restated** (OAI26lib, commit 25d68c0, all fetched and read; report):
- §§1–5: `ShaAV/MX/RI/{HasRI, Matrix, Approx, Cramer, Joint, Specialize, CRT, Tweak}`;
- §§6–9: `ShaAV/MX/RI/{Alphabet, Correction, Template, Axis, Tile, Dense, WordKit, WordProof,
  WordLocalKit, WordLocalProof}`;
- §§10–13: `ShaAV/MX/GridRI/{Separator, Tests, Identities, Lift, Kit, Proof}`;
- §14: `ShaAV/MX/RI/{Kit, Proof}`.

Cited and not restated:
- `RI/Short` (Part II §2(b));
- `RI/Words` (SmallSectionsOnAmbientAbelianVarieties 4.13(c));
- `ShaFiniteness/Adelic/CRT` (EllipticCurveTorsorPointsPartII 1.1).

No file contains `sorry`, an axiom, `Classical.choose` or `Classical.epsilon`. All 27 filed
`file:line` ranges and every declaration named with a line land on that declaration.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned libraries.
The report, under "Searches", has the details.
- *TorsionGridTransferMatrices II* (#45535) owns short numbers (its §2(b), `RI/Short`), the cone
  calculus (§2(a)), atoms, frames, packets, the evaluation matrices, EvalKit and the costs (§3). It
  plans no right inverse. Part III takes these as (H1)–(H3), (E1)–(E4) and (P3). It is a supplier.
- *TorsionGridTransferMatrices IV* (#45537) assumes right inverses in its draws and does not use
  this part. *Part V* (#45538) takes §§9(b)–(e), 13(a)–(b), 14(a)–(b). It is a consumer.
- *EllipticCurveTorsorPointsPartII* (board design #43349) owns approximation at representative pads with
  the archimedean cost adelicCost K + Σ n_p·log p (its 1.1(c)). The filed §2(b)–(c) restate two
  cases of it in the language of short numbers (C3). That is a citation, not an overlap of theories.
- *SmallSectionsOnAmbientAbelianVarieties I–II* (board designs) own JetSurj and GoodJet (SSA 3.8; their
  proof, SSA II 4.14) and words (SSA 4.13(c)). This part turns jet surjectivity at the origin into
  right inverses with short entries (§§6–9) and carries them to the 2^l-torsion grid (§§10–13).
  These are quantitative statements that SSA does not make. SSA II compares the origin with
  M2 Lemma 24.3 in its closing subsection.
- *AbelianTorsorPoints* (board design #45433) owns frames and good pads, with its "separators" Sep
  of spans at two frames (its 1.2, 2.6). §10's separator is another object: a product of squared
  forms built from the duplication and addition forms. The routes of §9(e) cite its 2.4, 2.5(b)
  and 2.7(b).
- *EllipticJetMatrixKits I–II* (claimed targets) restate `ShaFiniteness/Jets/*`, elliptic files.
  Neither restates or cites an `MX/RI` or `MX/GridRI` file.
- *SimultaneousTranslatedFlags I–V*, *LiftedTorsionGridInterpolation I–II* and
  *FrobeniusShearsOnGrids* (open targets) speak of torsion grids, Cramer's rule and
  non-archimedean filtrations. They restate other files (`RankCircuits/*`) and other objects. Their
  "Part III §9" citations are to SimultaneousTranslatedFlagsPartIII.
- *On main.*
  - NilpotentLieHeightsAndFiltrations 1.1 has Cramer bounds for integer matrices at the
    archimedean place.
  - ArithmeticTensorPrices 2.3 and 2.5 have small scalars and the covering by adelic balls.
  - SubspaceTheorem 0.4 has the fundamental inequality at one place, which is Tau Ceti's.
  - None states a right inverse whose entries are short at every place, local or global
    specialization to unit determinants, a word calculus or a grid separator.
- *Libraries.* Mathlib has Cramer's rule (`Matrix.mul_adjugate`). Tau Ceti has the expansion of
  det(AB) over maps (`Matrix.det_mul_eq_sum_prod_mul_det_submatrix`) and the fundamental inequality.
  Neither has short numbers, the specialization lemmas or GA–GB (report).

**What this roadmap owns.** The four filed layers, in the filed order, which the dependencies force:
§3 needs §§1–2, §5 needs §§1–2, 4, §§7–9 need §3 and §6, §13 needs §§9–12, and §14 needs §§1, 5, 13.
Each layer is named by its mathematics.
1. *Short matrices: Liouville, approximation, Cramer's rule and specialization* (§§1–5):
   - affordable matrices and right inverses (§1);
   - the fundamental inequality at one place for short numbers, and two corollaries of
     EllipticCurveTorsorPointsPartII 1.1(c) (§2);
   - a right inverse with short entries by Cramer's rule, of cost C·a² (§3);
   - joint nonsingularity and one-entry specialization at a valued place (§4, with GA);
   - global specialization over spots and the tweak to unit determinants (§5).
2. *The word calculus at the origin* (§§6–9):
   - alphabets, spelled series and jets, corrections (§6);
   - axis interpolation and the template (§7);
   - tiles and dense packets (§8);
   - word evaluation, WordKit and WordLocalKit with their instances (§9).
3. *The separator of the 2^l-torsion grid* (§§10–13):
   - the separator and its expansion, and the tests (§10);
   - its values on the grid (§11);
   - lifting right inverses from the origin (§12, with GB);
   - GridRIKit and its instance (§13).
4. *Unit determinants at prescribed centres* (§14): RIKit and its instance (headline).

§15 is the closing subsection "Relation to the manuscript" (C2).

**Not in this roadmap.**
- Short numbers, the cone calculus, packets, EvalKit and their costs (Part II).
- Approximation at representative pads (EllipticCurveTorsorPointsPartII 1.1(c)).
- Places, pads, worlds and the product formula (LocalDifferentsThroughEmbeddings).
- JetSurj, GoodJet, NNData, NNTheory and words (SmallSectionsOnAmbientAbelianVarieties).
- Frames and good pads (AbelianTorsorPoints).
- Draws, localisation and bridges (Part IV). Change of centre, the walk and the assembly of the
  nine kits (Part V).
- The manuscript's surjectivity by restriction along a flag (M2 Lemma 24.3) and its operator
  division (M2 Lemma 24.8). They are compared in §15, not restated.

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id, as the family
    does: Layer 1 = 1.1–1.5; Layer 2 = 2.6–2.9; Layer 3 = 3.10–3.13; Layer 4 = 4.14. §15 is a closing
    subsection, not a `### L.k` target.
  - The Conventions say once that "§k(x)" is clause (x) of the section whose minor id is k, and carry a
    table from every filed §k(x) to its place. Clause letters stay as filed.
  - New clauses take the next free letter: 1.4(c) (GA), 3.12(c) (GB).
  - The filed "Taken" paragraphs keep their labels and stay Conventions paragraphs headed "Taken, not
    restated", never sections. These are (H1)–(H3), the three consequences of the pole condition,
    the PathKit consequence of §9, (G1)–(G3) and (E1)–(E4). Part V cites "(H1)" and "(H3)".
  - Consumers cite filed ids, so none may move. Part V cites §§9(b), (c), (d), (e), 13(a), (b),
    14(a), (b) and "§§9, 13, 14". ArcsAndDiscsOnAmbientAbelianVarietiesPartIV's brief records this
    part as citing its §§3(a), 5(a), 5(a)(3).
  - If a check refuses ids that are not contiguous, number 1.1–1.5, 2.1–2.4, 3.1–3.4, 4.1 and give
    the table.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by a line. Printed pages equal
    page positions; running heads were read on pp. 537, 540 and 541. The pages:
    - Lemma 24.3 "Surjectivity of evaluation on the torsion grid" (p. 537; its proof continues on
      p. 538);
    - Definition 24.6 "Admissible paths" and Lemma 24.7 "Denominators after truncation of a path"
      (p. 540);
    - Lemma 24.8 "Scalar division and specialization of matrices" (p. 541).
  - The filed "l.N" numbers are not locators. They match neither the printed pages nor the
    service's text.
  - The filed differences (i)–(v) of §15 were checked against the PDF and hold (report).
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The filed
    `file:line` ranges are checked but are not README locators.
- **C3. Approximation is imported, not re-planned.**
  - §2(b) (unit precision) is EllipticCurveTorsorPointsPartII 1.1(c) with n_p = 0 at the finitely
    many primes with a non-integral target. Then integrality off them and the ultrametric
    inequality give the bound exp A at every pad.
  - §2(c) (residues) is 1.1(c) with n_p = 1 on T, where p^(−1) < 1.
  - These are the Lean's routes: `approx_unit` calls `adelic_target K _ 0 f`, `approx_residue`
    calls `adelic_target K s (fun _ ↦ 1) f`, and `n : Nat.Primes → ℕ` allows 0.
  - Their status is T1 given 1.1(c). That in turn is T1 through LocalDifferentsThroughEmbeddings 3.8(g)
    (EllipticCurveTorsorPointsPartII's G1). No class or deep term enters this part.
  - The filed computations through ArithmeticTensorPrices 2.2 and 2.5 may stay as a one-paragraph
    Remark ("a class-free route on main"), never on a *Needs:* line.
  - §2(d) is LocalDifferentsThroughEmbeddings 3.5(d) read at pads; state it as a one-line corollary.
  - §2(a) keeps its filed route through the product formula (LocalDifferentsThroughEmbeddings 3.6(b),
    4.11(a)). A Known line names Tau Ceti's fundamental inequality at one place:
    `NumberField.InfinitePlace.inv_mulHeight₁_le_min_one_apply` and
    `NumberField.FinitePlace.inv_mulHeight₁_le_min_one_apply` (SubspaceTheorem 0.4). The
    normalisations are compared by LocalDifferentsThroughEmbeddings 3.6(c).
- **C4. Representative pads without choice.** The Lean's `IsRep` (in `Approx`, `Cramer`, `CRT`)
  is EllipticCurveTorsorPointsPartII's representative pad, a choice in the Lean that its G3 replaces by
  an arbitrary representative system r.
  - State §2(b)–(c), the route of §3 and §5(a)–(d) (spots, Price, Wide, global specialization,
    the tweak) for every representative system r.
  - Their routes never use which pad was chosen.
  - The conclusions of §3, §5(d) and §14 hold at every pad. They say so.
- **C5. Owners of filed citations, cited and not restated.**

  | Filed | README citation |
  | --- | --- |
  | Part II §2(a), §2(b) | TorsionGridTransferMatricesPartII 1.2(a), 1.2(b) |
  | Part II §3(a)(4)–(5), (c), (e), (g), (h), (k)(2), (k)(4) | TorsionGridTransferMatricesPartII 2.3(a)(4)–(5), (c), (e), (g), (h), (k)(2), (k)(4) |
  | LDE §2(b), §3, §5(a), (d), §6(b), §8(a), §9, §10, §11(a) | LocalDifferentsThroughEmbeddings 1.2(b), 2.3, 3.5(a), (d), 3.6(b), 3.8(a), 3.9, 4.10, 4.11(a) |
  | LDE §8(b) and its term | LocalDifferentsThroughEmbeddings 3.8(b) with its instance 3.8(g), on a Relation line only |
  | ECTP II §1(a), §1(c) | EllipticCurveTorsorPointsPartII 1.1(a) (G3), 1.1(c) |
  | AAV §6(b) | AmbientAbelianVarieties 2.6(b) |
  | AAV II §4(b) | AmbientAbelianVarietiesPartII 5.4(b) |
  | AAV III §§1, 3, 6(a)–(d) | AmbientAbelianVarietiesPartIII 1.1, 1.3, 2.6(a)–(d) |
  | AAV IV §1, §§2–3, §3(d), §4(d), §6(a)–(b) | AmbientAbelianVarietiesPartIV 1.1, 1.2–1.3, 1.3(d), 1.4(d), 2.6(a)–(b) |
  | ArcsAndDiscs §4(c), §§10–11, §15, §15(b) | ArcsAndDiscsOnAmbientAbelianVarieties 1.4(c), 2.10–2.11, 2.15, 2.15(b) |
  | ArcsAndDiscs II §6(b), §8(c)–(d) | ArcsAndDiscsOnAmbientAbelianVarietiesPartII 1.6(b), 1.8(c)–(d) |
  | ArcsAndDiscs III §1(b) | ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 1.1(b) |
  | ArcsAndDiscs IV §3(a), §5(a), §5(a)(3) | ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 3.3(a), 3.5(a), 3.5(a)(3) |
  | SSA §8, §8(d)(3)–(5), §13(c) | SmallSectionsOnAmbientAbelianVarieties 3.8, 3.8(d) fields (3)–(5), 4.13(c) |
  | SSA II §16 | SmallSectionsOnAmbientAbelianVarietiesPartII, its closing subsection (prose in §15 only) |
  | ATP §4(b)–(d), §5(b), §7(b) | AbelianTorsorPoints 2.4(b)–(d), 2.5(b), 2.7(b) |
  | ATP VI §4(a) | AbelianTorsorPointsPartVI 2.4(a) |
  | ArithmeticTensorPrices §§2.2, 2.5; GlobalFields §3.1; SubspaceTheorem §0.4 | main ids 2.2, 2.5; 3.1; 0.4 (Remark and Known lines only, C3) |

  - Part II has no brief yet. The table assumes its triage keeps the family rule (filed § = minor
    id; Layer 1 = 1.1–1.2, Layer 2 = 2.3). If its brief renumbers, follow its table.
  - The filed "§10(d)" in the paragraph on the pole condition means this part's own §10(d) (3.10(d)),
    where the third consequence is used. It does not mean AbelianTorsorPointsPartVI §10(d), which
    is about catalogs. Write "used at 3.10(d)".
  - Suppliers that are only board designs or targets take the board's bare form on *Needs:* lines
    while they are not on main or in a content pull request: `Name 1.2; Name 1.3`, with the full
    name before each id. Prose keeps "§".
- **C6. Classes, instances and choice.**
  - WordKit (2.9(b)), WordLocalKit (2.9(d)), GridRIKit (3.13(a)) and RIKit (4.14(a)) are classes of
    propositions. Their instances (2.9(c), 2.9(e), 3.13(b), 4.14(b)) are theorems with exactly the
    class arguments the Lean names:
    - `wordKit`: SmoothKit, PathKit, NNTheory, MetricKit;
    - `wordLocalKit`: MetricKit, NNTheory, DiscKit;
    - `gridRIKit`: NNTheory, TorusKit, MetricKit, PathKit, EvalKit, WordKit, WordLocalKit;
    - `riKit`: GridRIKit, EvalKit, PathKit, NNTheory, MetricKit;
    - all over NNData.
  - The filed sentence "Four classes are stated and proved here (§9(a), §9(c), §13(a), §14(a))" has
    a slip. The classes are §9(b), §9(d), §13(a), §14(a), and their instances are §9(c), §9(e),
    §13(b), §14(b).
  - PathKit and EvalKit enter only through the displayed consequences, stated as hypotheses, as
    filed.
  - *evalSlack.* Part II's evalSlack(X) is a choice by the ε-operator in the Lean. It enters this
    part through (E2), (E3) and the witnesses of 3.13(b) and 4.14(b): s = bound(evalSlack(X)) and
    S = S₀ ∪ {p : evalSlack(X) ≠ 1 at some pad over p}.
    - Follow Part II's statement. If Part II states its 2.3(g), (k) for every slack s with
      GrowthProps(X, s), the "one may take" clauses here hold for every such s.
    - That S is finite for every slack s: a slack is 1 at the pads over all but finitely many
      primes.
  - No definition of this part uses choice. In §10(d) the forms L_t are chosen inside a proof, and
    the statement is an existence.
- **C7. Consumers only under Downstream consumers.** The supplier reader takes a roadmap named in a
  Scope sentence of the README as a supplier.
  - So the README names Part V (a consumer), Part IV (unrelated), TateShafarevichFinitenessPartII and
    TateShafarevichFiniteness only under Downstream consumers or in the family paragraph.
  - Part I may be named in the family paragraph; it is earlier in the merge order and cites nothing
    here.
- **C8. One name per object.** One Notation table fixes each of these.
  - *down, up*: Part II's down_(l,i) is a form (Part II 2.3(a)); §12's down(B), up(A, B) are
    matrices. Rename the second pair, for example "the origin matrix B₀" and "the grid matrix
    G(A, B)".
  - *frame*: Part II's frame form frame(b, l) (H3) against AbelianTorsorPoints' frames (z, i) at a
    good pad ((G2)). Both occur in this part. Keep "frame form" for the first and "pad frame" for the
    second.
  - *Price*: §5's Price(K, P, a) against the prices of ArithmeticTensorPrices (I–II), and
    ArithmeticTensorPricesPartII 8.4's dual-test prices. Rename, for example "residue cost
    Res(K, P, a)".
  - *Jet*: §6's Jet(A, n, c, ω, m, f) against EllipticCurveEnvironmentsPartIV's jets, JetSchemesAndArcSpaces
    and SSA's JetSurj and GoodJet. Use "spelled jet".
  - *Basis(A, C)*: rename, for example "Letters(A, C)", so that it does not read as a basis of a module.
  - *Axis*: §7's axis interpolation Axis(A, z, e, q, C, L) against ArcsAndDiscs IV's axis arcs axis_p(a).
  - *tile, Fits*: §8's tiles and Fits against Part I's tiles and FitsPad (Part I C8).
  - *charge*: §6(c)'s charge(C, r, a, t) against Part I's charge(i) and SAD IV's charge of the markers.
  - *separator*: §10's against SSA 2.6's strong separators and AbelianTorsorPoints' Sep. Use "the grid
    separator".
  - *Tests(X, K)*: against Part I's torsion and formal tests and PreparationAtComplexPlacesPartII's tests.
  - *Short*: Part II's Short(K, S, a) against ArithmeticTensorPricesPartII 8.4's "c-short" (the case
    S = ∅, base 2). That comparison is Part II's (N1).
  - *Liouville*: §2(a) is the fundamental inequality at one place. SubspaceTheorem 0.4's "Liouville's
    inequality" is the two-element form. Name §2(a) "the fundamental inequality for short numbers",
    with "Liouville" in the Known line.
  - *(G1)–(G3)*: the filed labels of the good-place Taylor statements. They stay. This brief's
    general statements are GA and GB, and the README refers to them by their ids, 1.4(c) and 3.12(c).
  - The filed overloads of e and g stay, with the filed table of "letters with several uses".
- **C9. Statements as the Lean has them.**
  - T in §§8(c), 9(b), 13(a) and 14(a) is a positive integer (the Lean's `T : ℕ`, `0 < T`). The
    condition T·N ≤ (T − 1)·e·(m + n) is then in ℕ.
  - In §10(d) the Lean (`expansion_short R`) fixes the commutative ℂ-algebra R before S. The route
    takes the coefficients from (b) over the universal pair, so S and the costs do not depend on R.
    State the Lean's order, and the uniformity as a one-line remark.
  - The constant of §2(b)–(c) keeps the Lean's abs(adelicCost K). adelicCost K ≥ 0, so a remark may
    drop the absolute value.
- **C10. The acceptance test.**
  - The headline is not statable at the pins (R2). `Suggested.lean` states, over Mathlib and Tau Ceti
    only, with no `set_option` and no sorry'd data, importing only the Mathlib modules it uses:
    - (1) a simple local definition of short numbers in K : Subfield ℂ with `NumberField K`. Its
      clauses: x ∈ K; ‖e x‖ ≤ 1 for p ∉ S and e : ℂ ≃+* ℂ_[p] (Mathlib `PadicComplex`); and the bound
      exp a at every world, encoded as LocalDifferentsThroughEmbeddings 4.10 has them. The Lean's `World` has
      arch g for g : ℂ ≃+* ℂ and fin e for a pad e. The design checks
      the encoding against Part II 1.2(b).
    - (2) 1.2(a), the fundamental inequality for short numbers.
    - (3) 1.3, the short right inverse by Cramer's rule.
    - (4) GA (i)–(ii) for `Valuation F Γ₀`.
    - (5) GB over a commutative ring, with Idx(ω, N) as a `Finset` of exponents of weight at most N
      (Mathlib `Finsupp.weight`) and the truncation `MvPowerSeries.truncFinset`.
  - It reuses no declaration name of the collection (`Short`, `Affordable`, `HasRI`, `Price`, `Wide`,
    `Spells`, `Jet`, `Basis`, `Axis`, `separator`, `Expansion`, `WordKit`, `RIKit`, …).
- **Statuses as filed** (definitions have no status):
  - §1(b) T1; §2 T1 (§2(b)–(c) T1 given EllipticCurveTorsorPointsPartII 1.1(c), C3); §§3–5 T1;
  - §6(b)–(c) T1; §7(b) T1; §7(c) T2; §8 T2;
  - §9(c), (e) T2 given the hypotheses displayed;
  - §10(b), (d) T2; §10(c) T1; §§11–12 T1; §13(b) T2 given (E1)–(E3);
  - §14(b) T1 given 3.13(a) as a class, (E2)–(E4) and §§1, 5;
  - §15 a record; GA, GB T1.
  - Triage recomputed the inequalities of the T1 routes and the arithmetic of the T2 routes of
    §§8(c), 13(b) (report). It found no error.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status.
The exceptions are C3 (routes of §2(b)–(c)), C4 (representative systems) and C6 (evalSlack). The filed
text states the targets in full; they are not repeated here. Library locators are files and
declarations under `lean/OAI/NumberTheory/ShaAV/MX` at commit 25d68c0.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1 | right inverses with a property; affordable matrices and their calculus; det and adjugate of cost 2a²; integrality at a world | defs; (b) T1 | `RI/HasRI.lean`, `RI/Matrix.lean`, `RI/Joint.lean` (`IntAt.det`) |
| 1.2 | §2 | the fundamental inequality for short numbers; unit precision; residues; cofinite integrality | T1 (C3) | `RI/Approx.lean` (`exists_inv_cost`, `cofinite_integral`, `approx_unit`, `approx_residue`) |
| 1.3 | §3 | a right inverse with entries Short(K, S, C·a²), C = 7(3 + 2c + abs(adelicCost K)) | T1 | `RI/Cramer.lean` (`short_right_inverse`) |
| 1.4 | §4, GA | joint nonsingularity; one entry; both over every valued field (1.4(c)) | T1 | `RI/Joint.lean` (`joint_local`), `RI/Specialize.lean` (`put`, `specialize_entry`) |
| 1.5 | §5 | spots, Price, Wide; prices for finite P; global specialization; the tweak | T1 | `RI/CRT.lean` (`Spot`, `Price`, `price_exists`, `Wide`, `global_specialization`), `RI/Tweak.lean` (`tweak`) |
| 2.6 | §6 | alphabets, Spells, Jet, Growth, Basis; rules; charge, Lift and Repair | defs; T1 | `RI/Alphabet.lean`, `RI/Correction.lean` (`charge`, `Growth.lift`, `Growth.repair`) |
| 2.7 | §7 | Axis; axis interpolation from right inverses of the axis matrices; the template | def; (b) T1; (c) T2 | `RI/Template.lean` (`Axis`, `tax`, `setupCost`, `Axis.template`), `RI/Axis.lean` (`axisMat`, `Basis.axis`) |
| 2.8 | §8 | Fits, stepCost; tiles; dense packets | T2 | `RI/Tile.lean` (`Fits`, `stepCost`, `Axis.tile`), `RI/Dense.lean` (`Axis.dense`) |
| 2.9 | §9 | wordSeries, wordEval; WordKit and its instance; WordLocalKit and its instance | defs; (c), (e) T2 | `RI/WordKit.lean`, `RI/WordProof.lean` (`wordKit`), `RI/WordLocalKit.lean`, `RI/WordLocalProof.lean` (`wordLocalKit`) |
| 3.10 | §10 | contract, factor, the grid separator, Expansion; its existence with coefficients in O; Tests and their finiteness; short expansions | defs; (b), (d) T2; (c) T1 | `GridRI/Separator.lean` (`contract`, `factor`, `separator`, `Expansion`, `expansion`), `GridRI/Tests.lean` (`Tests`, `finite_tests`, `expansion_short`) |
| 3.11 | §11 | the separator on the grid: diagonal value and vanishing off the diagonal | T1 | `GridRI/Identities.lean` (`separator_diag`, `separator_zero`) |
| 3.12 | §12, GB | down, up, separated families; lifts of integral and of short right inverses; over every commutative ring (3.12(c)) | T1 | `GridRI/Lift.lean` (`down`, `up`, `Separates`, `lift_integral`, `lift_short`) |
| 3.13 | §13 | GridRIKit and its instance | def; (b) T2 | `GridRI/Kit.lean`, `GridRI/Proof.lean` (`split_eval`, `separates`, `tighten`, `cost_bound`, `gridRIKit`) |
| 4.14 | §14 | **headline**: RIKit and its instance | def; (b) T1 | `RI/Kit.lean`, `RI/Proof.lean` (`degree_bound`, `eval_cost`, `atom_card`, `riKit`) |

§15 is the comparison with M2 (C2), with no status.

**The headline, precisely** (4.14, filed §14).
- *RIKit* (over NNData). Let X be standard and algebraic with g(X) ≠ 0, and F a number field over
  which X is defined. Then there are a finite set S of primes and c ≥ 0 with the following property.
- *Data.* A number field K ⊇ F; b with Pole(X, K, b); l ∈ ℕ; a finite set I and an injective
  g : I → X with 2^l·g_i = 0 and every g_i rational over K. A finite set Z ⊆ X of points rational over
  K. A finite set P of primes disjoint from S.
- *Hypotheses*, at every pad e over every p ∈ P:
  - (i) some finite s ⊂ K of elements integral at e has #Z < #s and abs(e(x − y)) = 1 for x ≠ y in s;
  - (ii) size_e(2^l z) ≤ abs(e(Σ_i b_i·(2^l z)_i)) for every z ∈ Z.
- *Conclusion.* Some m has the following property. For every positive integer T, for all large n,
  and for every N with T·N ≤ (T − 1)·e(X)·(m + n), there is a matrix R with:
  - rows Atom(X, l, m, n) and columns I × Idx(wt, N);
  - every entry Short(K, S, c·(T⁴ + l + 1)·n);
  - E_0·R = 1;
  - abs(e(det(E_z·R))) = 1 for every z ∈ Z, every p ∈ P and every pad e over p.
- *Uniformity.* S and c depend on X and F only. m and the threshold for n may depend on the rest.
- *Instance* (4.14(b)). Under GridRIKit, EvalKit, PathKit, NNTheory and MetricKit, RIKit holds.
  - One may take S = S₀ ∪ {p : s ≠ 1 at some pad over p} and c = 7·max(c₀, s·(2 + 2e), 2#ι, 1).
  - Here (S₀, c₀) are GridRIKit's and s is the slack of C6.
- *Route.* As filed: m from GridRIKit, the price constant of 1.5(b) for (K, P), Wide from (i),
  E_0 affordable by (E2), E_z integral with integral right inverses at the pads over P by (E3) and
  3.13(a), and the tweak 1.5(d). The Lean's theorem is `riKit`. Status T1 given the hypotheses.

### General statements beside the filed ones (principle 3)

- **GA. The local lemmas over every valued field** (new 1.4(c)). Let F be a field and v : F → Γ₀ a
  valuation (Mathlib `Valuation`), O = {x : v(x) ≤ 1} its integer ring (`Valuation.integer`).
  "Integral" means entries in O.
  - (i) Let A, B be ι × κ matrices over F (ι, κ finite). Suppose A is integral and each of A and B
    has an integral right inverse. Then some integral Z has AZ = 1 and v(det(BZ)) ≥ 1.
  - (ii) Let τ be finite and s ⊆ F finite with #τ < #s and v(x − y) = 1 for x ≠ y in s. For t ∈ τ let
    T_t, H_t and an integral Z_t satisfy v(det(T_t + H_t·Z_t)) ≥ 1, and fix (k, i). Then some r ∈ s
    has the following property: v(det(T_t + H_t·Z_t[(k, i) ↦ x])) ≥ 1 for every t and every x ∈ O
    with v(x − r) < 1.
  - Route (T1): the filed routes of §4.
    - They use only multiplicativity, the ultrametric inequality, and this fact: v(a) ≥ 1 and
      v(b) < 1 give v(a + b) ≥ 1.
    - The last step of (i) is Z = X·det(AX)⁻¹·adj(AX) with v(det(AX)) = 1 (Mathlib
      `Matrix.mul_adjugate`).
    - The column updates use `Matrix.det_updateCol_add` and `Matrix.det_updateCol_smul`.
  - The filed 1.4(a)–(b) are the case F = ℂ, v = abs∘e for a pad e (a finite world). They stay final
    targets as filed.
  - The search found neither statement in Mathlib or Tau Ceti. Tau Ceti's
    `LinearAlgebra/Matrix/Valuation/*` and `Determinant/Valuation.lean` treat dominant diagonals and
    kernels, other statements.
- **GB. Lifting right inverses over any commutative ring** (new 3.12(c)). Let R be a commutative ring
  and O ⊆ R a subring. Let σ, ω, N, I, U, V be as in 3.12, with A_(i,u), B_v ∈ R⟦σ⟧, c : U × U → R and
  A separated by c.
  - Suppose O contains every c(u, t) and every coeff_d(A_(i,u)) with d ∈ Idx(ω, N), and down(B) has a
    right inverse with entries in O. Then so has up(A, B).
  - Route (T1): the filed route of 3.12(a). Truncation to Idx(ω, N), a lower set of exponents, is
    multiplicative (Mathlib `MvPowerSeries.coeff_truncFinset_mul_truncFinset_eq_coeff_mul`).
  - The filed 3.12(a) is R = ℂ. It stays a final target as filed. 3.12(b) uses short numbers and
    stays over ℂ.

No other filed statement is a special case of a more general one that the sources support:
- §1 and §§6–8 are stated for every K ∈ Amb or every number field K, and every finite S.
- §3's constant C is the route's, not a restriction.
- §§9–14 are stated for every standard algebraic X under the named classes.
- §10(b) is stated for every commutative ℂ-algebra and every subring O ⊆ ℂ.

## Suppliers

**On main** (Remark and Known lines only; no *Needs:* edge is required):
- ArithmeticTensorPrices 2.2, 2.5. These are the filed class-free route of §2(b)–(c), kept as a Remark
  (C3).
- SubspaceTheorem 0.4 (Tau Ceti's fundamental inequality at one place), the Known line of §2(a).
- GlobalFields 3.1 (the idelic product formula). It is the background of LocalDifferentsThroughEmbeddings
  3.6(b), which the route of §2(a) applies.

**On the board** (bare form on *Needs:* lines, C5):
- TorsionGridTransferMatricesPartII (#45535, claimed; no brief): 1.2(a)–(b), 2.3(a)(4)–(5), (c), (e),
  (g), (h), (k)(2), (k)(4).
- LocalDifferentsThroughEmbeddings (#43302): 1.2(b), 2.3, 3.5(a), (d), 3.6(b), 3.8(a), 3.9, 4.10, 4.11(a);
  3.8(b), (g) on a Relation line.
- EllipticCurveTorsorPointsPartII (#43349, blocked on the board): 1.1(a) with its G3, 1.1(c).
- AmbientAbelianVarieties (#43359) 2.6(b); AmbientAbelianVarietiesPartII (#43358) 5.4(b);
  AmbientAbelianVarietiesPartIII (#43370) 1.1, 1.3, 2.6(a)–(d); AmbientAbelianVarietiesPartIV
  (#43368) 1.1–1.4, 2.6(a)–(b).
- ArcsAndDiscsOnAmbientAbelianVarieties (#43380) 1.4(c), 2.10–2.11, 2.15, 2.15(b);
  ArcsAndDiscsOnAmbientAbelianVarietiesPartII (#43381) 1.6(b), 1.8(c)–(d);
  ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (#43382) 1.1(b);
  ArcsAndDiscsOnAmbientAbelianVarietiesPartIV (#46522) 3.3(a), 3.5(a), 3.5(a)(3).
- SmallSectionsOnAmbientAbelianVarieties (#43379) 3.8, 4.13(c); SmallSectionsOnAmbientAbelianVarietiesPartII
  (#43398), its closing subsection, in §15's prose only.
- AbelianTorsorPoints (#45433) 2.4(b)–(d), 2.5(b), 2.7(b); AbelianTorsorPointsPartVI (#45463) 2.4(a).

None of these cites this part as an input. I searched every board filing and brief. ArcsAndDiscs IV
lists it as a consumer. Part II names Part III §13 only in its comparison with M2 (N1). So there is no
cycle. Merge order: after all of them, and after Part I as the family's base. Of the suppliers only
ArithmeticTensorPrices (546) is in `merge-order/ORDER.txt`.

**Libraries** (all present at the pins; report).
- Mathlib:
  - `Matrix.det_apply'`, `Matrix.det_transpose`, `Matrix.det_updateCol_add`,
    `Matrix.det_updateCol_smul` (`LinearAlgebra/Matrix/Determinant/Basic.lean`:69, 205, 420, 429);
  - `Matrix.adjugate_apply`, `Matrix.mul_adjugate` (`LinearAlgebra/Matrix/Adjugate.lean`:193, 263);
  - `Nat.factorial_le_pow` (`Data/Nat/Factorial/Basic.lean`:183);
  - `MvPowerSeries.truncFinset`, `MvPowerSeries.coeff_truncFinset_mul_truncFinset_eq_coeff_mul`
    (`RingTheory/MvPowerSeries/Trunc.lean`:70, 139);
  - `Finsupp.weight` (`Data/Finsupp/Weight.lean`:81);
  - `Valuation`, `Valuation.integer`, `IsNonarchimedean` (`Algebra/Order/Ring/Basic.lean`:108);
    `PadicComplex`, for C10.
- Tau Ceti:
  - `Matrix.det_mul_eq_sum_prod_mul_det_submatrix`
    (`LinearAlgebra/Matrix/Determinant/Rectangular.lean`:52). This is step 1 of §3, after a
    transpose: det(AD) expanded over maps, so some maximal minor of A is nonzero.
  - `NumberField.InfinitePlace.inv_mulHeight₁_le_min_one_apply`,
    `NumberField.FinitePlace.inv_mulHeight₁_le_min_one_apply`
    (`NumberTheory/Height/FundamentalInequality.lean`:195, 202), the Known line of §2(a).
- Searched and absent: GA and GB in any form; short numbers or right inverses short at every place; a
  word calculus; a separator of a torsion grid.

**Additions.** None. The filing writes none, and none is needed: GA and GB are stated here.

## Consumers

Downstream consumers (C7):
- TorsionGridTransferMatricesPartV (#45538, open target).
  - Its (T-c) takes WordKit and WordLocalKit (§9(b), (d)), GridRIKit (§13(a)) and RIKit (§14(a)),
    with their instances (§9(c), (e), §13(b), §14(b)).
  - Its draw existence applies §14(a).
  - Its headline instance installs GridRIKit and finds RIKit, WordKit and WordLocalKit (Part V
    §5(e)(iii)).
- Through Part V: TateShafarevichFinitenessPartII (#45545) and the family's end goal,
  TateShafarevichFiniteness (main, revised by PR #9248). Its 2.5(b) names the matrix theory among the
  class arguments of its (J), in prose.
- Library consumers of GA and GB: local–global constructions of integral matrices, and interpolation
  through a separating family.

Not consumers: TorsionGridTransferMatricesPartIV (#45537), whose draws assume their right inverses, and
Part I.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, in the authors' repository
  openai/math at commit 25d68c0. Apache-2.0, recorded as `author-page`, certified. Locators (C2):
  Lemma 24.3 (p. 537), Definition 24.6 and Lemma 24.7 (p. 540), Lemma 24.8 (p. 541). It is
  machine-written and not refereed, and is used for §15's comparison only.
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit
  25d68c0. Apache-2.0, recorded as `author-page`, certified, keyed by `ShaAV/MX/RI/Kit.lean`. The other
  25 restated files and the three cited files were read at the same commit through the sources
  service. It is machine-written and unrefereed, read as text, and cited by file and declaration
  name. Nothing was built.
- Both are in `packages/TorsionGridTransferMatricesPartIII/sources.toml`, with the keys of the family's
  manifests (TorsionGridTransferMatrices, PreparationAtComplexPlaces). `sources check` reports 0
  problems.
- No book or paper is needed. The known results the routes apply are at their homes:
  EllipticCurveTorsorPointsPartII 1.1(c), LocalDifferentsThroughEmbeddings 3.6(b), SubspaceTheorem 0.4,
  Mathlib and Tau Ceti. Nothing is in `needs-references.toml`.

## Risks

- **R1. Unwritten suppliers.**
  - Every section from §2 on rests on board designs not yet written: LDTE, ECTP II, AAV I–IV,
    ArcsAndDiscs I–IV, SSA, AbelianTorsorPoints, AbelianTorsorPointsPartVI.
  - Part II is a claimed target with no brief. Its ids (C5) and its treatment of evalSlack (C6) may
    move. §§9, 13 and 14 rest on its (H1)–(H3), (E1)–(E4) and EvalKit.
  - EllipticCurveTorsorPointsPartII is blocked on the board. If its 1.1(c) changes, §2(b)–(c) follow it.
    - If it restricts n_p to positive values, (c) is unchanged.
    - (b) is not unchanged: with n_p = 1 its archimedean cost would grow with the primes of the
      targets. The Lean needs a cost independent of the targets. Then (b) keeps the filed route
      through ArithmeticTensorPrices 2.2 and 2.5 (on main), with ρ = r·abs(d_K)^(1/r) at the
      infinite places.
  - The section check will refuse signed citations of board-only suppliers. Use the bare form (C5).
- **R2. Thin acceptance test.** Ambient abelian varieties, packets, arcs and the classes are in
  neither library. So the headline and §§6–14 are not statable at the pins. Only C10's items are.
- **R3. Size.** Fourteen sections, five of them T2 with long routes (§§7(c), 8, 9(c), (e), 10(b), (d),
  13(b)). C1 allows no split of a section across ids. If a section must be split, split it by clause
  and keep the letters: 2.9 into (a)–(c) and (d)–(e), 3.10 into (a)–(b) and (c)–(d).
- **R4. Homonyms** (C8): down/up, frame, Price, Jet, Basis, Axis, tile/Fits, charge, separator,
  Tests, Short, Liouville, (G1)–(G3).
- **R5. Unrefereed sources.** M2 and the library are machine-written. Triage checked the restated
  statements against the Lean, not the Lean against the mathematics. The inequalities of the routes
  were recomputed (report).

### Notes for other designs

- **N1 (for TorsionGridTransferMatricesPartII).** This part takes Part II §2(a), (b) and §3(a)(4)–(5),
  (c), (e), (g), (h), (k)(2), (k)(4) by filed id; keep them.
  - Part II's §4 names "Part III §13" in its comparison with M2 Lemma 24.3. That is prose under
    Downstream consumers, never a *Needs:* entry, or a cycle arises.
  - State the uses of evalSlack in 2.3(g), (k) for every slack s with GrowthProps(X, s), so that no
    consumer needs the ε-choice (C6).
  - Compare Short(K, S, a) with ArithmeticTensorPricesPartII 8.4's c-short elements on a Relation line.
- **N2 (for TorsionGridTransferMatricesPartV).** Cite this part at 2.9(b)–(e), 3.13(a)–(b) and
  4.14(a)–(b). Short numbers and the evaluation matrices E_x are Part II's (Part II 1.2(b), 2.3(c)).
  Cite Part II for them directly, not "as taken in Part III".
- **N3 (for EllipticCurveTorsorPointsPartII).** This part takes 1.1(c) at n_p = 0 and n_p = 1 (C3). Keep
  n_p = 0 allowed, as the Lean's `n : Nat.Primes → ℕ` does.
- **N4 (for TorsionGridTransferMatrices, Part I).** Its C1 records "Part III cites §1(g) and §5".
  This part names Part I only in the family paragraph and has no *Needs:* edge to it. No id of
  Part I is constrained by this part.
