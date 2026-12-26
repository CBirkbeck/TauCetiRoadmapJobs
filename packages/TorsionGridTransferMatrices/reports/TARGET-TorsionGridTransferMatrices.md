# Triage report: TARGET-TorsionGridTransferMatrices (board issue #45534)

**Verdict: `design`, name TorsionGridTransferMatrices.** The roadmap is new. It is Part I of a
five-part roadmap whose Parts II–V are the open targets #45535–#45538. There is no merge and no
duplicate. The brief is `packages/TorsionGridTransferMatrices/target.md`.

## What the target is

The filing restates, as the collection's Lean has them (files under `ShaAV/`), the matrices of
jets on torsion grids that switches on an ambient abelian variety need:
- the finite interface ℛ(𝒜) on packs of power-series matrices at every level d | D, with
  truncation, heights, growth, records, localisation, steps, overlaps, and the record rings with
  their inverse lemma (§1);
- tiles and padding with exact rank counts, replication of packs, tables, directories and
  factories (§2);
- schedules of divisors, clearing by graded diagonal scalings, transmission and calibration to an
  archimedean kit (§3);
- the abelian workshop: wheel, rides, hubs, legs, chain, endpoints and bridges (§4).

Its headline (§5, T2) is: given ℛ(𝒜) and, for every marker type, a switch with all zones 0, an
abelian action datum has a matrix kit (`Raw.Theory.kit`).

## Searches

**Board.**
- Read every open target and design listed in the brief by its statement.
- Fetched the full issue texts read-only (`gh issue view`, kept in the job's scratch) of the
  targets that name the same family, files or objects:
  - #45535–#45538 (Parts II–V);
  - #45532–#45533 (EllipticJetMatrixKits I–II, claimed);
  - #45539–#45545 (SwitchActivationAndDetection I–VI, TSF II; copied from the scratch of the
    PreparationAtComplexPlacesPartIII triage);
  - #45463, #45465, #45453 (AbelianTorsorPoints VI, V, III designs);
  - #46270, #46360, #46405, #46449 (SimultaneousTranslatedFlags I–IV) and #46056–#46057
    (LiftedTorsionGridInterpolation I–II), which speak of torsion grids, tiles and clearing.
- Searched these texts for every restated file (`Cut`, `Press`, `FiniteAPI`, `Record`, `Tiling`,
  `Replicate`, `Table`, `Packing`, `Schedule`, `Clear`, `Transmit`, `Calibrate`, `Compare`, …,
  `Complete`, `Filler`) and for "TorsionGridTransferMatrices".
  - EJMK II restates files of the same names under `ShaFiniteness/Jets/`, the elliptic folder (its
    convention: J = SF/Jets). This filing's J is `ShaAV/SF/Jets`, the abelian folder. They are
    different files.
  - EJMK II calls this part's §4(c)–(g) its "abelian twins". It lists TorsionGridTransferMatrices
    as "compared, not needed" and says its §5 kit "is not a case of the abelian kit". So it is a
    comparison, not a supply edge.
  - EJMK II's own route to integral inverses is a unimodular reservoir (`J/TransferTrack.lean`).
    This part's record rings (`ShaAV/MX/Bridge/Record.lean`) are restated nowhere else.
  - Parts II–V cite this part by filed id. The census is in target.md C1.
  - Part IV cites §1(h)(ii)–(v); Part V cites §1(a)–(g) and §5.
  - SAD V cites §4(d) and §5 as inputs, (T-b) and §4(c), (e), (h) for the abelian forms. TSF II
    cites Part V only.
  - SimultaneousTranslatedFlags and LiftedTorsionGridInterpolation restate `RankCircuits/*` and
    `RankCircuits/Crystal/*`: internal arrays, frames, stamps of a spectrum, crystal filtrations,
    tiles of a degree. They are other objects.
- Read the briefs of the suppliers and siblings: PreparationAtComplexPlaces, PreparationAtComplexPlacesPartII,
  EllipticCurveEnvironmentsPartIV, AbelianTorsorPointsPartV, AbelianTorsorPointsPartVI,
  LocalDifferentsThroughEmbeddings, ExistenceOfInitialSquares, IndexBoundsOnSubquotients and EllipticCurveTorsorPoints.
  - PAC's brief puts "the construction of the kit matrices and the proof that a matrix kit exists"
    in EllipticJetMatrixKits and TorsionGridTransferMatrices, and counts this part as its consumer
    (§1(a), (f), §4(a)).
  - PAC II counts it as a consumer of §1(b)–(c), §2(b)–(c), and addresses N4 to it.
  - ECE IV counts it as a consumer of §1(a)–(b) (the jets).
  - Their section ids (filed number = minor id) give the table of target.md C4.
- `grep` of every `packages/*/target.md` for "TorsionGridTransferMatrices": only ECE IV, PAC, PAC II
  (as consumer) and TensorizationAndEdgeCollisions (citing Part V §4(c)). No supplier cites this
  part as an input, so there is no cycle.
- `board-packages-index.txt` lists no package under review. `merge-order/ORDER.txt` has no
  TorsionGridTransferMatrices and none of the board-only suppliers. EllipticCurveEnvironments (93),
  HyperfiniteLengthCategories (529), ArithmeticTensorPrices (546) and ControlledPermutationNetworks
  (590) are in it.

**Main and open roadmap pull requests** (`roadmaps grep --fixed -i --readme-only`).
- No match: "TorsionGridTransferMatrices", "torsion grid", "Taylor packet", "abelian action dat",
  "archimedean kit", "graded schedule".
- "matrix kit": only TateShafarevichFiniteness at PR #9248, README line 205–206, 2.5(b).
  - It names the classes of the collection's route to its (J), among them the matrix theory and the
    arena step, in prose. It says the classes "are named here and not unfolded" and plans none.
  - It is the family's end goal, a consumer through Part V.
  - The TateShafarevichFiniteness on main is the general reduction roadmap. Its README has no
    "matrix kit".
- "jet matri": ArithmeticInterpolationDeterminants (main), GenericDoublePointInterpolation (main),
  ResolutionOfSingularitiesCharacteristicZero. These are Hermite interpolation matrices of jets, other objects.
- "transfer matri": transfer-matrix methods in combinatorics, ergodic theory and VOAs. Other objects.
- "clearing denominators", "diagonal scaling", "spare", "locally invertible", "interpolating
  polynomial", "joint height", "adelic Minkowski": only unrelated uses. The adelic Minkowski
  lemma is ArithmeticTensorPrices 2.3 (main) and GlobalFields 4.2, which is the filing's background
  citation.
- `roadmaps overlaps TorsionGridTransferMatrices`: no such roadmap on main or in an open pull
  request.
- `roadmaps resolve` on target.md flags only EllipticJetMatrixKits and EllipticJetMatrixKitsPartII (claimed
  board targets, not yet roadmaps). That is R1 of the brief.

**Owners found and used.**
- JetSchemesAndArcSpaces 0.1 (main): truncated polynomial rings over every commutative ring, and power
  series determined by their truncations (`PowerSeries.trunc`). It is the filing's citation for §1(a).
- ArithmeticTensorPrices 2.3 (main): small scalars of prescribed local sizes, with the closed case. It is
  the background of §3(b). The route uses LocalDifferentsThroughEmbeddings 3.8(d′), the class-free small
  element that LDE's brief (G1) adds.
- LocalDifferentsThroughEmbeddings 3.6(c) (its G3): the comparison of the collection's normalisation with
  Mathlib's, which §1(b)'s height comparison needs beside EJMK II §1(b).
- EllipticJetMatrixKitsPartII §1(b) (issue #45533): h_aff of a K-matrix ≤ b iff the witness condition. §1(b)
  here reduces the complex case to it, as filed.
- EllipticJetMatrixKitsPartII §4(h) is "The gauge bridge"; it contains the row certificates
  (`J/RowCert.lean`), as the filed (T-c) says.

**Libraries** (pins of `lake-manifest.json`), all present:
- Mathlib:
  - `PowerSeries.trunc` (`RingTheory/PowerSeries/Trunc.lean`:52), `PowerSeries.X_pow_dvd_iff`
    (`RingTheory/PowerSeries/Basic.lean`:512), `PowerSeries.isUnit_iff_constantCoeff`
    (`RingTheory/PowerSeries/Inverse.lean`:91);
  - `IsNilpotent.isUnit_add_left_of_commute` (`RingTheory/Nilpotent/Basic.lean`:80);
  - `Valuation.valuationSubring` (`RingTheory/Valuation/ValuationSubring.lean`:434),
    `Valuation.mem_unitGroup_iff` (:907);
  - `Matrix.GeneralLinearGroup` (`LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean`:43),
    `Matrix.isUnit_iff_isUnit_det` (`LinearAlgebra/Matrix/NonsingularInverse.lean`:125);
  - `Matrix.rank_diagonal` (`LinearAlgebra/Matrix/Rank.lean`:435), `rank_mul_eq_left_of_isUnit_det`
    (:282), `rank_mul_eq_right_of_isUnit_det` (:301), `rank_mul_le_left` (:194), `rank_reindex`
    (:375);
  - `Matrix.Pivot.exists_list_transvec_mul_diagonal_mul_list_transvec`
    (`LinearAlgebra/Matrix/Transvection.lean`:677), `Matrix.det_blockDiagonal`
    (`LinearAlgebra/Matrix/Determinant/Basic.lean`:639);
  - `Ring.inverse` (`Algebra/GroupWithZero/Units/Basic.lean`:86), `IsUnit.map_ringInverse`
    (`Algebra/GroupWithZero/Units/Lemmas.lean`:32), `Pi.isUnit_iff` (`Algebra/Group/Pi/Units.lean`:34);
  - `PadicComplex` (`NumberTheory/Padics/Complex.lean`:141).
- Tau Ceti:
  - `TauCeti.absoluteLogHeightAff` (`NumberTheory/Height/ProjectiveTuple.lean`:318, namespace
    `TauCeti`), `TauCeti.absoluteLogHeightAff_comp` (:334);
  - `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (`LinearAlgebra/Matrix/Rank.lean`:723), over a field, two
    blocks.
- Searched and absent:
  - The rank of `blockDiagonal` with n equal blocks. Grep for "rank" with "blockDiagonal" in both
    libraries finds only Tau Ceti's `blockDiagonalPart` (another object). The Lean's route through
    transvections does not need it.
  - An R-algebra map R⟦X⟧ → R[X]/(X^k) under any name. Mathlib has `trunc` (to R[X], linear) and
    `trunc_trunc_mul`, not the algebra map. So §1(a) defines it, as filed.
  - The unit criterion for a subring of R^I containing constants (G1). Mathlib has only `Pi.isUnit_iff`
    for the whole product.
- Neither library has packs, tables, schedules of divisors, record rings, arenas, switches or
  operators over K[Gate].

## Checks against the sources

**The library (OAI26lib, openai/math at 25d68c0).** I fetched all 35 files the filing names through
the sources service: 30 restated and 5 cited. The extraction lines are the file lines + 4.
- File lengths: `FiniteAPI` 242, `Tiling` 271, `Replicate` 286, `Schedule` 325, `Clear` 175,
  `Calibrate` 198, `Record` 157, `Cut` 60, `Press` 26, `Complete` 35, `Wheel` 176, `Drive` 156,
  `Compare` 147, `LocalPaths` 175, `MatrixKit` 141, `ArchKit` 87. Every filed `file:line` range
  lies inside its file (e.g. `FiniteAPI` 70–240, `Schedule` 38–322, `Complete` 15–33).
- No file contains `sorry` or `axiom`.
- Every declaration named on the filed Source lines of §§2–5 exists in its file (checked
  mechanically, file by file). For example `hub` is at `Wheel.lean`:88 and `Raw.Theory.kit` at
  `Complete.lean`:28, as filed.
- Statements compared with the Lean:
  - `Based`, `Cost`, `SeriesCost`, `SlopedCost`, `Records`, `LocalGL`, `FitsPad`, `Shape`,
    `Domain`, `Pack`, `charge`, `Static`, `Localized`, `TestLoc`, `Margin`, `Step`, `Overlap`,
    `SolCost`, `SolPath`, `SolBridge`, `Solid`, `Correct` and `Theory` (`FiniteAPI.lean`) match
    §1(b)–(g) clause by clause.
    - charge(∗) = X^33, charge(i) = D²/P^(C+200A).
    - (gl) holds at every pad over p or a hot prime.
    - Theory quantifies over d with `NeZero d` and d | D.
  - `terms`, `terms_unit` (the induction with y + (1 − x·y)·c), `cuts`, `cuts_unit` and `inverse`
    (`Record.lean`) match §1(h). `terms_unit` and `inverse` assume `{K : Amb}` only (G2).
  - `Tile.pad` (`Tiling.lean`) is `reindex` of `fromBlocks (blockDiagonal (fun _ => M)) 0 0
    (diagonal d)`. The algebraic laws hold over `Zero`/`CommRing`, the rank over `Field`, as filed.
  - `Schedule.pay` (`Clear.lean`, file line 41) is `(can_pay D).choose`. `can_pay` uses the instance
    `placeAPI` (`RankCircuits/Place/Complete.lean`:84) and `Divisor.small`. This gives C6 and C4.
  - `Directory.tor` and `Directory.formal` (`Calibrate.lean`) are `Classical.epsilon`. `calibration`
    is a theorem ∃ J, B.Matches J (C6). `Theory.directory` (`Packing.lean`) uses `Classical.choice`
    inside a proof of `Nonempty (Directory A)`, which is harmless.
  - `variable` lines (G2): `Schedule.lean` has `{K : Amb} [NumberField K]` throughout. `Clear.lean`
    adds `[IsGalois ℚ K]` only before `localizes`. `Transmit.lean` adds it only before tables
    (`Cost.tag`, `SeriesCost.probe` precede it). `Calibrate.lean` adds it only after `Cost.quote`,
    `SlopedCost.quote`, `Late` and `eventually_late`. `Record.lean` has `{K : Amb}` with no
    `NumberField`. `Tiling.lean` is over any ring or field.
  - `Raw.Theory.kit` (`Complete.lean`): from `h : Raw.Theory D.arena` and
    `idle : ∀ M, ∃ S, S.z = 0` it gives `Nonempty (MatrixKitV D)`, through `h.directory`,
    `B.calibration`, `B.factory` and `W.hub`. This matches §5.

**The manuscript (OAI26TSF, `paper.pdf` at 25d68c0).** Printed pages equal page positions. Running
heads read at OAI26TSF lines 26773 (p. 536), 26928 (p. 539), 28450 (p. 569), 28597 (p. 572).
- The TOC (lines 730–732): §24 "Taylor expansions at torsion points and their translates" p. 536,
  §25 p. 545, §26 p. 562.
- Lemma 24.5 "Clearing denominators in the evaluation matrices" (line 26935, p. 539) clears both
  matrices with one nonzero algebraic integer. The filed comparison of §3 holds.
- §26.4 (line 28451), Definition 26.7 (line 28458) and Lemma 26.8 (line 28489) are on p. 569.
  - The product of gate-conjugated transfers A_ℓ = S_β⁻¹ C S_β, T = ∏ A_ℓ is at line 28478 (p. 569).
  - The change of pole at level D is at line 28505 (p. 570).
  - The decomposition into 2g axis arcs with the telescoping product is at line 28560 (p. 571).
  - The change of centre of the coarse jet is at line 28580 (pp. 571–572).
  - "at most 2g·P^(A∗) ordinary ratios" is at line 28610 (p. 572).
  - The translation by the torsion endpoints, with the coarse change of frame by multipliers of
    finite cost and exact ordinary shifts, is at line 28619 (p. 572). The proof ends before §26.5
    (line 28634).
  - The filed comparison of §4 ("M2") holds.
- The filed "l.N" numbers (l.25855 for Lemma 24.5, l.27318 and l.27349 for Definition 26.7 and
  Lemma 26.8) do not match the service's text (lines 26935, 28458, 28489). They are not locators
  (target.md C2).

**Inequalities recomputed** (filed T1 routes):
- (T-a), at ∗: j·X^33 ≤ 2n·s·L^5·X^33 ≤ n·s·X^38 iff 2L^5 ≤ X^5.
- (T-a), at an ordinary i: j·D²/P^(C+200A) ≤ 2n·s/P^(200A) ≤ n·s/P^A iff 2P^A ≤ P^(200A). Both
  hold as filed.
- §3(b) scalings: 2·deg cap + k·overhead ≤ 2((j + k)B + H) + k·overhead ≤ b, as in
  `debt_scaling`.
- §3(d), torsion, with deg coin = 0 and overhead ≤ j, j ≥ 1:
  - localisation: 2(j + 1)L^900 + 2j ≤ 6jL^900 ≤ jL^3500 ≤ j(L^3505 − L^3500) for L ≥ 2;
  - scalings: 2(j + 1)L^900 + j ≤ j(4L^900 + 1) ≤ jL^1000 for L ≥ 3;
  - bound: 2j ≤ j(L^1000 − L^900).
- §3(d), formal, with k, j, deg coin, overhead ≤ τ_F:
  - localisation: τ_F(L² + 4) ≤ τ_F(L^5 − 1) iff L² + 5 ≤ L^5, true for L ≥ 2;
  - scalings: (j + k)L²/2 + 2j + k·overhead ≤ (j + k)(L² + overhead) for L² ≥ 4;
  - bound b = L²: 4j ≤ j(L² − L²/4) iff L² ≥ 16/3.
  - j ≤ τ_F(j) since τ_F(j)/j = P^(2B−C)·L^3000 and 2B = 4·10^8 > C = 2·10^7.
- §4(c): s·X^38 + cap·(s/cap) = s(X^38 + 1) ≤ s·X^39 for X ≥ 2.

No error found.

## Why the verdict

- **Not a merge.** No open target or design plans the interface, padding, tables, graded clearing,
  record rings or the abelian workshop.
  - Parts II–V, SAD V and TSF II consume this part.
  - PAC I–II, ATP V–VI, ECE IV, LDE, EIS, IBS and ECTP supply it.
  - EJMK I–II build the elliptic kit from other files. Its §4 has the "abelian twins" here only as
    a comparison. §§1–3 have no elliptic counterpart, and the filing's §4(h) shows that the elliptic
    form is not the case g = 1.
  - Sharing suppliers and an area is not overlap.
- **Not a duplicate.** Nothing on main, in an open pull request, in a board package or in the
  libraries states these objects. TateShafarevichFiniteness PR #9248 names the downstream class in prose
  only.
- **Not a Part II.** It extends no existing roadmap in one direction. It is Part I of the
  five-part roadmap filed together, as filed.
- **Generality.** G1 (the abstract unit and inverse lemma) and G2 (no Galois hypothesis where the Lean
  has none) are stated beside the filed clauses. The rest is stated at the generality the Lean and
  the sources support.

## Sources and missing texts

- `packages/TorsionGridTransferMatrices/sources.toml` has OAI26TSF and OAI26lib, both `author-page`,
  certified, with the family's keys. `sources check` reports 0 problems.
- No book or paper is cited. No text is missing; `needs-references.toml` was not written. Nothing in
  this triage depends on a missing text.

## Untrusted text

No fetched page, issue or file contained an instruction to the agent. Nothing suspicious to quote.
