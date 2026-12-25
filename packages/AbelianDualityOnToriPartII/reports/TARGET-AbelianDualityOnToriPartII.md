# Triage report: TARGET-AbelianDualityOnToriPartII (#45409)

Verdict: **part-ii**, roadmap `AbelianDualityOnToriPartII`, base `AbelianDualityOnTori` (Part I, board
DESIGN #45616).

## What I read

- The whole filed text (`packages/AbelianDualityOnToriPartII/filed.md`): §§1–10, the Addition in §2,
  the sources and licence fields.
- Part I's triage and report (`packages/AbelianDualityOnTori/target.md` and its report), and its filed
  §2 (generisation maps).
- The sibling triages, for their ids, boundaries and consumer lists:
  - CrystalsAndSyntomicWindows I, II and VI;
  - AbelianDualityAndLifting I and II.
- NeronModelsAndHeights, for its consumer line on this part.
- The issue texts of FunctionFieldLeadingTerms I–IV (#45410–#45413), read only, with `gh issue view`.
- On main:
  - SchemeAndStackFoundations §§2.6, 2.10, 2.16, 3.1, 3.3;
  - JacobianChallenge §B.2;
  - AlgebraicCurves Layer 4 headers and §5.7;
  - AutomorphicLFunctionsAndLocalFactors §AL.0.6.1.

## Consolidation (step 0)

I compared the target, by object, with every open target and design on the board:

- **Part I (DESIGN #45616).** It owns the class, `cap(tr, B)`, the calibrated trace, the assembly and the
  step at `ℓ ≠ p`. This target imports all of these and plans none of them. Part I's triage keeps this
  part separate on purpose and lists it as its consumer. This part plans the step at `p` and the
  instance, which is other theory, and it is not narrower than Part I. So there is no merge.
- **CrystalsAndSyntomicWindowsPartII (DESIGN #45551)** owns the Cartier class and the pulse and
  restricted Verschiebung classes. Its triage proposes a sheaf form of the Cartier sequence (its G1),
  which overlaps the sheaf exactness that this part gets from laws on loci of the form `Spec R`. That is
  a shared lemma, not a shared theory. It is recorded as boundary C5.
- **CrystalsAndSyntomicWindowsPartVI (DESIGN #45610)** owns pockets and `endPair`. Its 3.5 (coefficient
  systems built from values over strictly henselian rings) uses the same mechanism as this part's 1.1(e)
  but on other objects. It is noted as a neighbour.
- **Other family entries.** CSW VII (deep tails), ADL and ADL-II (biextensions, bends, skeins, (UV)),
  NeronModelsAndHeights I–II and TransferToTheTorus are suppliers or unrelated.
  FunctionFieldLeadingTerms I–IV are consumers.
- **No other open target or design** plans local laws on the torus, a residue character of `HC¹(𝔾_a)`,
  the Frobenius or Verschiebung steps against a biextension, looms, watches, or the instance of the
  duality class.

## Duplicate search (step 1)

`roadmaps grep -i --readme-only` (open heads and main):

- `H¹_c\(U` and `H\^1_c\(U`: only ℓ-adic or rigid `H¹_c` of curves (ComplexComparisonPartII,
  DeligneWeightsAndPurity, EtaleDualityAndPerverseSheaves, FourierDeligneTransform,
  PadicDifferentialEquationsAndRigidCohomology). None has the coherent completed group.
- `completed cohomology with supports`: nothing.
- `repartition`: AlgebraicCurves Layer 4 and §5.7 only. These are repartitions without completions;
  Weil differentials are forms vanishing on `F`. They do not state the completed `H¹_c(U, E)` or its
  duality.
- `A_K */ *K`: AnalyticNumberTheoryPartII §§5.3g–5.3h, adelic characters, cited by
  GeometryOfNumbersAndQuadraticArithmetic. Not the statement.
- `adelic Serre duality|adelic.*Serre`: nothing relevant.
- `H²_c\(U, *A` (three spellings): nothing.
- `transpose of the Cartier|Cartier operator[^.]*transpose|adjoint of the Cartier`: nothing.
- `residue character`: only "residue characteristic" hits.
- `p-part of[^.]*duality|p-primary[^.]*duality[^.]*curve`: nothing.

Direct grep of main:

- `Artin.Milne|flat duality|fppf duality|Milne.*III.*8\.2|Suzuki`: only the Brauer–Suzuki theorem in
  group theory.
- "Arithmetic Duality Theorems": 16 roadmaps. I read the citations of the nearest ones. None cites
  III §8 or §9 or states `p`-primary duality on curves:
  - FunctionFieldArithmetic: Appendix A;
  - TateShafarevichFiniteness: I §6;
  - NeronModelsAndSemistableAbelianVarieties: I §3;
  - ArithmeticGaloisDuality: Chapter I;
  - HeightsRationalPointsAndObstructions: I §6.
- AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (read): the full adeles of `𝔽_q(X)`, residue characters
  of a global differential, the product formula and Poisson summation. It does not state the `S`-partial
  completed quotient or its duality, as the filing says.

`roadmaps overlaps AbelianDualityOnToriPartII` reports no roadmap of that name on main or in an open
PR, so the name is free. On the board only this package uses it.

So the target is not a duplicate. It continues Part I in the same direction (the test at `p` after
Part I's test at `ℓ ≠ p`, then the instance of Part I's class). Part I is a board design, as
CrystalsAndSyntomicWindows was when CSW II was triaged part-ii. Hence **part-ii**.

## Suppliers checked

**SchemeAndStackFoundations (main):**

- §2.6 contains `serre_affineness_criterion` (its statement is in §2.6; §1.22a points to it).
- §2.10 has `quasiCoherent_topology_comparison` (Zariski = étale = fppf for quasi-coherent `F`) and
  `smoothGroup_fppf_etale_comparison`, which G1 uses.
- §2.16 has `curve_Gm_cohomology`: `H^q(X_ét, 𝔾_m) = 0` for `q ≥ 2` on a smooth curve over an
  algebraically closed field. So `(W_p)` holds with no class (C3, as Part I's triage says).
- §3.1 has `isAffine_or_isProper`.
- §3.3 has `curve_serre_duality`, through the dualising module, not the residue trace, and no
  completed `H¹_c`.

**JacobianChallenge §B.2 (main):** the trace as a sum of Tate's residues, `serreDuality_exists_trace`
for quasi-coherent `F`, and the residue theorem through `finsum_repartitionDualComponent_eq_zero`.

**Order of the Addition's home.** JacobianChallenge cites SchemeAndStackFoundations 29 times (B.1 cites
§4.12). SchemeAndStackFoundations cites JacobianChallenge Layer C in §2.6, and its Layer 3 introduction names
JacobianChallenge among the curve roadmaps whose results Layer 3 fits together. An SSF §3.3 →
JacobianChallenge §B.2 citation is therefore new only at section level (Risks).

**The Addition.** The libraries and the roadmaps above were searched by object:

- Tau Ceti, checked at the pin:
  - `TauCeti.LaurentSeries.residueForm`, `residueForm_nondegenerate`
    (RingTheory/LaurentSeries/CoefficientDuality.lean);
  - `TauCeti.LaurentSeries.residueDualEquiv` (RingTheory/LaurentSeries/ContinuousDual/Basic.lean): every
    continuous functional on `K((X))` is a residue pairing;
  - `TauCeti.finsum_repartitionDualComponent_eq_zero`
    (FieldTheory/FunctionField/Differential/LocalComponent.lean);
  - `TauCeti.finsum_residue_adicOfIrreducible_X_sub_C` and
    `TauCeti.repartitionDualComponent_ratFuncWeilDifferential_infty`
    (FieldTheory/FunctionField/Differential/RatFunc/Residue.lean): the residue theorem on `k(x)` with
    expansions at `x − a` and at `∞`;
  - `TauCeti.AlgebraicGeometry.residueTraceDualityHom` and
    `TauCeti.AlgebraicGeometry.bijective_residueTraceDualityHom_of_isQuasicoherent`
    (AlgebraicGeometry/Modules/Differentials/SerreDuality/{Basic, Quasicoherent}.lean).
- None of these states the completed `H¹_c(U, E)`, its limit description, or its duality with
  `Γ(U, E^∨ ⊗ Ω¹)`. So the whole of (i)–(iii) is recorded as the addition, and these are citations for
  its route.
- I checked the Addition's mathematics:
  - (i): the `H⁰` and `H²` of the fibre vanish by injectivity and by affine vanishing. The limit
    description holds because `Γ(U, E)` is discrete (hence closed) in a complete group.
  - (ii): the dual of an increasing union is the limit of the duals, applied to Serre duality at each
    `n`.

**Pinned names cited, all found:**

- Mathlib: `IsRegularLocalRing` (RingTheory/RegularLocalRing/Defs.lean, line 52).
- Tau Ceti:
  - `TauCeti.IsRegularLocalRing.isDomain` (RingTheory/RegularLocalRing/Basic.lean);
  - `LaurentPolynomial.instIsPrincipalIdealRing` (Algebra/Polynomial/Laurent/PrincipalIdealRing.lean);
  - `TauCeti.IsStrictlyHenselianLocalRing` (files under RingTheory/Henselian and
    AlgebraicGeometry/Sites/Etale).

**Sibling ids.** These triages list this part as a consumer with the ids used under Suppliers:

- CSW I: §§1(f)(ii), 3(h), 3(i), 4;
- CSW II: §§1(e), 2, 2(a), (b), (e), *Laurent examples*, 4, 5(c)–(e);
- CSW VI: §1(e), (f);
- ADL: §§1(b), 4, 5, 5(b), 5(c), 6(a)–(d);
- ADL-II: §§2(b), (c), (e);
- NeronModelsAndHeights: §1(a), (b);
- Part I: the filed ids under its Consumers.

The filing also cites ADL §§1(g), 3 and 6(e) and (Rig), which ADL's list omits. I kept them, since
they are ADL's.

## Consumers checked

From the issue texts (saved under the job's scratch directory, not in the repository):

- FunctionFieldLeadingTermsPartII applies the duality class with its instance "in
  AbelianDualityOnToriPartII (ASM:295–311)" in its §12.
- FunctionFieldLeadingTermsPartIV lists `Flat.Theory` (295) among the closed terms.
- FunctionFieldLeadingTerms I and III cite only "DAS I" (Part I).

## Locators checked

**OAI26lib, commit 25d68c0.** Extraction line = file line + 4 for every file.

- CompactSupportDuality/Duality.lean, file lines 106–153 (OAI26lib lines 110–157): the nine class
  variables at file lines 106–107; `watch_both` (110–119); `test_char` (121–132); the five further
  classes (134–135); `duality` (137–148); the instance `theory` (150–153). The filed locator is exact.
- Assembly/BirchSwinnertonDyer.lean, file lines 295–311 (extraction 299–315): `Flat.Theory.functionBSD`
  applies `Flat.theory` to exactly the fourteen terms, in this order: DualTheory, RigidTheory,
  FVAdjunction, PulseTheory, UVExists, RestrictedV, Syn.Cartier, QCEt, Crystal.AS, TopTheory,
  TameTheory, IsogenyTheory, ExtensionCriteria, RationalEt.{0}. Exact.
- The same file, lines 267–270 (extraction 271–274): QCEt from EtIntegralBC.{0}. Exact.
- EtaleCohomology/QC.lean, file lines 15–17 (extraction 19–21): class QCEt, vanishing of `H^i` of the
  structure sheaf on affine `Scheme.{0}` for `i > 0`. Exact.
- CompactSupportDuality/Residue.lean, file lines 15–163:
  - private `diff` at file line 15, defined as coefficient `i` at `0` minus coefficient `−i` at `∞`
    (extraction 19–20; C6);
  - private `diagonal`, `sequences`, `anti`, `diff_wild`, `diff_exact`, `diff_T`, `hit`, `tone`,
    `extend`;
  - public `signal_wild` (96), `signal_detect` (129), `signal_source` (157).

  These match the filed names.
- CompactSupportDuality/Scalar.lean (filed lines 21–113):
  - laws: `unitsAlbum`, `scalar`, `power`, `dlog`, `wild`, `wild_four` [Syn.Cartier], `scale`;
  - `ga_vanish` and `ga_high` [QCEt];
  - tails: `wild_tail`, `scale_tail`, `tail_exact`, `tails_surjective`;
  - `power_compact`.
- CompactSupportDuality/Cotype.lean: `compare_boundary` private at file line 64; `cotype_formula`,
  `represented`, `cotype_lift`, `cotype_zero`, `cotype_surj`, inside the filed 34–155.
- CompactSupportDuality/WildBr.lean: `wild_br` [QCEt] [Syn.Cartier] at file line 87, with private
  `coker`, `onto`, `detect`.
- First and last declarations, consistent with the filed ranges:
  - Steps.lean 32–209;
  - Gen.lean 34–90 (works on `EtSite X`, the library's site: C1);
  - Law.lean 34–226;
  - Transpose.lean 23–78;
  - Loom.lean 25–62;
  - Column.lean 15–116.
- Not read: LawEt, PocketLaw, High, Trace, Shift, Whistle, Grid, Weave, Grids, Wild, Watch and Lock.
  target.md says the unread Source lines are unverified.

**MilneADT** (PDF page = printed page + 8; each printed page read from its running head):

- III:
  - Theorem 5.1: line 9602, p. 267 (head at line 9601);
  - Theorem 5.6: line 9663, p. 268;
  - Example 5.9: line 9722, p. 270;
  - Propositions 5.10 and 5.11: lines 9740 and 9757, p. 271;
  - Lemma 8.1: line 10367, p. 289;
  - Theorem 8.2: line 10382, p. 290;
  - Lemma 8.5: line 10408, p. 291;
  - Propositions 9.1 and 9.2: lines 10564 and 10583, p. 295;
  - Theorem 9.4: lines 10639–10647, p. 297. Its proof remarks that the good-reduction case follows by
    the argument of II 5.2 using III 8.2 (lines 10645–10646);
  - Corollary 9.5: line 10648, p. 297;
  - Corollary 9.7: line 10675, p. 298.
- II:
  - Proposition 5.1: lines 7240–7251, p. 197. Its (b) gives the vanishing of `H^r_c(U, A)(m)` for
    `r ≥ 3`, `m` prime to `p`.
  - Theorem 5.2 with its proof: lines 7295–7343, pp. 199–200. I read the diagram of (c) myself.
    Without any hypothesis on `D¹`, the snake lemma shows that the map out of `H²_c(U, A)(m)` is onto
    `Hom(A^t(U), ℚ_m/ℤ_m)`. Its kernel is the Pontryagin dual of a submodule of `T_m H¹(U, A^t)`,
    hence divisible. This confirms Part I's reading. The same argument with III 8.2 is the route of
    G1 at `p`.

**tate1968:**

- Theorem 2: line 243, p. 155 (head at line 240).
- Theorem 3 and its Corollary: lines 256–263, p. 155.
- `H¹(X, O)` as repartition classes: lines 299–315, pp. 156–157.
- §4, Theorem 5: line 371, p. 158 (head at line 342).
- Corollary: line 377, p. 159 (head at line 376).

**Suz20 (arXiv v4; printed page = PDF page):**

- Theorem A: line 119, p. 3.
- Theorem 3.1.3: line 1856, p. 40 (head at line 1820).
- Proposition 3.2.1: line 1903, p. 41.
- Theorem 3.4.1: line 2732, p. 61.
- Proposition 4.1.4: line 2900, p. 65.
- Propositions 4.2.2 and 4.2.3: lines 3004 and 3019, p. 67.
- Proposition 4.2.5: line 3106, p. 69.
- Proposition 4.2.8: line 3269, p. 72.
- Proposition 4.2.10 and Remark 4.2.11: lines 3315 and 3339, p. 73.

**OAI26TCD:** §13.2.1 is at lines 3170–3196, p. 64 (head at line 3166). It cites [68] Proposition
3.2.1 and Theorem 3.1.3, and [51] III Lemma 8.1 and B.4–5. The filed "l.3040–3066" are another
extraction's lines (C7).

## Generality

- **The filed instance is a special case.** It covers the torus `𝔾_m` over `𝔽_p`, the completed ends,
  and groups from a dual pair. G1 is the statement for every dense affine open of every smooth projective
  geometrically connected curve over `𝔽_q`, at every prime including `p`.
  - Its `ℓ ≠ p` part is Part I's G1.
  - Its `p`-part rests on Milne III 8.2 and 9.4 with the argument of II 5.2, and on Suzuki 3.1.3 and
    3.2.1. Vanishing in degree 3 at `p` comes from III 8.2 and `T_p A^t(U) = 0` (`A^t(U)` finitely
    generated).
  - On Mathlib's site the pocket of a group is its étale complex over the torus mapped to the completed
    ends. So the filed `HC^i` is Milne's `H^i_c` with completions, and the filed theorem is G1 for
    `U_p`.
  - G1's route needs flat duality on curves (III 8.2 with III §§5–7). No roadmap owns it, so G1 must stay
    a stated target with its gap. The filed method needs a unit `p`-basis on `U`, and local duality at
    removed points to reach every `U`.
- **G2 is the closed term ASM:295–311 in tree form**, with no class argument. (QC) and `(W_p)` are
  theorems on Mathlib's site (C2, C3). The rest are the owners' headlines and Part I's G2 and G3, as
  CSW VI's G3 does for its comparison.
- **The Addition is already as general as its sources.**

## Sources

`packages/AbelianDualityOnToriPartII/sources.toml` has MilneADT, OAI26lib, tate1968, Suz20 and
OAI26TCD, all certified. `sources check` reports 0 problems.

- Keys are reused: the family's keys MilneADT, OAI26lib, OAI26TCD and Suz20, and JacobianChallenge's
  key tate1968, with the same sha256 and the same DOI.
- The service omitted authors, title and year for three entries; I added them.
- The extra OAI26lib files were fetched into a scratch manifest only, not into the package.
- No text was missing, and no `needs-references.toml` was written.

## Untrusted text

The filing and the FunctionFieldLeadingTerms issues contain no instructions addressed to the worker.
Nothing suspicious.
