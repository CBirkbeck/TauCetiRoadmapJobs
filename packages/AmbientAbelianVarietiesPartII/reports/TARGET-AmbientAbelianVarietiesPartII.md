# Report: TARGET-AmbientAbelianVarietiesPartII

Verdict **part-ii** on AmbientAbelianVarieties (board issue #42677, claimed, no triage file yet).
Name AmbientAbelianVarietiesPartII, as suggested. The brief is `packages/AmbientAbelianVarietiesPartII/target.md`;
the sources are recorded in `packages/AmbientAbelianVarietiesPartII/sources.toml` (`sources check`: 0 problems).
No text is missing; no references request was written.

## 1. What I read

- The whole filed text (`filed.md`, board issue #42678).
- The board issues of the family and of its neighbours, read-only with `gh issue view`: AmbientAbelianVarieties
  I, III, IV (#42677, #42679, #42680), SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741),
  ArcsAndDiscsOnAmbientAbelianVarieties I–III (#42717–#42719). I grepped them for citations of this part
  (word-bounded, so that `ArcsAndDiscsOnAmbientAbelianVarietiesPartII §…` is not mistaken for this roadmap).
- The triage files on the board of LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints,
  EllipticCurveTorsorPointsPartIII, EllipticCurveEnvironmentsPartII and the accepted package
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses (target.md and README).
- `board-packages-index.txt` (no package under review), `open-pull-requests.md`, `merge-order/ORDER.txt`
  (no roadmap of the family is in it yet).
- The supplier sections on main, each read where it stands: AbelianSchemesAndArithmeticModuli §§A1.4, A1.5 and
  its Examples (README lines 508–544, 857–860); HeightsRationalPointsAndObstructions §§0.23–0.25 and §5.9d;
  JacobianChallenge §E.1; ComplexComparisonPartII §C3.2d.3; SchemeAndStackFoundations §0.3.

## 2. Consolidation and duplication

**Open targets and designs.** Compared by object with all of them; the ones that touch the subject:
- AmbientAbelianVarieties I (#42677): projective sets, regularity, Segre products, saturation, minors, closed
  projections, constants, ambient abelian varieties, conjugation, representatives, the chart bridge and the
  projective model with its addition (A1) to SchemeAndStackFoundations §0.3. It states no line, section, class,
  cube law, law data or re-embedding. It names Part II §5(c) only in the family's list of headlines. Supplier
  (the base), not an overlap.
- AmbientAbelianVarieties III (#42679) and IV (#42680): consumers (section 4 below).
- ArcsAndDiscsOnAmbientAbelianVarietiesPartII (#42718) §8: the scalar factors ν_n(p), π(p, q) at infinitesimal
  points, restated from OAI26lib Inf/Standard.lean. Its Needs line cites "AmbientAbelianVarietiesPartII §4(b) (law
  data)". An extension of the law data, not a second statement of it. Consumer.
- SmallSectionsOnAmbientAbelianVarieties I (#42739) §3: base-point-free generation of forms with a uniform
  constant. It concerns forms only; this part's generation lemma (5.3a) concerns sections of O(1)^n·M for a line M.
  No overlap. Part III (#42741) cites §4(b).
- TorsorPointsAndPairingIncrementsForTateShafarevichClasses (accepted, ORDER.txt 171): its target.md (lines 94–98,
  128–145) and README (Not planned here) decline to plan the collection's ambient model, as a second theory of
  complex projective abelian varieties, and mention law data and the re-embedding class only as background. No
  overlap; recorded as risk R2, and part of the reason for G1.

**Main and open pull requests** (`roadmaps grep`, index of 2026-12-22; mega-PRs filtered):
- `sum.difference` and `(x + y, x − y)`: only AbelianSchemesAndArithmeticModuli §A1.5 and its Examples (line bundle
  isomorphisms, no forms), its §A2.x Mumford-bundle computation, and unrelated quadratic-form uses.
- `quartic duplication`, `by forms of degree`: HeightsRationalPointsAndObstructions §0.25 (`exists_quartic_duplication`,
  n = 2 and 2^l) and §5.9d (`multiplication_polynomialPresentation`, degree O(n²) padded, with height bounds). Open
  PR #7685 carries HRPO with §0.25 unchanged.
- ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology §4.2(c): [m]*c = m²c for classes with the
  parallelogram law on abelian schemes over a local base. A scheme-level relative of 5.4(a); comparison at most.
- `roadmaps overlaps` for AbelianSchemesAndArithmeticModuli, HeightsRationalPointsAndObstructions, JacobianChallenge,
  ComplexComparisonPartII: no open PR drops an id this brief cites (§§A1.4, A1.5, 0.25, 5.9d, E.1, C3.2d.3).

**Pinned libraries** (grep of Mathlib and Tau Ceti for Pic, picard, LineBundle, invertible sheaf, seesaw, cube):
- Mathlib: `CommRing.Pic` (Picard group of a ring); no Picard group of a scheme, no seesaw, no cube.
- Tau Ceti: `TauCeti.AlgebraicGeometry.LineBundleClass` (LineBundle/Class.lean, the Picard group of a scheme, with
  `mk_eq_one_iff`); relative Picard functors (PicardFunctor/*, `relativePicardFppfSheaf`); gluing from unit
  cocycles (LineBundle/Cocycle.lean: `UnitCocycle.ofOpens`, `UnitCocycle.exists_isInvertible_iso_twist`); projective
  space ℙ(K^ι) = Proj Sym_K(ι → K) with `TauCeti.projCoord`, `TauCeti.exists_eq_projChartEval`
  (ProjectiveSpectrum/HomogeneousCoordinates.lean). No point-set lines on subsets of ℂ^ι, no cube law in that form.

Conclusion: nothing owns the target; it is not a duplicate; it overlaps no open target or design enough for a
merge; it continues Part I in its direction of supply: `part-ii`.

## 3. Checks of the filed statements

**Part I ids.** Every Part I id the filing cites exists in #42677: Notation; §1(b); §2(a)–(b); §3(a)–(b);
§4(a)–(b); §5(a), (b), (d), (e), (g); §6(a)–(c); §7(b); §10 with (A1) clauses (i)–(v); §11.

**OAI26lib locators** (commit 25d68c0, 29 files fetched through the sources service; the extraction line is the
file line + 4). Every declaration on a filed Source line is at its filed line:

| File (ShaAV/…) | Declarations at the filed file lines |
| --- | --- |
| Line/Core.lean | Line 65, RegAt 76, exists_frame 99, regAt_one 106, ext 166, exists_line 175 |
| Line/Sections.lean | Γ 90, mul_ne_zero_of_mem 147, Unit 155, Pic 212, cls 217, Line.exists_unit 234 |
| Line/Basic.lean | hyper 31, regAt_hyper_pow 39, forms_le_Γ 44, Full.Γ_eq 53, full_of_Γ_le 58, Line.RegAt.exists_mul_form 63 |
| Line/Full.lean, Line/Saturation.lean | Full 11; Saturated.Γ_eq 17, eventually_Γ_eq 23, full_of_saturated 27 |
| Line/Pull.lean, Line/Product.lean | pull 42, Line.comp_mem_iff 92, Presents.mem_Γ 103, Full.presents_iff 111; prod_hyper 10 … pull_sub_hyper 39 |
| Line/CubeLaw.lean, Line/Cube.lean | class CubeLaw 14 (fields 15–32, export 34); cubeLaw 81 |
| Line/Quadratic.lean | cls_parallelogram 25, cls_zsmul 53 (hypothesis cls([−1]*L) = cls(L), class CubeLaw) |
| Line/Standard.lean | LawData 25, LawData.Valid 32, Standard 63, normer_mem 161, para_mem 165, Defined.normer_mem 195, Defined.para_mem 199, coefficient clauses 203–213 |
| Line/StandardProof.lean | standard 125 ([CubeLaw], full, symmetric O(1)) |
| Line/Reembed.lean, Line/ReembedProof.lean | ReembedKit 12; nextPV 39, NegPerm 85, nextAV_forms 98, nextAV_saturated 126, mk_of_bound 173, reembed_negPerm 189, reembedKit 214 |
| Finiteness.lean | 31: cubeLaw as a local instance; 35 and 48: ReembedKit := reembedKit AV.standard |

Witnesses, for instance: OAI26lib (Line/Cube.lean) line 85 is `cubeLaw`; (Line/StandardProof.lean) line 129 is
`standard`; (Line/ReembedProof.lean) line 218 is `reembedKit` with the hypothesis of §4(c) for all X;
(Finiteness.lean) lines 35 and 39 are the local instance and the application. Further declarations used by the
brief: Line/StandardLine.lean `symmetric` (file line 58, the converse in §4(c)), `normerLine`, `paraLine`;
Line/Bilinear.lean `poinc` (P(x, y)) and `cls_poinc_add`; the route lemmas of §3 (file lines),
Line/Clearing.lean `eventually_generated` (98), `eventually_finite_generators` (114), Line/FiberTests.lean
`isOpen_detects` (147), `regular_of_detects` (155), Line/Interpolation.lean `extend_column` (188),
Line/Seesaw.lean `isClosed_trivial` (49), `trivial_of_rows` (65). The fields of LawData.Valid (Standard.lean file lines 33–58) are exactly the validity
conditions of filed §4(b), including the exponents |m|² and |n|².

**M2 locators** (OAI26TSF, the PDF at 25d68c0, the family's file): Lemma 1.3 on printed p. 3 (OAI26TSF line 102,
running head line 101); §2 "A Galois orbit of small height meeting two residue classes" opens on p. 16 (line 749),
and the projectively normal embeddings by large powers of Θ and Θ|Z are fixed on p. 17 (line 819, running head
line 795); Definition 2.9 and the paragraph on P(x, y), biadditivity and Θ(kx) ≅ Θ(x)^(k²) by the theorem of the
cube, with the rigidified isomorphisms commuting with duplication, on p. 22 (lines 1047–1064). The three
differences of filed §6 are accurate.

**Routes.** I re-derived the routes of §§3–5 and found no error. Checked in detail:
- §3(1): on irreducible X, nonzero sections of M and M⁻¹ give a nonzero constant product, so both are units; the
  set where Γ(L_y) = 0 is open by (R1) with a = ∅.
- §3(3): the bad set of the frame f is closed in X × Q, its image in X × Z is closed (Part I §5(d)) and misses
  (x₀, z₀); field (1) and the irreducibility of X × Z (Part I §5(e)) spread triviality to all rows, then field (2)
  with the face y₀.
- §4(a): P(p, q + r)/(P(p, q)·P(p, r)) is trivial on the three faces; the recursion a_(n+1)·a_(n−1) = a_n²·a_1²
  gives a_n = a_1^(n²).
- §4(c): the restrictions of Q to y = 0, x = 0 and the diagonal are 1, N_(−1) and N_2. N_(mn) = [n]*N_m·N_n^(m²).
  Both sides of the para identity equal (ab)^(2n²)/(σδ) (I expanded both), and the constants agree at (0, 0).
  X × X is full by the interpolation argument. Conjugates of ν_n and π present the same maps and are 1 at 0.
- §5: X′ is normalised (the first nonzero product is 1·1); negation swaps (a, b) and (b, a); forms_d(X′) =
  forms_(2d)(X) when negation permutes coordinates; the induction from saturation above D + 1 to above D uses 2d > D + 1
  for d > D ≥ 0.
- The Checks of §§1–5 are right. One subtlety, which the brief turns into a Check (C6): on a Weierstrass cubic
  with coordinates (X, Y, Z), coord(−x) = ε(x)·(coord_X, −coord_Y, coord_Z)(x) with ε = −1 exactly at the points led by
  Y. So [−1]*O(1) and O(1) are equal in class but not as lines, and the normalised ν_(−1) = −ε is not constant. It
  shows why the hypothesis of §4(c) is on classes and why ν_n is a section of a line, not a regular function.
- (A2): projective normality lifts the pulled-back coordinate sections (H⁰ of L^(n²) and, by Künneth, of L² ⊠ L²);
  bidegree (2, 2) forms are degree-2 forms in Segre coordinates; on the proper geometrically integral A^m two
  rigidified isomorphisms between the same line bundles differ by a constant equal to 1 at 0. The pivot choice of
  the lift gives the equivariance, as in Part I §7(a)–(b).
- The Remark of §1: lines are the global sections of F*/O*, with F* the sheaf of nowhere-zero functions (flasque:
  extend by 1), so Pic(X) = H¹(X, O*). On the closed points of the reduced scheme this is the scheme's Picard group,
  because the opens and the regular functions correspond (Part I (A1)(iii); a section vanishing at all closed points
  of a reduced Jacobson scheme is 0). This is G1's route, written without H¹ through Tau Ceti's unit cocycles.

## 4. Consumer census

From the board issues (word-bounded grep, then read in place):
- AmbientAbelianVarietiesPartIII (#42679): Needs "Part II §§1–4"; Source of its shift law "Part II §§1–2, 4";
  in place §1(b), §2(a), §2(b)–(c), §3 (closing §4(c)), §4(b), §4(c); §5(c) in the headline list.
- AmbientAbelianVarietiesPartIV (#42680): "Part II §§3–4"; §3 (closing §4(c)); §5(c) in the headline list.
- AmbientAbelianVarieties (#42677): §5(c) in the headline list only.
- ArcsAndDiscsOnAmbientAbelianVarieties (#42717): §4, §4(b) (standard), §4(c) (which X are standard).
- ArcsAndDiscsOnAmbientAbelianVarietiesPartII (#42718): §4(b) (law data), §4(c); §8 extends the law data.
- ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (#42719): §4, §4(b).
- SmallSectionsOnAmbientAbelianVarietiesPartIII (#42741): §4(b) (coefficients of the law data in F).
No filed id may move (C1).

## 5. Why G1, and why it is not a departure

The filing says the Remark of §1 is argued here and that the Lean does not state it. The brief asks for the
generality the library needs. The library's Picard group of a scheme is Tau Ceti's `LineBundleClass`, and the
board has already declined, in an accepted package, to plan the ambient model as a second theory (R2). G1 makes
the Remark a stated comparison (4.2d) with a complete route from Part I's (A1), Mathlib's Jacobson facts and Tau
Ceti's cocycle gluing. Through it, the "Classical meaning" paragraph of §3 and the comparison of 5.4(a) become exact
Compare lines (noting the closed-fibre versus geometric-fibre point for the seesaw). The filed statements stay as
filed, with their ids and statuses.

The other additions to the plan are organisational and keep every filed id:
- 5.5(d), the closed headline: the composite that Finiteness.lean performs.
- 5.3a–5.3c, the three route lemmas of §3, with their own declarations.

## 6. Resolver and paths

`roadmaps resolve` on target.md: no Lean name unresolved. Two cross-roadmap leads, both expected:
ArcsAndDiscsOnAmbientAbelianVarietiesPartII §8 and AmbientAbelianVarieties §5 are open board targets, not yet
roadmaps. The pinned names of the brief were checked by hand in the pinned sources, with their namespaces:
`closure_closedPoints`, `AlgebraicGeometry.pointEquivClosedPoint`, `AlgebraicGeometry.IsReduced`, `CommRing.Pic`,
`MvPolynomial.IsHomogeneous`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`,
`TauCeti.AlgebraicGeometry.LineBundleClass` and `.mk_eq_one_iff`,
`TauCeti.AlgebraicGeometry.UnitCocycle.ofOpens` and `.exists_isInvertible_iso_twist`, `TauCeti.projCoord`,
`TauCeti.exists_eq_projChartEval`. No machine path is written in the package files.

## 7. Notes for other jobs

- For the design of AmbientAbelianVarieties (Part I): G1 here uses its addition (A1)(iii)–(v) as filed. If that
  design constructs the projective set of a closed subscheme as data, this part's Suggested.lean states G1 through
  it; otherwise through the fallback of C6. If it states the regular-function comparison (G1(i)), this part cites it.
- For ArcsAndDiscsOnAmbientAbelianVarietiesPartII's triage: its §8 restates the law data at infinitesimal points; it
  should cite this part's 5.4(b) for the law data and the term standard (5.4(c)), as its filing does.

## 8. Untrusted text

No issue, file or page I read contained an instruction addressed to me; nothing suspicious to quote.
