# Report: TARGET-FunctionFieldLeadingTermsPartIV (#45413)

Verdict: **part-ii**, name `FunctionFieldLeadingTermsPartIV`, base `FunctionFieldLeadingTerms`. The
part is the last of the four FFLT targets and continues Part I in the same direction: it proves the
class of the sign that Part I states (FFLT 1.5(b)) with Part I's calculus of ghost components and
leads, and it takes the incomplete L-fraction of TransferToTheTorus to an Euler product over all
places in `q^(1−s)` with its leading term, then derives the formal library's one-primary class and
internal statement and compares them with DIV's statement file. No open target or design plans the
same theory. DIV owns the statement-file notions, the joints and the headline; filed §13 restates
DIV §10.8 and becomes a citation. Two filed additions: the first has one residue, recorded at
WeilConjectures Layer WC.3 rather than the filed DeligneWeightsAndPurity §4.3 (cycle); the second is
not needed.

## 1. Consolidation with the board

I read the whole filed text (`packages/FunctionFieldLeadingTermsPartIV/filed.md`) and the triage files
of the family on the board: FunctionFieldLeadingTerms (DESIGN #45669), FunctionFieldLeadingTermsPartII
(DESIGN #45684), TransferToTheTorus (DESIGN #45527), NeronModelsAndHeights (DESIGN #45513) and Part II
(DESIGN #45529), AbelianDualityAndLifting (DESIGN #45481); and, for the ids they cite, the READMEs of
DIV, DIV-II and DIV-III at their PR heads (#8015, #8589, #8864) and of ResolutionInPositiveCharacteristic
(#7690). I grepped every board `target.md` and `filed.md` for `FunctionFieldLeadingTermsPartIV`.

- **FFLT I.** Fractions, ghost calculus, cells, lattices, the twisted length test. It states the class
  of the sign (1.5(b)) and names "FunctionFieldLeadingTermsPartIV §9" as the consumer that proves it,
  and keeps Parts II–IV off its Needs lines. This part uses its 1.1(a), (b), 1.3(a), 1.5, 1.5(b), 4.15,
  5.20. Other theory: no merge; base of this Part II.
- **FFLT II.** Selmer conditions, heights at the ends, the arithmetic and depth packages. This part
  names its classes only in the assembly list (filed §14). No overlap.
- **FFLT III** (TARGET #45412, triage submitted, no file on the board). Window traces at `p`, the probe
  calculus, the torus input `GmKT`. This part names `GmKT` (filed "Part III §10") only in §14 and in its
  Scope sentence. No overlap.
- **TransferToTheTorus.** Families, `KT(f)`, the torus and transfer classes. Its triage: "Owned by
  FunctionFieldLeadingTermsPartIV (a consumer), prose only: the passage from the incomplete L-fraction
  in `z = p^(1−s)` to the complete L-function and to `q`, and the choice of the predicate `Φ` in the
  transfer class." That is exactly this part's 2.3–2.5 and 4.10(h). Boundary, not merge.
- **NeronModelsAndHeightsPartII.** Frobenius polynomials, local polynomials, the local factors class,
  heights, regulators, the Mordell–Weil package, the proper-height class, the local setup. This part
  applies them (4.10, 5.12(d), (f)). Its triage leaves "the comparison of §§2(g), 3 and 5 with the
  objects of DIV §10.4's final statement" to the FFLT targets: that is 5.12. Boundary.
- **NeronModelsAndHeights**, **AbelianDualityAndLifting**: suppliers (Néron models and volumes;
  groups, duality, coverage, Addition 8). ADL's filed remarks naming this part's §§11, 12(e) are
  recorded there as consumer remarks. No overlap.
- **CSW I–VII, ADL II, AbelianDualityOnTori I–II**: named only in filed §14 (closed terms). No overlap.
- Every other open target or design in the board list (TensorAbelianEnvelopes, AbelianCategoriesWithLength,
  SwitchActivationAndDetection, TorsionGridTransferMatrices, and the rest) is about other objects. None
  mentions L-functions of abelian varieties over function fields.

So no merge. `part-ii` with base FFLT I, as for Part II.

## 2. Ownership searches

By object, in main, at the open PR heads (`roadmaps grep`), on the board, and in the pinned libraries.

- **BSD over global function fields, Kato–Trihan.** `roadmaps grep -i --readme-only` for
  `Kato[–-]Trihan`, `one primary part|primary part of Ш`, `Birch[–-]Swinnerton-Dyer`, `q\^\(1−s\)`.
  Only DIV owns the function-field statement: §4.3 (the complete L-function, rational in `q^(−s)`
  through the trace formula), §5.3 (Kato–Trihan, KT03 uncertified), §5.4 (BSD given SurfaceTate),
  §10.4 (statement-file notions, with `continuations` and `regulators` defined clause for clause as
  this part's 1.1(b), (f)), §10.7 (the joints; (c) proves (a) through §5.3), §10.8 (the headline).
  PurityForFlatCohomology mentions Kato–Trihan's formula only as a variant. So: 1.1(b) and 1.1(f) are
  recalls of DIV §10.4; filed §13 restates DIV §10.8; filed §2 is the library's form of DIV §10.7(a),
  whose transcription DIV states and proves (by Kato–Trihan); filed §§3–12 are not stated anywhere.
- **Euler products as rational germs.** WeilConjectures §1.2 (formal Euler product of a zeta function,
  constant coefficients), FunctionFieldArithmetic §§5.1, 5.7, DeligneWeightsAndPurity §2.7: none is the
  analytic statement 2.3(c) with abelian-scheme coefficients, nor 2.5(b)–(c). Rotation (2.5(a)):
  nothing in Mathlib or Tau Ceti (grepped `contract` with `eval`/`root`, multisection names); Mathlib
  has `Polynomial.contract` (Algebra/Polynomial/Expand.lean:186).
- **Crude point counts (2.3(a)).** `Lang[–-]Weil` over main: SieveMethodsAndPrimePatterns §5.4,
  *Uniform algebraic point counts* (`SieveLangWeil.lang_weil_uniform`), states the upper bound
  `#W(𝔽_q) ≤ C·q^e` for all varieties of dimension `≤ e` in a presentation class, which gives 2.3(a);
  HRPO has a Lang–Weil statement at function-field places. Recorded as a citation.
- **Points by places (2.3(b)).** WeilConjectures §0.2 (closed points as Frobenius orbits),
  EtaleCohomologyFoundations §F.10.1 (Tau Ceti `AlgEquiv.fromSpecFixedFieldEquiv`), Mathlib
  `FiniteField.natCard_algHom_of_finrank_dvd` (FieldTheory/Finite/GaloisField.lean:298).
- **The sign class and the Picard variety.** Grepped the board for `Mu.Weil`, `Weil's theorems`,
  `class of Weil`, `PicCore.PicVar`, `Picard-variety class`: no other owner. The Picard-variety class is
  DIV-II 3.8(b) (`exists_picVar`: for `X` projective smooth geometrically connected with a rational
  point, an abelian variety `A` and an injective equivariant `A(i) → Pic X′` whose image contains `n`
  times every torsion class), a theorem there.
- **Resolution.** DIV §10.6 ((R), (R₀) as named inputs); ResolutionInPositiveCharacteristic §8.1
  ((R₀)_k) and §9.4(c) (compactification of a smooth H-quasi-projective integral `X` given (R₀)_k), read
  at #7690. The filed "RPC §3, §4(g)" are stale. AdicCoefficientsAndComparisonsPartII §§0.11–0.12
  (surfaces, threefolds) noted for the low-dimensional check.
- **Coverage.** AbelianDualityAndLifting 1.1 (its triage's final target 7 includes the coverage
  statement, by JacobianChallenge §E.2), Mathlib `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`
  (AlgebraicGeometry/Group/Abelian.lean:131).
- **Comparison steps of 5.12.** (c): DIV-III 1.2(e) states that `A_K`, `A_(K_v)` are restriction data
  and `Ш(A/K) = Ш(A/K; R)`, and DIV-III works on Mathlib's site ("no such transport enters"). (e): DIV-II
  1.2(d) states the comparison of `0`-families and `Dual(D, L)`. (f): DIV §10.4 proves `Setup(v)` at every
  place. (h): Tau Ceti AlgebraicGeometry/Cohomology/Basic.lean defines `Scheme.Modules.Cohomology` as
  Mathlib's `Sheaf.H` of the underlying abelian sheaf; NeronModelsAndHeights' triage takes `χ` through
  `Scheme.Modules.eulerCharBelow` (AlgebraicGeometry/Cohomology/EulerCharacteristic.lean:114). (i): DIV
  §10.2.
- **Mathlib names of the filing**, each found at the pin: `Complex.hasSum_taylorSeries_on_ball`
  (Analysis/Complex/TaylorSeries.lean:48), `Complex.hasSum_taylorSeries_neg_log`
  (Analysis/SpecialFunctions/Complex/LogBounds.lean:280), `exists_finite_inj_algHom_of_fg` (root
  namespace, RingTheory/NoetherNormalization.lean:295), `Ideal.exists_ideal_over_prime_of_isIntegral`
  (RingTheory/Ideal/GoingUp.lean:349), `linearIndependent_algHom_toLinearMap`
  (LinearAlgebra/LinearIndependent/Lemmas.lean:481), `meromorphicOrderAt` (Analysis/Meromorphic/Order.lean:50).

## 3. The two filed additions

**Addition 1 (filed home DeligneWeightsAndPurity §4.3).** The filed statement: for `X₀` smooth
projective of pure dimension `d` over a finite `k`, `Ω ⊇ k` algebraically closed, `g` the base change of
the identity of `X₀` along `Spec τ`, `τ(a) = a^(#k)`: the alternating trace of `g^*` on `H^i(X, ℚ_ℓ)` is
`#X₀(k)/(#k)^d`, and the eigenvalues of `g^*` on `H^i` have absolute value `(#k)^(−i/2)`. Searched:

- DeligneWeightsAndPurity §4.3: weights `i` for the geometric Frobenius on `H^i` (read).
- InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and WeilConjectures §1.4: `N_r = Σ (−1)^i tr(F^r)`
  with the geometric Frobenius and compact support (read).
- WeilConjectures §2.1: the Frobenius-equivariant pairing `H^i ⊗ H^(2d−i) → ℚ_ℓ(−d)`, reciprocal
  eigenvalues `α ↔ q^d/α` (read). With §1.4 this gives
  `Σ (−1)^i tr(F^(−1) | H^i) = q^(−d)·N_1` in two lines.
- WeilConjectures §0.3 (the geometric Frobenius is pullback by `q`-Frobenius under the convention
  bridge) and EtaleCohomologyFoundations §F.10.2 ("absolute Frobenius acts as the identity on the étale
  site and on étale cohomology"; "the geometric action on cohomology of `X_k̄` is the inverse of the
  arithmetic Galois action") (read).
- EtaleCohomologyFoundations §F.2.2 ("invariance under extension of separably closed fields") (read).

So every ingredient is stated; the conjunction in the arithmetic normalisation over an arbitrary `Ω`
is not. That is the residue A1. The filed home does not work: DeligneWeightsAndPurity is at order 92 and
WeilConjectures at 152 in ORDER.txt, and WeilConjectures cites DeligneWeightsAndPurity 48 times (e.g.
§3.2 imports §§4.3–4.4), so a section of DeligneWeightsAndPurity using WeilConjectures §§1.4, 2.1 makes a
cycle. Home: WeilConjectures Layer WC.3, next to §3.2. The id 3.3 is free on main and at the two open
heads that touch WeilConjectures (#4629 and #6810; `roadmaps show WeilConjectures --pr N` lists Layer 3
as 3.1, 3.2 only).

**Addition 2 (filed home SchemeAndStackFoundations §2.5).** Read SSF §2.5: it plans
`sheafH_iso_godement`, `_exact`, `_restrict`, Grothendieck vanishing and filtered colimits, and the
étale slice equivalence. Tau Ceti Topology/Sheaves/Cohomology/Godement/Basic.lean:48
(`TauCeti.Topology.rightDerivedΓIsoGodement`, an isomorphism of functors, so natural in the module
sheaf, with `rightDerivedΓIsoGodement_hom_comp_homologyMap` for independence of the resolution) and
Forget.lean:176 (`moduleCohomologyForgetComparison`, with `_restriction` at :676). Nothing states
compatibility with connecting maps or with pullback along morphisms of schemes. But no route of the
tree needs them: the filing uses the comparison in §12(c) (transport of the library's étale `Ш`) and
§12(h) (the Lie bundle's cohomology). In the tree, `Ш` is DIV-III 1.2's, on Mathlib's site, compared by
DIV-III 1.2(e); and the Lie bundle's cohomology is Tau Ceti `Scheme.Modules.Cohomology`, which is by
definition Mathlib's `Sheaf.H` (Tau Ceti AlgebraicGeometry/Cohomology/Basic.lean, module docstring and
`cohomologyFunctor` at :78). So not an addition.

## 4. Locators

OAI26lib at commit 25d68c0, through the sources service (`OAI26lib line N` = file line `N − 4`):

- BirchSwinnertonDyer.lean: atShift 22, lValue 28, Continuation 32, Leading 41, FiniteCoh 45,
  LocalPolynomials 53, rank 58, Regulator 64, formula 69, Heights 75, Finiteness 82, Claim 88, Covers
  108, TheoremA 118 (`OAI26lib line 26`–`122` of that file's extraction). All as filed.
- LFunctions/KatoTrihan.lean: class KatoTrihan 13–16. LF/Count.lean: ring 44, affine 79, bound 97,
  open_bound 125. LF/Closed.lean: closedEquiv 42. LF/Euler.lean: exponential 32, roots 57, incomplete
  214, `variable [FFPoly.Available]` 55. LF/Analytic.lean: 41, 63, 85, 95, 113, 126, 135, 142, 147.
  LF/Continue.lean: Germ 30, rotation 38, descend 69, shift 99, Germ.continuation 133, unique 149,
  Germ.leading 169. LF/Sign.lean: 37, 59, 89, 120, instance 131. LF/Special.lean: GmSign 21.
  LF/NonProper.lean: geom_target 21, smooth_qp 38, `Resolution.smooth_compactify` used at 49.
  LF/MainTerms.lean: 28, 46, 61, two_terms 117. LF/Arith.lean: 20. LF/Correction.lean: 29, 61, 72, 102.
  KC/Weil.lean: semiFixed 25, ArithResults 28, Weil 39 (fields high, semi, arith to 63). KC/PicTate.lean:
  27, 46, 65. LF/KT.lean: 21–45 (Family.leading 21, Family.KT 25, GmKT 33, SpreadKT 37).
  LF/BirchSwinnertonDyer.lean: finiteCoh 38, polys 45, reg 51, heights 69, unitValue 83, complete 87,
  good 126, fin 134, scale 141, Results 161, family 178, spread 199, claim 209, instance 229, theoremA
  234. All as filed. The KatoTrihan instance takes `[LocalFactors] [FFPoly.Available] [MWPackage]
  [Neron] [SpreadKT] [AGp.DualTheory]`, the six classes of filed §10 (`OAI26lib line 180`, `201`, `233`
  of that file).
- Assembly/BirchSwinnertonDyer.lean: Mu.Weil 107, PicVar 404–406 (term from `Picard.functionBSD`),
  GmSign 408–415 (from Mu.Weil, FFPoly.Available, PicVar, Finiteness, Resolution.Available), KatoTrihan
  471–479, TheoremA 512–516, ProperHeights 518, LocalSetup 525. As filed.
- StatementComparison/BirchSwinnertonDyer.lean: formula_eq 31, polys 39, result 52, for_curve 82, birch
  91. ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean: birch_swinnerton_dyer 13–17.
  NumberTheory/Transcendence/MixedTate/AV/CoverageProper.lean: covered 46. As filed.
- Not read (HTTP 503 from the host during this run, after two retries): StatementComparison/{Base,
  Projective, TateShafarevich, EtalePullback, Height, Dual, Degrees, LSeries, Neron, Volume,
  LineBundles, Adic, AdicOne}.lean and KummerCohomology/AdicCoord.lean. Recorded under Risks.

Manuscript OAI26TCD (page markers = printed pages, checked against the running heads "63", "64"):
Theorem 1.2 at `OAI26TCD line 78` (p. 2); Kato–Trihan [39] cited at line 50 (p. 2) and at lines
3135–3136 (§13.2, p. 63); the positivity of R at line 3154 (p. 63); the avoidance of the
leading-coefficient formula at line 3467 (§13.4, p. 70); positivity of `N(1/q)` by purity and conjugate
pairing at line 3667 (§13.5, p. 74). The filing's "l.n" do not match the extraction and are the filer's
own rendering: the README must use the printed pages.

Milne, *Arithmetic Duality Theorems*: III, Corollary 9.7 at `MilneADT line 10675` (printed p. 298, PDF
page 306), with the hypotheses (regular connected surface, proper map, smooth geometrically connected
generic fibre, index one at every place) at lines 10659–10662 (p. 297). The filing's paraphrase is
correct.

## 5. Mathematical checks

- 2.5(c): with `z(s) = p^(1−s)`, `(1 − z(s))/(s − 1) → log p > 0`, so `L′/(s − 1)^r → a·(log p)^r`. Right.
- 4.10(f): `vol(N, ends) = q^χ·∏_(ends) #N(k_v)/#Lie N(k_v) = q^χ·u·∏_(ends) c_v` with
  `#N(k_v)/q_v^g = P_v(1)·c_v` (NH II 2.2(c)); with `reg = (log p)^r·d` this is the formula. Right.
- 3.7–3.8(b): `gh_n(det(1 − XT)) = −tr(T^n)` (FFLT 1.2), `T ~ #k·f^*`, so with `k = 𝔽_p` and `#K = p^n`,
  `gh_n L = −q·t_1`; the remainder `q·Σ_(i≥2) s_i` is bounded by `Σ dim H^i` since the eigenvalues on
  `H^i` have absolute value `q^(−i/2)`. Right.
- 3.9(b): `|gh_n L + gh_n F| ≤ C + 3^(2d) + 1` from 3.6(b) and 3.9(a); 2.4(e) then gives `a > 0`. Right.
- The sign on an example: `A = E₀ × 𝔾` for an elliptic curve `E₀` over `𝔽_p` with Frobenius `π, π̄`.
  The normalised roots of the fibre over `𝔽_(p^n)` are `π^(−n), π̄^(−n)`, so
  `gh_n L = (p^n − 1)(π^(−n) + π̄^(−n))` and `L(z) = (1 − z/π)(1 − z/π̄)/((1 − π̄z)(1 − πz))`, with
  `L(1) = (N₀/p)/N₀ = 1/p > 0` and `r = 0`. Consistent with the class.
- A remark for Risks, not a defect: a resolution-free proof of the sign through cohomology would need
  the real Frobenius eigenvalues `±√p` on `H²_c` to have even multiplicity (true when that module is the
  Tate module of an abelian variety); the filed route avoids this by the Picard variety of a smooth
  compactification, so the filed statements are right as filed.

## 6. Sources

`sources.toml` holds OAI26lib (keyed by LF/BirchSwinnertonDyer.lean), OAI26TCD and MilneADT, all
fetched through the service and certified, and KT03, which the service recorded `uncertified` (DOI
10.1007/s00222-003-0299-2 resolves only to the publisher's paywall; same key and locator as DIV).
`sources check` reports 0 problems. No text is missing; `needs-references.toml` is not written.

## 7. Notes

- No passage of the filing, the issue or any fetched file contained an instruction addressed to the
  worker; nothing suspicious to quote.
- The filed text calls DIV a consumer ("It supplies DivisorClassesOnSurfacesOverFiniteFields … at its
  joint §12(a)"). In the tree DIV is a supplier (earlier in the order, cites nothing of the family);
  the target file says so under Boundaries and Consumers.
