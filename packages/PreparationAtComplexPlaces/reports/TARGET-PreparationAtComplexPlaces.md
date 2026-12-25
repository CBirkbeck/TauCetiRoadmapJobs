# Triage report: TARGET-PreparationAtComplexPlaces (board issue #45485)

**Verdict: `design`, name PreparationAtComplexPlaces.** The roadmap is new. It is Part I of a
three-part roadmap whose Parts II and III are the open targets #45486 and #45487. There is no merge
and no duplicate. The brief is `packages/PreparationAtComplexPlaces/target.md`.

## What the target is

The filing restates, as the collection's Lean has them:
- the records of a switch (§1): localisation, the archimedean kit, action data and dyadic sizes,
  layouts, the two tests, pool and workshop, and the matrix kit, in an elliptic and an abelian form;
- the transport of flags (§2): spectral blocks, containment, warps and leakage;
- the calculus of paints, tickets, brackets, tiles, tapers, prisms, holes and lanterns at the
  complex places (§3);
- operators on ports (§4).

It has no headline. The roadmap's headline is Part III §6(c).

## Searches

**Board.**
- Read every open target and design listed in the brief by its statement.
- Fetched the full issue texts (read-only `gh issue view`, kept in the job's scratch) of the targets
  that name the same family or files: #45486, #45487 (Parts II, III); #45532–#45533
  (EllipticJetMatrixKits); #45534–#45538 (TorsionGridTransferMatrices); #45539–#45544
  (SwitchActivationAndDetection); #45545 (TSF-II).
- Searched them for every restated file (`J/ArchKit`, `J/Pool`, `J/MatrixKit`, `A/Pass`, `A/Paint`,
  …, `RC/Glaze/{Lantern, Column}`) and for "PreparationAtComplexPlaces".
  - None restates a file of this target.
  - Part II, TGTM I and V and SAD V name some of the files "for the forms taken".
  - Nine targets cite this part by filed §k(x). The census is in target.md C1.
- Searched every `packages/*/{filed,target}.md` and `design/README.md` for `Glaze`.
  - RestrictionSpacesOfStations restates `RC/Glaze/{Guard, Trim}`, the guards this part cites.
  - `Lantern` and `Column` are restated nowhere.
- Searched them for "PreparationAtComplexPlaces": only this package names it. No supplier cites it,
  so there is no cycle.
- `board-packages-index.txt` lists no package under review.

**Main and open roadmap pull requests** (`roadmaps grep --fixed -i --readme-only`).
- No match: "PreparationAtComplexPlaces", "ArithmeticSystemsOnShiftedLattices", "shifted Hadamard",
  "archimedean kit", "matrix kit", "dyLen", "colour palette"/"color palette", "bracket of a family".
- Hits that are other objects:
  - "Localizes" (52 roadmaps, ordinary localisation);
  - "workshop" (bibliography only);
  - "spectral block" (PadicFamilies, HigherHidaAndColemanTheory, BabaiInvariantGroups);
  - "warp" (warped products; RankGapsOnThickCrosses 2.9 "warps");
  - "paint" (ATPF V `paint`/`Palette` in `Flats/Euc/Beacon.lean`; AOPP II–III; SAR III);
  - "lantern" (the lantern relation);
  - "compression by col" (Jacobian colouring);
  - "Gaussian famil" (probability).
- Owners found and used:
  - **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, merge order 7), 1.1 the sorting inequality
    of exponent p. Its (a)–(c) are Lipschitz bounds and closedness. Neither the chain bound nor the
    meet–join distance is stated, which gives the addition A1.
  - **ContinuousRankLatticesAndFiltrationsPartII** (#7002), 8.1(f), the shift sandwich for L²
    filtrations. It is the same statement as §2(b)(v) in another setting: a Relation line.
  - **PressureLawsAndTaggedPacketsPartIV** (#8422), 4.8(c), tilings of O_K in Hartley coordinates for
    every number field. This is the rounding of G1, so it is a comparison (PLTP X §(e) uses it as
    the covering radius r_K).
  - **IntegralHeckeAndGaloisDeterminants** (main), 1.3, the Peirce decomposition for generalized
    matrix algebras. G4 is the general ring form, so this is a comparison.
  - **ValuationsOfOrderedFields** (#8690), 2.3: x ≼_g y iff |x| ≤ s_gⁿ|y| with s_g = max(2, |g|). At
    g = 2 these are the filed ≼, ≺, as HyperfiniteLengthCategoriesPartII's brief (G2) prescribes.
  - **DenseEigenvalueAlgorithms** (main), 2.1, the singular value decomposition.
- ArithmeticSystemsOnShiftedLattices, "the roadmap of board systems" and "the roadmap of flags and
  Gaussian families" exist nowhere: not on main, in no open pull request, in no board package and in
  no board issue that I read. The only other board text naming AS is TensorizationAndEdgeCollisions'
  filing and brief, whose C3 reached the same conclusion. So they are named inputs (target.md C3).

**Libraries** (pins of `lake-manifest.json`).
- Mathlib, all present:
  - `exists_nat_pow_near` (`Algebra/Order/Archimedean/Basic.lean`:198);
  - `mixedEmbedding.latticeBasis` (`NumberField/CanonicalEmbedding/Basic.lean`:643),
    `latticeBasis_apply` (:661), `mem_span_latticeBasis` (:666);
  - `ZSpan.floor` (`Algebra/Module/ZLattice/Basic.lean`:126), `ZSpan.fract` (:165),
    `ZSpan.norm_fract_le` (:213);
  - `IsUnit.map_ringInverse` (`Algebra/GroupWithZero/Units/Lemmas.lean`:32);
  - `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean`:129), with
    `OrthogonalIdempotents.mul_eq` (:58) and `corner` (:527). There is no Peirce expansion: "Peirce"
    occurs in no Mathlib file;
  - `dist_inf_sup` (`Analysis/Normed/Order/UpperLower.lean`:118), `dist_mono_left` (:121);
  - `IsTotallyComplex` (`NumberField/InfinitePlace/TotallyRealComplex.lean`).
- Tau Ceti, all present:
  - `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`
    (`Analysis/Matrix/SingularValues/Decomposition.lean`:157);
  - `Matrix.rank_eq_card_support_singularValues` (`Analysis/Matrix/SingularValues.lean`:365) and
    `Matrix.singularValues_toEuclideanLin_eq_zero_of_min_le` (:358), which is the filed ":358";
  - `TauCeti.IsCATZeroSpace` (`Topology/MetricSpace/CATZero.lean`:70), with
    `IsGeodesicSegment.dist_sq_le` (:101).
- Neither library has internal types, operators over K[Gate], paints, brackets, flags of a rank
  lattice, stages or ports.

## Checks against the sources

**The library (OAI26lib, openai/math at 25d68c0).** I fetched all 44 files the filing names through
the sources service: 37 restated and 7 support files. The extraction lines are the file lines + 4.
- Every filed `file:line` range lies within its file. For example `J/ArchKit.lean` has 75 lines
  (filed 14–41, 43–73), `A/Paint.lean` has 187 (filed 21–187), `J/MatrixKit.lean` has 186 (filed
  12–175, 179–183) and `A/Control.lean` has 97 (filed 20–95).
- No file contains `sorry` or `axiom`.
- Statements compared with the Lean:
  - `Localizes`, `LocParams` (the mesh condition L·(τ + (j + k)·L) ≤ ε³·R²·j·d²), `TorGood`,
    `FormalGood` and `ArchKit` (`J/ArchKit.lean`:22–73) match §1(a)–(b).
  - `Sized`, `dyLen_spec`, `k_sized` and `j_sized` (`ActData.lean`:49–109) match §1(c).
  - `Step`, `Close`, `GaugeBridge`, `Endpoint`, `band`, `Translate`, `PBridge`, `Specs` and
    `MatrixKit` (`J/MatrixKit.lean`:107–183) match §1(g)–(h). `Close` asks Eligible and Tri of every
    X i, which is equivalent to the filed reading after extending by B.
  - `dist_of_cuts`, `dist_sq_of_leakage`, `dist_of_leakage`, `tail` and `dist_gaussian`
    (`A/Pass.lean`:33–76) match §2(d), with `gaussianReal 0 2`.
  - `gaussian_clip` (`Flags/GaussianClip.lean`:104) gives 10⁶·v⁴/a⁶ at every v : ℝ≥0. This is G3.
  - `fill` (`A/Fill.lean`:69) assumes `IsTotallyComplex`. Its `round_exists` uses it only to place
    ℂ^(places) in the mixed space. This is G1.
  - `Canvas.bracket` (`A/Bracket.lean`:27) uses `h.choose`. `bracket_eq` (:32) shows independence
    under `[t.Register]`, which settles C6.
  - `compress` (`RC/Glaze/Column.lean`:14) is over `RCLike` and gives `Guard (h+h+h)`.
  - `TwoWay.bijective` and `Eligible.bijective` (`A/Aut.lean`:26–38) match §4(d).
  - `upDySpec` (`ActData.lean`:34) is `opaque`, defined by `Classical.choice` of a nonempty subtype.
    The witness 2^(l+1) fixes nothing about the value, so the filed "body 2^(l+1)" is the witness.
    This settles C6.
  - The support files: `Op/Block.lean` (`block`, `blocks`, `sum_block`), `Op/Port.lean` (`inflate`,
    `inflateHom`), `Op/Power.lean` (`qpow_add`, `cost_qpow_max`), `Tape/Theory.lean` (`Colors`,
    `Register`, `TapeTheory`) and `HeckeWeil/AR/LatticeDefs.lean` (`RankLat`, `ShiftLat`, `InCap`,
    `clip`, `anchor`, `gap`, `d1`). They are the forms that C3 takes in words.

**The manuscript (OAI26TSF, `paper.pdf` at 25d68c0).** Printed pages equal page positions; I read
the running heads at OAI26TSF lines 27232, 27280, 27325, 27641, 27692 and 28194.
- §25.1 is on p. 545 (line 27271).
- Definition 25.1 (line 27295) and Definition 25.3 (line 27321) are on p. 546.
- Theorem 25.5 (line 27339) is on p. 547.
- §25.4 (line 27675) and Definition 25.6 (line 27686) are on p. 553.
- Definitions 25.7 (line 27708) and 25.8 (line 27717) and Lemma 25.9 (line 27727) are on p. 554.
- Proposition 26.3 (line 28214) is on p. 564.
- The TOC gives §25 at p. 545 and §26 at p. 562 (lines 731–732).
- The filed comparisons hold:
  - twenty colours of length w on a circle of length 20w (line 27687);
  - growth ≤ w/5 rounded with error of growth −4w (line 27712);
  - normalized rank at most 20ρ (lines 27741–27742).
- The filed "l.N" numbers match neither `build/main.tex` (Definition 25.1 at its line 45977,
  Proposition 26.3 at 47504) nor the PDF text (line 27295). Line 26201 of `main.tex` is unrelated
  text. They are not usable as locators (target.md C2).

**Supplier sections cited by the filing**, read in their filed texts on the board:
- EllipticCurveTorsorPoints §1 (parameters);
- EllipticCurveTorsorPointsPartV §1 (arenas, cap, Index, lvl) and §2 (switches, Hit);
- EllipticCurveEnvironments §1 (T², G_n) and §§10–11 (theta model with the action, metrized models);
- AbelianTorsorPointsPartV §1;
- AbelianTorsorPointsPartVI §1 (Grid_n(m)), §2 (arenas with lens, active, action; "−1 is a square
  in K") and §3(a) (switches, Hit);
- ExistenceOfInitialSquares §1 (gates), §2(a) (Fits), §2(b)–(c) (operators) and §3(a)–(c)
  (scripts, qExponent, qpow, DivAt);
- IndexBoundsOnSubquotients §14(a) (HP, hpSub, hpOrth, hpPair, hpFst, hpSnd);
- RestrictionSpacesOfStations design 1.3 (guards);
- NonstandardExtensionsAndTransfer README 5.10 (standard part);
- HyperfiniteLengthCategories design 2.4–3.7.

Every cited section exists. The README ids follow each brief's C1 (filed number = minor id), as
target.md C4 tabulates.

**Routes recomputed** (all agree with the filing):
- §1(c):
  - (i) 2^l ≤ x′ < 2^(l+1) with x′ = max(1, x) gives x ≤ 2^(l+1) ≤ 2x′;
  - (ii) n·x ≤ k ≤ 2x·n with 2x standard and < n;
  - (iii) jScale > 0.
- §2(b)(v): x ⊔ y ≤ shift(x ⊓ y, c), then the two lattice facts (A1).
- §2(d):
  - (i) dist² ≤ (b − a)·d1 ≤ (b − a)²·ε;
  - (ii) as filed;
  - (iii) 10⁶·2⁴ = 1.6·10⁷;
  - (iv) the two tails plus (i) on [−a, a] with gap and reverse gap ≤ 2ε, which is `dist_gaussian`'s
    form.
- §3(a)(i): |Σ_k m_ik m′_kj| ≤ #S·e^(x+y), and |m + m′| ≤ 2e^x ≤ e^(x+1).
- §3(d)(i): #low(n, b) = 4b.
- §3(g)(i): len front = 4(n − m + p)/(4n) = 1 − (m − p)/n.
- §3(j)(iii): |V_kj| ≤ √(#I)·e^h ≤ e^(2h), and U's entries are ≤ 1, so the row sums are ≤ e^h·e^(2h).
- A1:
  - (i) is the sorting inequality at (a, c, b, b) in CRLF III's argument order;
  - (ii) is S(x), S(y) ≤ min(d(x, y)², d(p, q)²) together with the CN-derived
    d(x, y)² + d(p, q)² ≤ S(x) + S(y).

## Why the verdict

- **Not a merge.** Parts II and III, EJMK I–II, TGTM I, SAD II/III/V and TSF-II all take this part's
  records as inputs by filed id and plan other objects. The sibling design TensorizationAndEdgeCollisions
  shares the named inputs and a family, not objects.
- **Not a duplicate.** Nothing on main, in an open pull request or in either library states these
  objects. The partial owners are cited (target.md C4) or compared (G1, G4, §2(b)(v)).
- **Not a Part II.** It extends no existing roadmap in one direction. It is the first part of a
  roadmap filed in three parts.
- **Generality.** Four general statements are recorded beside the filed ones (target.md G1–G4). Each
  is proved by the filed route with a hypothesis removed, as the Lean's own lemmas show (`round_exists`,
  `gaussian_clip`). The two lattice facts the filing "deduces here" are general facts about sorting
  lattices. They go to their owner as the addition A1.

## Sources and requests

- `sources.toml` records OAI26TSF and OAI26lib, with the keys TensorizationAndEdgeCollisions uses.
  Both are certified, `author-page`, at openai/math 25d68c0. `sources check` reports 0 problems.
- No source is missing. There is no `needs-references.toml`.

## Untrusted text

No fetched page, issue or file contained an instruction to the agent. Nothing suspicious to quote.
