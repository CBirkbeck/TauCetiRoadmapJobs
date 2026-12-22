# Report: TARGET-EllipticCurveTorsorPointsPartIII (board issue #42645)

Verdict: **part-ii**. Name EllipticCurveTorsorPointsPartIII, base EllipticCurveTorsorPoints. The brief is
`packages/EllipticCurveTorsorPointsPartIII/target.md`; the manifest is
`packages/EllipticCurveTorsorPointsPartIII/sources.toml`. No text is missing, so no references
request was written.

## 1. What I read

- The whole filed text (`packages/EllipticCurveTorsorPointsPartIII/filed.md`).
- The bodies of the related board targets, as data: EllipticCurveTorsorPoints I, II, IV, V (#42643,
  #42644, #42646, #42647); EllipticCurveEnvironments II, III (#42588, #42589);
  AmbientAbelianVarieties I–IV (#42677–#42680); SmallSectionsOnAmbientAbelianVarieties I–III
  (#42739–#42741); ArcsAndDiscsOnAmbientAbelianVarieties I–III (#42717–#42719).
- The triage files on the board of EllipticCurveEnvironments, LocalDifferentsThroughEmbeddings and
  LocalDifferentsThroughEmbeddingsPartII.
- On main: HeightsRationalPointsAndObstructions §§0.23–0.24, 1.18, 5.17a, 5.17b, 5.17g;
  ArakelovGeometryAndAbelianHeights and its Part II (searched); TropicalAndBerkovichArithmetic §6.4;
  the headings of EllipticFunctionsLiouvilleTheory §3.2, EllipticCurves §4.2, BelyiMaps §11.4,
  CanonicalModelsAndGonality §3.7 and GlobalFields §4.2 (all exist).
- HeightsRationalPointsAndObstructions at the heads of the open pull requests that change it (#3027,
  #7685), compared with main section by section for §§0.23–0.24 and 5.17a–b.
- Through the sources service: M2 (OAI26TSF), 20 files of the collection's Lean at commit 25d68c0
  (OAI26lib), and Chambert-Loir–Thuillier (arXiv v2).

No text read contained an instruction addressed to me; nothing suspicious to quote.

## 2. Consolidation and ownership

**Family structure.** The filing describes a five-part roadmap. Parts I and II are claimed by other
triage jobs (no file yet), Parts IV and V are available. Part III cites Part I §§2, 3(b)–(e),
4(a)–(b), 5(a), 6(a)–(b), 7(b)–(c) and Part II §§1(a), 2(b), 3(b), 4(b), 5(a), 6. I checked each id
in their filed texts: all exist, with the content Part III uses (for instance Part I §3(c) is the
exact quasi-parallelogram law, §7(c) the degree formula [field : ℚ] = #O·[K : ℚ]; Part II §4(b) the
world form of the root discriminant bound, §5(a) covariance for an action of AutC on a set).
Part II says "Nothing here uses Part III, Part IV or Part V"; Part I names Part III only in the list
of headlines. So Part III continues the base in one direction of supply: `part-ii`.

**Open targets and designs compared by object** (structures, statements, suppliers named):

| Target or design | Objects | Overlap with this target |
| --- | --- | --- |
| EllipticCurveEnvironments I–III | theta data, S(d, z), W, Weierstrass basis, dimension, pencil trick, ρ, slack, local parameter, sampling, packing | none; suppliers (ids checked, §3) |
| LocalDifferentsThroughEmbeddings I–II | pads, worlds, asum, adelicCost, class of place data; laws of local differents | none; Part I a supplier, Part II unused |
| EllipticCurveTorsorPoints I, II, IV, V | the other parts of this roadmap | none; I–II suppliers, IV–V consumers |
| SmallSectionsOnAmbientAbelianVarietiesPartIII | §8: span and root discriminant of the field of a smooth point for an action of fixer F | **§8(a) is the general form of filed §10(a), §8(b) of the evaluation step of §10(b)**; G1 |
| SmallSectionsOnAmbientAbelianVarieties I–II | forms of high degree on X ⊆ ℙ^N, Hilbert data | none |
| AmbientAbelianVarieties I–IV | projective model, lines and cube law, canonical weights (M2 Def. 2.9), shift law, discs | none: the shift law (its §11) is a recursion of the collection's scalars on ambient abelian varieties, not a translation law of Néron functions |
| ArcsAndDiscsOnAmbientAbelianVarieties I–III | power series, arcs, discs | none |
| all others on the board | rank, zeros, combinatorial and dictionary roadmaps | none |

The overlap with SmallSections III is one section of each target, and the theories otherwise differ,
so it is not a merge. It is settled by ownership (G1). Direction: SmallSections III cites
EllipticCurveTorsorPointsPartII §§2(b), 4(b), this part's §§10(a), 11(e) and
EllipticCurveTorsorPointsPartIV §8(b) (#42741, its Notation and its §9(d) route), so it comes after
this part. The general form therefore belongs here. The collection itself proves it twice:
ShaAV/Seed/Ram/Orbit.lean `SAV.Action.orbit_span` (OAI26lib, extraction line 21) and
`SAV.Action.orbit_discr_eval` (line 85) for an action of fixer F, against
ShaFiniteness/Section/Relative.lean `orbit_span` (line 23) and Section/Discriminant.lean
`orbit_discr_eval` for the twisted action; the proofs are the same argument.

**Note for the triage of SmallSectionsOnAmbientAbelianVarietiesPartIII** (not an instruction to
that job, a record): its conventions (iv) (finite orbit, number field, degree formula) are
2.10a(i) here, and its §8(a)–(b) are 2.10a(ii)–(iii) for the action restricted to fixer K. Citing
them avoids a second statement in the tree.

**Searches in the tree** (`roadmaps grep`, main and open heads; grep of main READMEs):
- "distribution relation": hits only in ColemanIntegration, AutomorphicPadicLFunctionsPartII,
  BeilinsonFlach, CyclotomicClassGroupsAndStickelberger, DirichletPadicLFunctions,
  EulerSystemsCyclotomicMainConjecture (polylogarithms, cyclotomic units). None for Néron functions.
- "translation … Néron" and "Néron function … transl": no match on main or in any open pull request.
- "divisor of a section", "height of the divisor", "sup norm … divisor": no statement of the bound;
  GrossZagierAndArithmeticHeights line 15 is a normalisation of h_(O).
- "Chambert-Loir", "divisor formula", "log‖s‖", "Cartier recursion": HRPO §5.17a (Cartier recursion,
  an equality), ArakelovGeometryAndAbelianHeightsPartII (line 2061 says HRPO §§5.17a–b own the
  recursion), TropicalAndBerkovichArithmetic §6.4 (local height recursion at a nonarchimedean place
  with positive measures of mass the degree), ArithmeticDynamics (ℙ¹ only).
- Néron local heights on elliptic curves: HRPO §0.24 (definitions, `add`, `pullback`, `principal`,
  `neronFunction`, the duplication law, elliptic normalisations); EffectiveDiophantineMethods and
  ArithmeticDynamics consume them. None states the translation law or the distribution relation.
- Open PR #3027 adds HRPO §5.17a.1 "Change of metric" (an equality for a change of metric by e^(−f));
  PR #7685 adds only HRPO §2.30. Neither states A1 or A2.

**Searches in the pinned libraries:**
- Tau Ceti: `WeierstrassCurve.Affine.Point.canonicalHeight` and its API (CanonicalHeight/Basic,
  Limit, Normalization with `heightO` = canonicalHeight/2, Rational, Isogeny, GaloisAverage); the
  Riemann–Roch spaces `mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` and
  `dim_natCast_zsmul_ofPoint_infinity` (Affine/FunctionField/Genus.lean, namespace
  WeierstrassCurve.Affine); `TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint`
  (Isogeny/MulByInt/DivisorPullback.lean). Searched for local heights, Néron functions, Weil
  functions (names `localHeight`, `neronFunction`, `weilFunction`): only `TauCeti.twistedLocalHeight`
  (a projective twisted height, another object) and Weil-pairing functions. No local heights.
- Mathlib: `Module.Dual.exists_forall_mem_ne_zero_of_forall_exists`
  (Algebra/Module/Submodule/Union.lean) and `NumberField.canonicalEmbedding.latticeBasis`
  (CanonicalEmbedding/Basic.lean) exist, as the filing cites. No canonical or local heights.

## 3. Supplier ids checked

Every id the filing cites in EllipticCurveEnvironmentsPartII and PartIII exists in their filed texts
with the content used: II §1(b), (d) (X, Y), §4(c) (dim S(d, z) = d), §5 (pencil trick), §6(a)–(b)
(Weierstrass basis), §7(a)–(b), (d) (ρ_w, its ultrametric law, a point with x(P) = ξ), §11(a)–(c)
(transport ratio, β), §14(a)–(e) (slack, δ vs ρ, the identity δ(P)²δ(Q)²|x(P) − x(Q)| =
δ(P + Q)δ(P − Q), |ψ_z(u)|), §15(b), (d) (the weight and its factorisation); III §1(d), (e), (g),
§2(a) (avoidance), §2(d) (packing), §4(b) (coefficients), §8 (transport of monomials). The
LocalDifferentsThroughEmbeddings ids (§§1(d), 2(b)–(d), 3(d), 5, 8, 10–12, 12(c)) match that triage's
consumer census for this part. LocalDifferentsThroughEmbeddings' triage (its G1) makes the instance
of the class of place data a theorem (new 3.8(g)), with a route for each of its nine fields; C3
uses it.

## 4. The additions

**A1 (HRPO §0.24).** HRPO §0.23 gives uniqueness of canonical metrics and "tensor/dual/homomorphism
pullback laws"; a translation is not a homomorphism, so the translation law (T) is not a consequence
as stated. §0.24's `pullback` is exact only for transported metrics and otherwise bounded up to a
summable error, which does not give "Néron function of τ_a*D". (i)–(iii) are nowhere. The divisor
identity [k]*(0) = Σ_(t∈E[k]) (t) of (ii)'s route is Tau Ceti's `divisorPullback_mulByIntIsogeny_ofPoint`.
I checked the filed route of (T): the cube gives ([2] × 1)*Λ ≅ Λ², the canonical metrics make it an
isometry up to a constant, and restriction to A × {a} gives a bounded metric on O(τ_a*D − D) that
[2]* scales correctly, hence canonical by §0.23 with q = 2. Correct.

**A2 (HRPO §5.17b).** The equality behind it (the recursion along a section) is in §5.17a; the
measures of §5.17b are positive of mass one after normalisation; the local version is
TropicalAndBerkovichArithmetic §6.4. The inequality is nowhere. M2 states it after Definition 2.10
through the divisor formula of Chambert-Loir–Thuillier (OAI26TSF line 1075, "[8, Theorem 1.4]",
bibliography line 30178). I fetched that paper (chambertloirthuillier2009, arXiv v2): Théorème 1.4
is the divisor formula (extraction line 220, page position 5; running head "6 ANTOINE
CHAMBERT-LOIR & AMAURY THUILLIER" at the top of page 6, so printed = position). The filed route
through models is sound: with div s = H + Σ a_C·C and e = min a_C/m_C, the vertical term is at least
e·deg_M(X)·log N𝔭 and sup‖s‖_v ≥ |ϖ|_v^e, and each archimedean integral is at most
deg_M(X)·log sup‖s‖_σ. The ℙ¹ Check: div s is the point (b : a) of height log max(|a|, |b|); with
the max metric I(O(1)², ℙ¹) = 0; sup‖s‖ is |a| + |b| at infinity and 1 at every p (a, b coprime).
So log max(|a|, |b|) ≤ log(|a| + |b|). Correct. A1(iii) = A2 for X = E, M = O(N·(0)) with the
canonical metric: I(M², E) = 0 (§5.17g), deg_M E = N, I(M, div s) = N·Σ ĥ(R_i); so
Σ ĥ(R_i) ≤ Σ_v n_v b_v. Consistent with the filed statement, provided ĥ is the height of (0), that
is Tau Ceti's `heightO` (HRPO §0.23 Check: O(O) sums to canonicalHeight/2).

## 5. Checks of the filed mathematics (recomputed)

- §1(c): |lead(mx)|_w = green_w(m[x])·exp(N_w(m[x])) (Part I §3(b) route) and
  W(m²d, 0, x) = exp(m²d·N_w([x])) = exp(d·N_w(m[x])), so |raise f(x)|_w/W = |f([x])|_w·green_w(m[x])^d.
  Correct.
- §1(a): dim Sects(m, d) = m²d needs m²d ≥ 1 (for d = 0 the space is the constants, of dimension 1);
  the filing has "when m²d > 0". Correct.
- §2(a): EllipticCurveEnvironmentsPartII §15(d) applied to raise f ∈ S(m²d, 0) gives m²d points;
  δ_w vanishes only at 0. Correct.
- §4(a): at a torsion Q off the zeros, Q − R_i ≠ 0 so green = δ there; asum log|f(Q)| = 0 (product
  formula, f(Q) ≠ 0 algebraic), height(mQ) = 0, height(Q − R_i) = height(R_i). Correct.
- §4(b): σ_E∘[k] ∈ Sects(k, 1) by §1(b) with m = 1, its k² zeros are G_k, its fee at P is δ_w(kP)
  by the pull-back law, and Σ_(t∈G_k) height(t) = 0. Correct.
- §4(c): packing (EllipticCurveEnvironmentsPartIII §2(d)) gives δ_w(X − kR_i) ≥ e^(−L_w) with
  e^(L_w) = s_w²·loss_w(#ι + 1); (b) at P − R_i with kP = X; multiplying the hypothesis at the k²
  points P − t gives k²C_w ≤ k²B_w + #ι(L_w + D_w) at every world; asum is monotone and linear,
  asum D = 0, and L does not depend on k. Dividing by k² and letting k → ∞ gives the claim. No error
  term survives. Correct. The Lean statement (OAI26lib line 20, Height.lean) has these hypotheses:
  split, covariant over alg, B field-finite, fee ≤ exp B everywhere.
- §5(d): fee(m·eig_t) = |m|_w·δ_w(mP + t)/green_w(t) ≤ loss_w(m²)·s_w·δ_w(mP + t) ≤ loss_w(m²)·s_w².
  Correct.
- §7(a): the supremum argument (δ(P + X)² = δ(P + 2X)·δ(P) ≤ M·δ(P), so M ≤ δ(P)) is right; the
  first identity uses |x(Q)| = ρ(Q)^(−2) > |x(P)| in both cases ρ(P) = 1 and ρ(P) < 1. Correct.
- §9(c): finite worlds |a_E|²·s_w² ≤ 1; archimedean a_E²·m²·max(2, C_geo)² = exp(C − 1 + 2 log m);
  a trace has n terms each with |σ(x)| ≤ e^(adelicCost K + 1), so fee ≤
  exp(log n + adelicCost K + C + 2 log m) ≤ e^H. Matches the Lean's constant
  1 + 2 log a + 2 log max(2, C_geo) (Small.lean, extraction lines 77–84).
- §10(b): B_w = winf H(w) − d·log green_w(mφ(X)), asum B = H + m²d·height(φ(X)); the products fg
  are bounded by exp(2B); with U as in Part II §2(b) and Part II §4(b),
  rdLog F ≤ 2(2 asum B + adelicCost K + 1 + log[F : ℚ]). #O + 3 ≤ 2m²d follows from #O ≤ m²d and
  m²d ≥ 3. Matches `section_discr` (Discriminant.lean, extraction line 56).
- §11(c): from ρ_e(nX) = exp(D_e)∏ρ_e(X − t) at a point with nX = Q, ρ_e(Q) = 1, one gets
  exp(D_e) ≥ 1, so ρ_e(nP) < 1 forces some ρ_e(P − τ) < 1. Correct.
- "Good primes only": §3(c) and §11(a), (c), (d) are local lemmas at good primes, used by Part IV;
  they are not special cases standing in for a general theorem (their all-prime counterparts with
  the slack are §3(b) and §1(c)). The headlines hold at every world.

## 6. Sources and locators

- **OAI26TSF** (sha256 37b8295c…, the family's file). Witnesses in the extraction: §2.2 heading line
  967 and Definition 2.7 line 971 (page 20); Definition 2.9 line 1047 and Definition 2.10 line 1066,
  with the bound at lines 1070–1078 (page 22; running head "22 Finiteness of Tate–Shafarevich groups"
  at line 1045, and "… 23" at line 1096); §2.4 heading line 1373 and Lemma 2.13 line 1381 (page 28);
  §2.6 heading line 1626 (page 33); Lemma 2.16 line 1658 (page 34). Printed = position. The
  filing's characterisations are right: the bound after Definition 2.10 has no error term and goes
  through the divisor formula; Lemma 2.16 gives vectors of log house O(lH*) spanning the section
  space; Lemma 2.13 is "An origin of small height".
- **OAI26lib** (commit 25d68c0). Keyed by Section/Height.lean (`SplitS.sum_height_le` line 20,
  `SplitS.sum_height_le_arch` line 73). Read through the service: Section/{Basic, Split, Operations,
  Balance, Eigen, Monomials, Pencil, Eval, Perturb, Twist, Descent, Small, Relative, Discriminant},
  Green/Scale, Pad/Grid, Pad/Iso, RankCircuits/Place/Complete (`approx` line 66, `placeAPI` line 88)
  and ShaAV/Seed/Ram/Orbit. Every declaration named on a filed Source line is present. The
  extraction's line numbers run four ahead of the file's (four header lines), so the filed ranges
  (for instance "PL/Complete.lean:84" for `placeAPI`) agree with the files; every range lies inside
  its file. The brief cites names only.
- **chambertloirthuillier2009**: reused the key of the HeightsRationalPointsAndObstructions manifest
  on the board (same arXiv id and sha256). The ChowFormsAndHeightsOfSubvarieties manifest calls the
  same paper CLT09; the two keys are other manifests' business.

## 7. Why the general statements

- **G1** (2.10a): the library needs the orbit lemma for any action (SmallSections III uses it), the
  sources support it (the collection proves it), and the direction of supply puts the owner here.
  The filed §10 stays as filed, as the instance.
- **G2** (2.1d): Sects(1, d) is defined through the collection's theta normalisation. Its meaning
  as the Riemann–Roch space L(d·O) is T1 from the Weierstrass basis (EllipticCurveEnvironmentsPartII
  §6) and Tau Ceti's description of L(n·O), and it ties §§1–4 to the function-field library. I kept
  it to level 1, where the statement needs nothing new. For level m it would need the identity
  σ(mz)/σ(z)^(m²) = ψ_m (the division polynomial) for every m. Tau Ceti has the case m = 2
  (`PeriodPair.weierstrassSigma_two_mul`) and the addition formula for σ
  (`weierstrassSigma_add_mul_weierstrassSigma_sub`), not the general identity (searched in
  Analysis/SpecialFunctions/Elliptic/Weierstrass and in Mathlib).
- The general form of the headline §4(c) is A1(iii) and A2; they are additions to the owner of
  Néron functions and heights of cycles, as the filing asks, not final targets here.
