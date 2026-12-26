# Triage report: TARGET-TorsionGridTransferMatricesPartII (board issue #45535)

**Verdict:** `part-ii`. **Name:** TorsionGridTransferMatricesPartII. **Base:**
TorsionGridTransferMatrices (board design #46539). The brief is
`packages/TorsionGridTransferMatricesPartII/target.md`.

## Why this verdict

- The target restates 28 files of the collection's Lean under `lean/OAI/NumberTheory/ShaAV/MX/`
  (sizes, packing, layout, the cone calculus, short numbers, and the evaluation files `MX/Eval/*`).
  No roadmap on main, no open roadmap pull request and no board package restates them.
- It continues Part I (TorsionGridTransferMatrices) in one direction:
  - It uses Part I's matrix vocabulary through (T-a): joint height, series and sloped growth
    (Part I 1.1(b)), and shapes, FitsPad and Pad(g, j) (1.1(c)).
  - Part I's brief lists this part as a consumer and imports nothing from it.
  - Parts III–V consume this part by filed id.
  - So it is "TorsionGridTransferMatrices, Part II", as filed. The other Part IIs of this family on
    the board take the same verdict with a board-design base (EllipticJetMatrixKitsPartII,
    PreparationAtComplexPlacesPartII, AbelianTorsorPointsPartV).
- It is not a merge. No open target or design plans its objects (below). It is not narrower than
  Part I's design: it plans a disjoint theory.
- It is not a duplicate. Neither the libraries nor any roadmap own these statements.

## Searches

**Board packages** (`packages/*/filed.md`, `packages/*/target.md`). I searched for the restated files
(`MX/Eval`, `MX/Sizes`, `MX/Cone`, `RI/Short`, `MX/Packing`, `MX/Layout`, `MX/Dimension`) and for the
objects (`EvalKit`, `AtomBound`, `evalSlack`, `GrowthProps`, `frameEval`, `staticEval`, `pathEval`).
- The only other hit is AbelianTorsorPointsPartVI. It restates `MX/Eval/Pole.lean` and `MX/Setup.lean`,
  the pole condition and dynamical data (its 2.4). Those are suppliers here ((T-b)), not overlap.
- `PolynomialsInWittCoordinatesPartII` matched on `NumberFieldAtomBounds`, a homonym.
- I read the near neighbours' briefs and filed texts by object:
  - *EllipticJetMatrixKits I–II* restate `ShaFiniteness/Jets/*`, elliptic Taylor packets on a theta
    model, from other files. Neither cites this part, and this part cites neither.
  - *AbelianTorsorPoints I* restates `SAV/Taylor/{PacketKit, Frame, Good, …}`. Its "packets" are a
    prescription class at a good pad, and its "frames" are pairs (z, i) at a pad. Those are homonyms
    (brief C8).
  - *SmallSectionsOnAmbientAbelianVarietiesPartII* restates `SAV/NN/Packet`, the packet map onto
    K^Index of a spanning set (its §10, design id 3.10). That is another object.
  - *SmallSectionsOnAmbientAbelianVarietiesPartIV* restates `SAV/Seed/*`, sections pulled back by [n]
    with fees. That is another object.
  - *ArcsAndDiscsOnAmbientAbelianVarietiesPartIV* restates `MX/Path/*` (MXP): increments, axes,
    admissibility and PathKit. It is a supplier. Its brief (C1, Consumers) lists this part as a
    consumer of 1.1(c)(4), 2.2(a)–(e), 3.3(a), (g), 3.4(c)–(d), 3.5(a)(1), (4), (5), 3.5(b)–(c).
  - *Part I* restates `SF/Jets/*`, `MX/Cut`, `MX/Bridge/Record`. It is the base.
- `board-packages-index.txt` lists no package of this family under review.

**Open targets without a file** (the board list). Parts III–V (#45536–#45538): I read their issue
texts read-only and kept them in the job's scratch. They plan right inverses, the word calculus, the
separator, draws, localisation, bridges, the change of centre and the instances. They cite this part:
- Part III: §2(a), §2(b), §3(a), §3(a)(4)–(5), §3(c), §3(e), §3(g), §3(h), §3(k)(2), §3(k)(4), and
  evalSlack;
- Part IV: §§1–3, §3(e), §3(g), and bound(evalSlack(X)) ≤ L in its "room";
- Part V: §1, §1(a)(1)–(3), §1(c), §1(e), §2(b), §3(a), §3(c), §3(g)–(k), §3(h), §3(j)(1), §3(k)(2),
  and evalConst and evalSlack.

They are consumers. I also read SwitchActivationAndDetection I–VI (#45539–#45544) and
TateShafarevichFinitenessPartII (#45545). Only SAD V and TSF II name the family, and only Part I and
Part V. None cites this part directly.

**Main and open roadmap pull requests** (`roadmaps grep`):
- `EvalKit|evalSlack|AtomBound|GrowthProps`: one homonym hit (`NumberFieldAtomBounds` in
  PolynomialsInWittCoordinatesPartII, #7273).
- `Taylor packet`: no match.
- `TorsionGridTransferMatrices`: no match.
- `frameEval|staticEval|pathEval|atomEval`: only `pathEval` in TimeReversalOfMarkovChains and
  QueueingNetworksAndReversibility (path maps of Markov chains).
- `pole budget|proximity budget`: only PainleveEquations (another object).
- `ShaAV/MX`: only TateShafarevichFiniteness (PR #9248) line 205, which names `ShaAV/NoSimpleBad.lean`
  for its (J). It plans none of this.
- `roadmaps overlaps TorsionGridTransferMatricesPartII`: no such roadmap on main or in an open pull
  request. The name is free. `merge-order/ORDER.txt` holds none of the family except
  EllipticCurveEnvironments (an indirect supplier).

**Main roadmaps the filing cites** (read at main):
- GlobalFields 3.1, "The idele norm and the product formula";
- ArithmeticTensorPrices 2.1, which has Σ_v n_v·log₂|x|_v = 0;
- HeightsRationalPointsAndObstructions 0.19 (Néron–Tate heights), 0.20 (positivity), 0.25 (quartic
  duplication).

All exist and say what the filing uses them for.

**Libraries** (pinned Mathlib and Tau Ceti).
- Present:
  - `MvPowerSeries.rename` (`RingTheory/MvPowerSeries/Rename.lean`:114);
  - `MvPowerSeries.subst` (`RingTheory/MvPowerSeries/Substitution.lean`:217), with `HasSubst.sumElim`
    (:139) and `HasSubst.uncurry` (:146);
  - the inverse over a field: `Inv` instance at `RingTheory/MvPowerSeries/Inverse.lean`:192,
    `mul_inv_cancel` :235, `mul_inv_rev` :254, `inv_pow` :274, `isUnit_iff_constantCoeff` :135. The
    collection's `series_inv_mul` (`MX/Eval/Affine.lean`) is proved from `mul_inv_rev`;
  - `MvPolynomial.IsHomogeneous.eval_smul` (`RingTheory/MvPolynomial/Homogeneous.lean`:345), used by
    the collection's private `scale` in `MX/Cone.lean`;
  - `Nat.choose_le_pow_div` (`Data/Nat/Choose/Bounds.lean`:37), `Nat.choose_add_le_add_one_pow` (:63,
    used in `MX/Dimension.lean`), `Nat.ascFactorial_eq_factorial_mul_choose`
    (`Data/Nat/Choose/Basic.lean`:260), `Nat.add_one_mul_choose_eq` (:133), `Nat.choose_le_choose`
    (:353), `Nat.pow_succ_le_ascFactorial` (`Data/Nat/Factorial/Basic.lean`:278);
  - `Real.add_one_le_exp` (`Analysis/Complex/Exponential.lean`:659), `Real.tendsto_exp_div_pow_atTop`
    (`Analysis/SpecialFunctions/Exp.lean`:260).
- Compared: `MvPowerSeries.gaussNorm` (`RingTheory/MvPowerSeries/GaussNorm.lean`) is a supremum of
  weighted coefficients (v(coeff t f)·Π c_i). It is not Gauss_w, a supremum of values on a polydisc
  at a world. They agree at finite worlds (ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §2(a)).
- Absent (searched by object):
  - the iterate law for a family of homogeneous polynomials (G2): Mathlib has only the one-step
    scaling;
  - a packing lemma with monotone pages (§1(d)), under any name;
  - the curried identification ℂ⟦σ ⊔ τ⟧ ≅ ℂ⟦σ⟧⟦τ⟧ (only substitution lemmas, `sumElim` and
    `uncurry`); it is cited from ArcsAndDiscsOnAmbientAbelianVarietiesPartIV 2.2(d)–(e);
  - ambient abelian varieties, law data, formal arcs, worlds with Gauss bounds, and the classes.
  These are neither in Mathlib nor in Tau Ceti. Tau Ceti uses `PadicComplex` in several files but
  has no worlds of ℂ in this sense.

## Checks against the sources

**The library (OAI26lib, openai/math at 25d68c0).** I fetched through the sources service all 28
restated files and the 15 cited files (43 files, `author-page`). The extraction lines are the file
lines + 4.
- File lengths (file lines), among others: `Sizes` 170, `Dimension` 144, `Packing` 187, `Layout`
  132, `Cone` 108, `ConeInf` 45, `RI/Short` 110, `Eval/Defs` 46, `Eval/Basic` 154, `Eval/Affine`
  113, `Eval/Kit` 101, `Eval/Proof` 149, `Eval/Cost` 100, `Eval/Short` 82.
- Every filed `file:line` range lies inside its file. Every declaration named on the Source lines is
  at its filed line. For example:
  - `dF_lt` at `Sizes.lean`:129;
  - `card_idx` :86, `card_slot` :103, `card_slot_bound` :116 and `dimension_bound` :129 in
    `Dimension.lean`, with `X.hilbert_upper` used at :136;
  - `pack` :99 and `fitsPad` :145 (`Packing.lean`); `shape` :25 and `fit` :116 (`Layout.lean`);
  - `dot` :23, `step` :26, `iter` :29 and `pair` :32 (`Cone.lean`); `step_coord` :23,
    `pair_coord` :26 and `iter_coord` :34 (`ConeInf.lean`); `Short` :24 (`RI/Short.lean`);
  - `frameEval_atom` :67, `frameEval_affine` :70, `transition_succ` :97;
  - `gauss_homogeneous` :23, `Control` :33, `sharpen` :63, `reciprocal` :71, `ratio` :80;
  - `baseSlack` :38, `Budget` :42, `evalRate` :47, `proximity` :61;
  - `Enough` :27, `PeakBound` :70, `of_coord` :98; `add` (`Add.lean`:74), `iterate`
    (`Iterate.lean`:50), `frame_atom` (`Local.lean`:81);
  - `AtomBound` :35, `GrowthProps` :49, `evalSlack` :63, `EvalKit` :67 (`Kit.lean`);
  - `exists_start` :43, `enlarge` :59, `path` :75, `bound` :86, `props` :113, `evalKit` :146
    (`Proof.lean`);
  - `nsmul_packetPoint` (`Arithmetic.lean`:64); `atom_sum_le` (`LocalSum.lean`:24);
  - `cost_of_short` :22, `BothCosts` :51; `Pole.costs` :41, `cost_static` :56, `cost_axis` :72,
    `cost_path` :84.
- No file contains `sorry` or `axiom`. I counted mechanically, file by file.
- Statements compared with the Lean:
  - `AtomBound`, `GrowthProps` (five fields `le`, `atom`, `adm`, `packet`, `path`) and `EvalKit`
    (one field, `[X.Standard] [X.Algebraic] [NeZero X.g]`) match §3(g) clause by clause
    (`Kit.lean`:35–68). Lean locators in this section are file lines.
  - `evalSlack X := Classical.epsilon (GrowthProps X)` (`Kit.lean`:63). `evalConst X :=
    rateConst X (evalSlack X) X.e` and `axisSlope X b l := evalSlope X b l (evalSlack X) 0`
    (`Slope.lean`:34–45). Hence brief C5.
  - `evalKit [NNTheory] [MetricKit] [PathKit] : EvalKit` over the section's `[NNData]`
    (`Proof.lean`:29, :146). `Start.props` assumes `[X.Standard] [X.Algebraic]` and no `NeZero
    X.g` (`Proof.lean`:113). This is the filed "also when g(X) = 0".
    - MetricKit enters through the section variable before `path` and `bound` (`Proof.lean`:73).
    - The route uses `X.param.gauss_inc` ((Q3)), `X.param.adm_axis` ((Q2)), `Adm.uniform` ((Q4)) and
      `X.param_defined` (NNTheory (3)).
  - `Budget` is `1 ≤ D ∧ size_w(y) ≤ slack_X(w)·D·|b·y|_w` (`Budget.lean`:42–44), and
    `evalRate s l w D = s(w)^(l+1)·D`, as filed.
  - `pack` gives an embedding `I ↪ Fin c × Fin j` with (i) and (ii) under the level-set hypothesis
    (`Packing.lean`:99–102), as filed. `fitsPad` matches the Consequence.
  - `Short` has the three fields `mem`, `integral` (every pad e : ℂ ≃+* ℂ_p with p ∉ S) and `bound`
    (every world) (`RI/Short.lean`:24–27). `sum'` and `sum` match the last two rules.
  - `cost_of_short` assumes `S.Finite` and `0 ≤ a`, for any `K : Amb` (`CostAux.lean`:22–24).
    `BothCosts` matches §3(j)(2).
  - The sizes take `A : DynData X` and use only `A.u` and `A.dim`. For example `T`, `rate`, `defect`
    test `2^l = A.u.D`, and `rate` is `20 * A.u.dim`. Hence G1.
  - `Cost`, `SeriesCost` and `SlopedCost` (`SF/Jets/FiniteAPI.lean`:38–51) are defined for
    `{I J : Type}` with no finiteness. Hence C11 and N1.

**The manuscript (OAI26TSF, `paper.pdf` at 25d68c0).** Printed pages equal page positions. Running
heads were read at OAI26TSF lines 26824 (p. 537), 26978 (p. 540), 27376 (p. 548) and 27429 (p. 549).
- Definition 24.1 "Taylor packet" (line 26811, p. 536) has the index set Σ_(i<g) α_i + α_g/e < J − g,
  and the packet in the parameters composed with [d]. This is as filed.
- Lemma 24.3 (line 26835, p. 537) has m = d^(2g)·e·C(J − 1, g), N = d^(2g)·e·J^g/g! and
  m/N = Π_(i=1..g)(1 − i/J), with surjectivity proved up a flag. With H for J − g this is the filed
  count, since C(H − 1 + g, g) = C(J − 1, g).
- Definition 24.4 (line 26923, p. 538), Lemma 24.5 (line 26935, p. 539; one nonzero algebraic integer
  clears both matrices) and Lemma 24.7 (line 26991, p. 540, in §24.3) are as the filing compares.
- §25.2 (line 27381, p. 548) and display (25.5) (line 27463, p. 549) give the orders J·L and (J + m)·L
  up to o(n). This is as filed.
- The filed "l.N" numbers (l.25737, l.25759, l.25845, l.25855, l.25909, l.26283, l.26363) do not match
  the service's text (lines 26811, 26835, 26923, 26935, 26991, 27381, 27463). They are not locators
  (brief C2).

**Supplier clauses read** (filed texts on the board):
- ArcsAndDiscsOnAmbientAbelianVarieties §4(c) (Cauchy's estimate), §11(c) (Idx(ω, n)) and §15(d)
  (#Idx(ω_(z,e), em − 1) = e·C(m − 1 + g, g) for m > 0, also with weight 1 at g − 1).
- SmallSectionsOnAmbientAbelianVarieties §8(a) (wt, e, param, slack), §8(d)(2) (upper Hilbert bound)
  and §8(d)(3) (param defined over F).
- AmbientAbelianVarietiesPartII §4(b) (law data; M_(n,i) homogeneous of degree n² with value
  ν_n(x)·coord_i(nx); A_(i,j) of degree 2).
- AmbientAbelianVarietiesPartIII §1 (slacks, bound, arch), §3 (size, peaks), §6(b)–(c) (slack_X,
  weight_w, height as choices; MetricKit) and §10(b)–(c) (height(nx) = n²·height(x), height ≥ 0).
- AmbientAbelianVarietiesPartIV §1 (Gauss_w), §2 (augmented algebras, R-points, form) and §3 (parameters,
  formal arcs).
- ArcsAndDiscsOnAmbientAbelianVarietiesPartII §8 (ν_n(p), π(p, q); units; M_(2,i)(p) = ν_2(p)·(2p)_i;
  the ν_(mn) law in (d)), §9 (conjugation and rationality) and §19 (SmoothKit instance).
- ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §1(a)–(b), §2(e) (Schwarz), §4(d) (inverse bound) and
  §14 (DiscKit under SmoothKit and MetricKit).
- ArcsAndDiscsOnAmbientAbelianVarietiesPartIV §5(a)(1)–(5), §5(b), §5(c). These give (Q1)–(Q3) and
  the axes, as the filing takes them.
- LocalDifferentsThroughEmbeddings §10 (worlds, loss_w), §11 and §12 (asum).
- AbelianTorsorPointsPartV §1 (t = i·dim(u), so dim(u) ≤ t; log P ≤ L^1.000001; D = P^B) and
  EllipticCurveTorsorPoints §1(a) (A = 2000, B = 2·10^8, X = 2^t, P = X^100, L = 100·t·log 2).
  Together they give (T-b): 2^(100τ) ≤ P, since the abelian P is the base P with t(1 + n) for t.
- AbelianTorsorPointsPartVI's brief: 1.1(b) (#Grid_n(m) = m^(2n)), 1.2(a) (dF = r^5) and 2.4(a)–(b)
  (Pole; dynamical data).

The design ids in brief C3 come from each supplier's own C1 (filed § = minor id), read in its
target.md.

**Inequalities recomputed** (filed T1 routes, and the T2 exponents):
- §1(a)(1): l·log 2 ≤ B·log P ≤ B·L^1.000001 ≤ L^1.01, as B/log 2 ≤ L^0.009 for L ≥ 100·e^(10^100)·log 2.
- §1(a)(2): P ≥ L (P = 2^(100t(1+n)) ≥ 100·t·log 2), so P^(200A) ≥ L^100.
- §1(a)(4): full levels give L/T ≤ L·P^(−200A) ≤ P^(−190A) ≤ L^(−90), using L ≤ P^(10A) and P ≥ L.
- §1(a)(6): with a = T ≥ 100 and b = t ≥ 10, 0.3ab − a − 20b ≥ 100(0.3b − 1) − 20b = 10b − 100 ≥ 0.
  Then 0.7y ≤ 0.7ab + 0.7a ≤ ab − 2b, since a + 20b ≥ 0.7a + 2b.
- §1(a)(7): N = eH − 1 ≥ 0.7ey − 1 ≥ ey/2 once ey ≥ 5, which holds for H ≥ 10.
- §1(c):
  - (T + 10)T ≤ (T + 24)(T − 2) ⟺ 12T ≥ 48;
  - 48g ≤ 48τ ≤ 100τ·log 2 = L;
  - exp(δ/2) ≤ 1/(1 − δ/2) ≤ 1 + δ on [0, 1], since (1 + δ)(1 − δ/2) = 1 + δ(1 − δ)/2;
  - H^g ≤ H(H + 1)⋯(H + g − 1) = g!·C(H − 1 + g, g).
- §1(d): count(q(x) + m + 1) ≤ count(q(x) + 2m) for m ≥ 1, and count(k + d) ≤ count(k) + c·d/2. Then
  pos(y) < pos(x) + cm gives ⌊pos(y)/c⌋ ≤ ⌊pos(x)/c⌋ + m, and #I ≤ rank(x) + cm gives page(x) + m ≥ j.
- §1(e): 2jg·C(k + g − 1, g − 1) ≤ H·C(H + g − 2, g − 1) ≤ (H + g − 1)·C(H + g − 2, g − 1) = g·C(H − 1 + g, g),
  the last by `Nat.add_one_mul_choose_eq`.
- §3(f)(4): Λ^(4^l·m)·(Λ²·D·Λ^(6(4^l − 1)))^m·Λ^n·(Λ²·D)^n = Λ^(7·4^l·m − 4m + 3n)·D^(m+n), which is at
  most (Λ^7·D)^(4^l·m + n) since D ≥ 1.
- §3(g): the exponents are l + 7 → l + 35 → l + 63 (= (l + 7) + 28 + 28), and l + 63 + 28l + 6 = 29l + 69 ≤
  100(l + 1). The packet field needs l + 35 ≤ 100(l + 1).
- §3(i)(1): 2(4^l·m + n) + d + k ≤ (m + n + k)(e′ + 4), from 4^l·m + n ≤ 2(m + n) and d ≤ e′(m + n).
- §3(i)(2): (l + 1)α + 3β + h ≤ (α + 3β + 1)(l + 1 + h) for α, β, h ≥ 0.

I found no error.

## Sources and requests

- OAI26TSF and OAI26lib were fetched through the service and recorded in
  `packages/TorsionGridTransferMatricesPartII/sources.toml`. They use the family's keys, with
  status `certified` and licence class `author-page`. The OAI26lib key is `ShaAV/MX/Eval/Proof.lean`.
  The 43 fetched files went into a scratch manifest, so the package manifest keeps one OAI26lib key.
- No book or paper is cited, and nothing was missing. No `needs-references.toml` was written.

## Untrusted text

No fetched page, issue or file contained an instruction to the agent. Nothing suspicious to quote.
