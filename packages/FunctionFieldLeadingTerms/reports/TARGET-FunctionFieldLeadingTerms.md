# Triage report: TARGET-FunctionFieldLeadingTerms (#45410)

Verdict: **design**. Name: FunctionFieldLeadingTerms. Base: none.

This is Part I of a new four-part roadmap. It is not planned anywhere, it does not continue an
existing roadmap, and it overlaps no open target or design: the closest neighbours are the boundaries
listed in §1. Its sections that the pinned libraries already state (§1(b), §1(c), §2, §8) become
citations, and they keep their ids for the consumers. Four general forms (G1–G4) and small
generalities (G0) are added as final targets beside the filed ones.

## 1. Consolidation (open targets and designs)

I read the whole filed text (`packages/FunctionFieldLeadingTerms/filed.md`). I compared it, by
objects, with every open target and design on the board. The family siblings were read at their
triage files: TransferToTheTorus, NeronModelsAndHeights, NeronModelsAndHeightsPartII,
CrystalsAndSyntomicWindows I–VII, AbelianDualityAndLifting, AbelianDualityOnTori and DIV I–III. The
FFLT II–IV filings have no board file, so I read them read-only with `gh issue view` (#45411–#45413).
`board-packages-index.txt` lists no package under review.

- **FunctionFieldLeadingTermsPartII–IV.** Each is a different body of mathematics:
  - II: Selmer arithmetic, heights at the ends, deep conditions;
  - III: window traces at `p`, the probe calculus, the torus input;
  - IV: Euler products, the sign, the statement over every base.

  All three cite this part by filed id (counted with grep):
  - II: §§17(b), 18(b)–(d);
  - III: §§1, 1(b), 2, 3(a)–(c), 5, 10, 10(a), 10(b), 15, 16, 20, 20(a);
  - IV: §§1(a), 1(b), 5, 5(b), 7, 15, 20.

  So they are consumers. Merging them would put later layers into this one.
- **TransferToTheTorus (DESIGN #45527).** Its triage claims the fraction definitions (series,
  logarithmic derivative, ghost components), the existence and uniqueness of leads, `IsL` and the
  cross-equality of two L-fractions. It leaves this part's calculus to this part. The overlap is
  three definitions and two remarks, which is a boundary and not a merge. Recorded under Boundaries:
  §1(a) and those clauses of §3(a) are recalled from TransferToTheTorus 1.2.
- **CrystalsAndSyntomicWindowsPartVI (DESIGN #45610).** It owns frames, the two cases of goodness
  (1.1(c)), cospans, pockets, conditions and the compact frame. This part's §§17–19 derive
  fibre-frame goodness, the wide frame and the Selmer comparison from those. That is a supplier
  relation, with no overlap.
- **AbelianDualityOnTori (DESIGN #45616).** It owns lisse sheaves, tameness, the tame class, torsion
  with supports and the comparison G3. Its triage keeps this part's §7 bounds and bridge classes as
  provenance only, to avoid a cycle. That is a supplier, with no overlap.
- **CrystalsAndSyntomicWindowsPartV and PartVII.** They own traces on the crystal and congruence
  cells. Only the word "cell" is shared; its triage already flags the homonym.
- **All other open targets and designs** (TensorAbelianEnvelopes, SwitchActivation, TorsionGrid,
  AbelianTorsorPoints, …): unrelated by objects.

## 2. Is it planned already? Searches

Tools: `roadmaps grep` (main and the open heads), `roadmaps show`, direct `grep` of main READMEs,
and `grep` of the pinned Mathlib and Tau Ceti.

- **Name.** `roadmaps show FunctionFieldLeadingTerms`: no roadmap on main or in an open PR. It is
  not among the folders of `content/TauCetiRoadmap` or `Completed`, and not in
  `open-pull-requests.md`.
- **Ghost components of fractions / logarithmic derivatives.**
  - `roadmaps grep -i 'ghost component'`: the matches are all Witt-vector ghost maps, in
    CrystallineCohomology, PolynomialsInWittCoordinatesPartII, KTheoryFiniteLocalFields and others.
  - Tau Ceti has `PowerSeries.xLogDeriv`, a monoid homomorphism from the units of `R⟦X⟧`, with
    `signedLogDerivCoeff_mul`, `_inv`, `_one` and `_prod`. It also has
    `PowerSeries.eq_of_X_mul_derivative_eq_mul [HasUniqueDiv R]` (RingTheory/PowerSeries/Derivative.lean)
    and the big-Witt comparison `TauCeti.BigWitt.truncatedPowerSeriesEquiv`.
  - So filed §1(b) is the coefficient form of `xLogDeriv`. §1(c) follows from the uniqueness lemma
    at the generality of `HasUniqueDiv` (G0).
  - Nothing states the structure of two polynomials with constant term 1 and its calculus. That
    structure is TransferToTheTorus's.
- **§2.** Tau Ceti `Matrix.mk_trace_pow_succ_mul_charpolyRev` (LinearAlgebra/Matrix/Charpoly/Zeta.lean:99)
  is the power-series form of the identity `gh_n(det(1 − XA)) = −tr(A^n)`, over every commutative
  ring. The filed `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (Newton.lean:220) and SchurWeyl §7.8
  (read) are its source.
- **§8.** Tau Ceti `AlgEquiv.fromSpecFixedFieldEquiv` and `RingHom.fromSpecEquivOfRangeEq`
  (AlgebraicGeometry/RationalPoint/FixedField.lean) identify the points over a fixed field with the
  fixed geometric points, for every scheme. EtaleCohomologyFoundations §F.10.1 consumes them
  (read). So §8 is a citation.
- **Rationality of the L-function.**
  - Read: DIV §4.3(c) (complete L-function over a curve, through `j_*V_ℓ`, IG §IG.0.T3);
    DeligneWeightsAndPurity §1.10 (constant coefficients; its sentence on coefficient sheaves is a
    remark); IG §§IG.0.T2, IG.0.T3; FunctionFieldArithmetic §§5.1, 5.7; PDERC §RD.6.24.
  - Searches `'incomplete L-function'` and `'L-function of an abelian scheme'` (fixed, i): no match
    on main or at any open head.
  - A grep of main READMEs for "abelian scheme" near "L-function"/"Euler product" found nothing
    relevant.
  - So no roadmap states G1, and filed §15(a) is not a duplicate. It is the collection's route to a
    special case of G1.
- **Lattice towers, inversion cost, length of a square, twisted length test, Selmer frames.**
  `roadmaps grep -i 'Selmer frame|twisted length|length of a square|inversion cost|lattice tower'`
  found two unrelated hits ("lattice tower" in a prose sentence of ArithmeticGaloisDuality;
  DeformationAndDerivedPatchingAlgebra). `'twisted fixed points'` matched only a sentence about
  trace reduction in EtaleDualityAndPerverseSheaves. Nothing owns these.
- **The filed "stated by no section" facts.**
  - `H⁰_c` vanishing for lisse sheaves on an affine curve. `roadmaps grep` failed on a stale ref
    (`refs/open/9045`), so I grepped the main READMEs directly. Found: EtaleDualityAndPerverseSheaves
    §0.6(b) (main, README lines 786–789) states `H⁰_c(X, F) = 0` for lcc sheaves of `O/π^m`-modules
    or lisse `ℚ_ℓ`-sheaves on a smooth connected affine `X` over a separably closed field. That is
    exactly the filed gap: a citation, not an addition.
  - The comparison of a pulling pocket with `H_c`: AbelianDualityOnTori plans it (its G3 and A1).
  - Functorial cells exact in every `A`: not stated. I checked EtaleCohomologyFoundations §F.10.4
    (perfectness for one free torsor) and IG §IG.0.T2.
  - The bridge for every coefficient group and for semilinear maps: not stated. AbelianDualityOnTori
    A1 covers torsion sheaves only.

  The last two enter only the class arguments that the filing states and applies. They are not
  additions (target.md, Suppliers).
- **Frobenius-polynomial hypothesis for abelian fibres.** Read WeightsInEtaleCohomology §2.1
  (geometric Frobenius is `π_A⁻¹` on `V_ℓ A`), AbelianSchemesAndArithmeticModuli §A6.11 (the
  characteristic polynomial on `V_ℓ` is rational and independent of `ℓ`, with finite-level traces)
  and §A3.2, and AbelianVarietiesOverFiniteFields §1.2. With the NeronModelsAndHeightsPartII triage,
  which says its clause (c) for abelian varieties is a citation of these, they give G2.
- **Étaleness of `[ℓ]` on a smooth group over a field (filed §13 step (1)).** AbelianDualityAndLifting's
  triage: Addition 6. Its field case is GroupSchemesOverABase §4.10 `etale_zsmul_id` at the head of
  #7673 (not on main). For abelian varieties AbelianSchemesAndArithmeticModuli §A3.2(1) suffices.

## 3. Stale filed citations (remapped in target.md)

- "DIV-III §2(a)–(c)": a library étale site, arrows over a morphism, abelian varieties, `A_s`.
  DIV-III (#8864, board README read) works on Mathlib's small étale site, and its 1.2 has `A_s`
  with (a) sections and stalks, (b) functoriality and (c) pull-back over a morphism. It defines no
  library site and no abelian varieties. The AbelianDualityOnTori triage made the same finding.
  Remap: 1.2(a)–(c), and AbelianDualityAndLifting 1.1 for commutative groups and abelian schemes.
- "top §12(a)" = DIV §10.7(a) (read at #8015's head). DIV proves it via §10.7(c) and Kato–Trihan.
  It stays prose, as in the TransferToTheTorus triage.
- "MS l.n". The PDF prints no line numbers. The filed lines do not match the extraction either:
  Definition 13.5 is "l.3069" in the filing but OAI26TCD line 3199 in the worker's extraction. The
  printed numbers are:
  - Theorem 1.2 and §1.2, p. 2 (OAI26TCD lines 49–84);
  - Definition 13.5, p. 64 (line 3199, running head "64" at line 3166);
  - Lemma 13.12 with its proof, p. 70 (lines 3476–3500, running head "70" at line 3458).
- Family ids: the filed `§N(x)` of the siblings become their triage ids (target.md, Boundaries).

## 4. Locator checks (OAI26lib at commit 25d68c0)

I fetched all 29 files of the filed Source lines through the sources service into a scratch
manifest, one id per file. Then I listed their declarations with file line = extraction line − 4.
Every filed locator is exact:
- LF/Defs.lean: series :57, logDer :61, ghost :64, eval :72, IsLead :76.
- LF/Ghost.lean: cross_iff :39, ghost_mul :92, ghost_inv :99, ghost_map :119,
  ghost_recurrence :131, cross_of_ghost :138.
- LF/Det.lean :16–28.
- LF/Lead.lean: exists_lead :21, mul :47, inv :59, unique_cross :84, eval_eq :98.
- LF/Padic.lean: IsLead.padic :60, padic_rat :70, padic_poly :81.
- LF/Descend.lean :16, :46.
- LF/Special.lean: GmRational :16–18, GmSign :21–24, which requires `A.AbVar`.
- DeterminantDerivative.lean: jacobi :38, derivative_charpolyRev :60, newton :92.
- CSC: ZTrace :21–95, Obs :24–61, CellTrace (Fix :27, models, iter :51, Cells :57, CellTheory
  :83–84), Bounds :15–27, Bridge :29–71.
- ICC:
  - FixEquiv :22–59;
  - Lattice (IsLattice :25, of_ses :37, coord :111, coord_hom :118, ztr_eq :133);
  - ShLattice :19–73;
  - Moment (Coordinates :35, coordinates :41, trace :49, ratio :73, moment :78);
  - Square (fixator :59, fixator_len :67, len_cells :93);
  - Kummer (Ready :70, ready :72, lattice :80, compact :97, fiber :108);
  - Fiber trace_fiber :63;
  - Rational :27, :42;
  - Compact compare :78;
  - Twist (estimate :31, cost :44, ratio_value :49, instance :86).
- LC: DetSquare (redMat :84, InvCost :176, invCost_of_det :182, of_le :196, len_red_ker :200,
  len_square :258); Tests :26–44; TwistTheory :14.
- SC: FrameOps :17–93; Wide :18–86.
- ASM:
  - FFPoly.Available :142–151;
  - Bridge/BoundsTheory :158–172;
  - SkeletonTrace/CellTheory :328–343;
  - TwistTheory :345–350;
  - GmSign :408–415;
  - GmRational :417–422.

  These are the filed ranges. In the worker's extraction they are 4 lines later.

The filed Mathlib locators are exact at the pin. They are listed in target.md under Pinned
libraries; `surjective_of_mkQ_comp_surjective` is in the root namespace. The library's closed terms
pass through `FFPoly.Available`, which takes `Resolution.Available`; this is recorded under Risks.

## 5. Why `design`, the general forms, and what was not done

- Not a duplicate: no roadmap or library declaration owns the fraction calculus beyond
  `xLogDeriv`, the cells, lattice towers, the length of a square, the torsion tower, or the twisted
  length test. G1 is unowned too.
- Not a Part II: it opens a new family member; nothing on main is its base.
- **General forms.**
  - G1 states rationality and `ℓ`-independence of the incomplete L-function of an abelian scheme
    over every separated scheme of finite type over every finite field, T1 from main roadmaps. It
    makes the class of rationality on the torus a theorem without class hypotheses.
  - G2 removes the Frobenius-polynomial hypothesis and the tame class from Layers 4–5 for abelian
    schemes.
  - G3 is the length identity for two-term complexes of finite free `ℤ_ℓ`-modules: the algebra
    under 5.20, with no sheaves.
  - G4 is the étale twisted length test on every smooth affine curve over `𝔽_q`, which needs
    neither cells nor frames.
  - G0 widens 1.1(c), 2.8 and 3.10 at no cost.
- The class of cells is not planned as a theorem. Its instance needs functorial cells, exact in
  every lisse sheaf at once, which no section states and which would be a large new layer. The
  filing applies the class, and so should the design (Risks).
- Sources: OAI26lib and OAI26TCD were recorded, both certified; `sources check` gives 0 problems.
  No text was missing, so `needs-references.toml` was not written.
- `roadmaps resolve` on target.md lists only two "found nowhere" leads: TransferToTheTorus and
  FunctionFieldLeadingTermsPartIV. Both are board-only, as expected. No Lean name was unresolved.
- Untrusted text: the filing and sibling issues contain no instruction aimed at the worker. Nothing
  suspicious was found.
