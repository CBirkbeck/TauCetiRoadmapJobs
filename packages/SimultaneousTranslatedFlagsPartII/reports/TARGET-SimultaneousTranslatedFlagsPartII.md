# Triage report: TARGET-SimultaneousTranslatedFlagsPartII (board issue #46360)

**Verdict:** `part-ii`, name SimultaneousTranslatedFlagsPartII, base SimultaneousTranslatedFlags
(Part I, target #46270, triaged `design`). The brief is `packages/SimultaneousTranslatedFlagsPartII/target.md`.

## 1. What I read

- The whole filed text (`packages/SimultaneousTranslatedFlagsPartII/filed.md`): §§1–11, "Why it
  matters", "Known sources" and the licence field.
- The open board issues, in one read-only `gh issue list` (1132 open issues; 260 of them are
  `[Target]` or `[Design]` issues, saved in scratch). I also read every target and design file
  under `packages/`.
- Part I's brief and report (`packages/SimultaneousTranslatedFlags/`) and its filed text. From the
  filed text I read the cited clauses §§5(a), (b), (f), 7(a)–(g), 10, 11, 12.
- The suppliers, at their current texts:
  - RestrictionToSynchronizedIntervalsPartII: the package README on board main, 1.1–1.5, 2.6, 2.7,
    3.8.
  - HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII: the design READMEs, with
    their numbering conventions, 2.4, 3.6, 3.7, 4.12, 1.2 and 5.14.
  - The briefs of GeometryOfPositiveForms (with its filed §§8–9), EllipticCurveEnvironmentsPartVI,
    EllipticCurveEnvironmentsPartVII (with its filed §4), IndexBoundsOnSubquotientsPartII and
    SimultaneousVerticalRestriction.
  - Two open PRs through `roadmaps show`: EllipticCurveEnvironments at #9292 (1.1, 1.2, 1.3, 4.13)
    and RestrictionSpacesOfStations at #9131 (1.5).
  - ClassicalArithmeticCompletion §7.5 on main.
- The merge order. The board checkout and origin/main are identical, 664 lines.
- The sources, at commit 25d68c0, through the sources service:
  - M1 (OAI26BSD);
  - all ten restated Lean files. OAI26lib is keyed by Harp/Play.lean. The other nine were fetched
    without `--manifest`, so `sources.toml` has two keys only.

## 2. Consolidation (step 0) and duplication (step 1)

**Board.** I compared by object, not by name. The objects were:
- the internal lists of frames with permutations and integral changes, and slot, column and row
  scales with their rates;
- block triangular matrices on Marker ⊔ Bit, and the Gram remainder c·BᵀB + RRᵀ = AᵀA;
- weighted integer vectors and rounding, and evaluation maps from the registry to G_d;
- the shift-action matrices of functions on Tile × Registry and their invertibility, and dyadic
  notes.

What I found:
- *Restated files.* A grep of the 260 issue bodies for the ten files (Freeze/Frames, Igneous/Rate,
  Marker/Plumb, Harp/{Frame, Stencil, Rod, Harp, Note, Play, Sample}) finds them only in
  "support, not restated" lists:
  - Igneous/Rate: STF III #46405 and FSOG III #46995;
  - Marker/Plumb: FSOG I #46661;
  - Harp/Rod: FSOG IV #47125;
  - Harp/Harp: FSOG VI #47367;
  - Harp/Note: PRS II #47506 ("Harp/Note.lean (SimultaneousTranslatedFlagsPartII §9)");
  - Harp/Play and Harp/Sample: PRS III #47658.

  Nobody else restates them.
- *The family's other parts* (STF III–VI) each say they are Part N, and they cite this part. They
  are consumers.
- *GeometryOfPositiveForms §9(c)* (filed §§8–9 read) is the general theorem for every nonempty finite
  n. Filed §2 here is its transfer at d = |Marker| to the internal rack. That transfer brings the
  internal size comparisons of (a)–(d) and the extension (f) to all tiles, which GPF does not state.
  So this is a supplier relation, not an overlap.
- *RestrictionToSynchronizedIntervalsPartII 2.6(a)* states [a, b; 0, c] over any ring. Filed §4(b)
  transfers it and adds the norm and closeness statements (c)–(e).
- *EllipticCurveEnvironmentsPartVII 4.4(a)–(d)*: the filed §4 of that part was read. Filed §8 here
  is an application, at a specific action and bicharacter.
- *FrobeniusShearsOnGrids I* realizes changes by moves (Marker/Move and others) and cites §§2, 4
  here.

**Main and open PRs** (`roadmaps grep --readme-only`, fixed strings unless noted):
- "isUnit_circulant_iff", "posSemidef_opNorm_smul_gram_sub_gram", "conjTranspose_mul_self_eq_gram"
  and "SimultaneousTranslatedFlagsPartII" give no match.
- "Gram factor" hits KernelsAndSpectralMethods, LovaszThetaFunction and StandardDistributions, which
  use Gram factorisations of PSD matrices. None of them states the remainder.
- "group matri" (regex, excluding "subgroup matri"), "group determinant" and "circulant" give:
  - ClassicalArithmeticCompletion §7.5, Dedekind's factorisation of the group determinant (main);
  - PositiveDefiniteSequencesAndToeplitzForms 2.1, positive definite group matrices over ℂ (main);
  - FastAndNonequispacedFourierTransforms 1.3, circulants over ZMod N (main);
  - SamplingAndDiscreteFourierAnalysis 2.2, det(circulant v) = ∏ v̂(k), with invertibility for
    ZMod N over ℂ (main).

  None of them has the shift-action matrix of a perfect bicharacter over a general field, or
  invertibility for a general finite abelian group. They are comparisons for G1.

**Libraries** (pinned sources, by grep; this job's brief names no Lean command, so nothing was
elaborated):
- Mathlib:
  - `Matrix.fromBlocks_multiply` (Data/Matrix/Block.lean) and `Matrix.invOf_fromBlocks_zero₂₁_eq`
    (LinearAlgebra/Matrix/SchurComplement.lean);
  - `Matrix.gram` and `Matrix.posSemidef_opNorm_smul_gram_sub_gram` (Analysis/InnerProductSpace/GramMatrix.lean,
    over `RCLike`, for a continuous linear map);
  - `Matrix.posSemidef_iff_dotProduct_mulVec` (LinearAlgebra/Matrix/PosDef.lean) and
    `Matrix.nonneg_iff_posSemidef` (Analysis/Matrix/Order.lean);
  - `CStarAlgebra.nonneg_iff_eq_mul_star_self` (Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Basic.lean);
  - `Int.floor_le` (Algebra/Order/Floor/Defs.lean) and `Int.fract_lt_one` (Algebra/Order/Floor/Ring.lean);
  - `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean);
  - `Pi.isUnit_iff` (Algebra/Group/Pi/Units.lean) and `IsUnit.map` (Algebra/Group/Units/Hom.lean);
  - `Matrix.mulVec_injective_iff_isUnit` (LinearAlgebra/Matrix/NonsingularInverse.lean) and
    `Matrix.circulant` (LinearAlgebra/Matrix/Circulant.lean).

  Every Mathlib name of the filed Source lines exists.
- Tau Ceti:
  - `Matrix.posSemidef_iff_eq_conjTranspose_mul_self` and `Matrix.conjTranspose_mul_self_eq_gram`
    (Analysis/Matrix/GramFactorization.lean);
  - `AddChar.fourierTransform` (Analysis/Fourier/FiniteAbelian/ModuleDual.lean);
  - `TauCeti.isUnit_circulant_iff` (Analysis/Fourier/ZMod/Matrix.lean; ZMod N, ℂ, an iff);
  - `TauCeti.Matrix.of_div_mulVec_monoidHom` and `TauCeti.Matrix.sum_mul_dvd_det_of_div`
    (LinearAlgebra/Matrix/GroupMatrix.lean).

  Every Tau Ceti name of the filed Source lines exists.
- Neither library has the Gram remainder (a statement c·BᵀB + RRᵀ = AᵀA with ‖R‖ ≤ ‖A‖). Neither has
  invertibility of group matrices beyond the cyclic complex case. Nothing internal exists in either.

**Conclusion.** No owner of the target: not `duplicate`, not `merge-into`.

## 3. Part II (step 2)

The filing is Part II of SimultaneousTranslatedFlags. It cites Part I as its own earlier part
("Part I is the entry SimultaneousTranslatedFlags") and uses the following ids of it:
- 2.10(a)–(c): norms;
- 2.11(b)–(d): moderate elements, closeness and the entrywise criteria;
- 2.12(a), (b): arrays;
- 1.5(a), (b), (f): tests, two-way bounds and basic tests;
- 1.7(a), (e), (g): the shifted ζ-value and the two-way bound of the basic tests.

Part I's last layer is norms, heights and clearing on internal arrays, and this part opens with
frames and the matrices on them, in the same direction. Part I's brief names it a consumer and asks
for `part-ii`.

## 4. The filed mathematics, checked

Each route was checked step by step against the supplier texts above and against the Lean.
- *§2.*
  - (a): J^10001 = Q_200^10001 < Q_500 ≤ m. Then the second clause of RTSI II 1.2(a) at x = J^10001,
    y = m gives 1 ≺_(expJ(10000)) exp(m).
  - (c): 256^(−m) ≤ e^(−2m) as e² < 16. Then m(1 + ϱ²) ≤ 2·Q_501³ ≤ exp(m), since log Q_501 ≺ Q_0
    (HLC II 5.14(b)) and Q_0 ≤ m. So tol_m ≤ P⁻¹.
  - (d): 5P⁻² ≤ P⁻¹ as P ≥ e² > 5.
  - (f): off good_a, ‖c(1)‖ₕ = √m ≤ m.

  The Lean agrees: frame_volume, frameClose and frameU_bounds are at OAI26lib lines 134, 160 and 174
  of Freeze/Frames; the private ferr_bound and fslack_bound are at lines 109 and 127.
- *§3.*
  - (a): v(s) ∈ [0, 2W + 1]. So W ≤ (5W − 1 − noiseCut)/2 ≤ slotLog ≤ 7W/2. The two comparisons come
    from the third clause of RTSI II 1.2(a), with log expU(i) = U^(i+1).
  - (c): for h false, ≺ is read at base max(g, 2) (RTSI II 1.2, route of (a)).
  - (f): side·cut = master gives unitRate = visibleRate/side².
- *§4.*
  - (d): ‖bitPlumb⁻¹‖ₕ ≤ Q_501·expU(1022)⁻¹, which is tiny at gS because 1 ≺_(Q_i) expU(j) (RTSI II
    1.2(b)).
  - (e): the entry formula holds block by block, since colScale = 1 on markers.
- *§5.*
  - (a): M = AᵀA − cBᵀB = (1 − c‖T‖_op²)AᵀA + c(‖T‖_op²AᵀA − BᵀB) ⪰ 0, and traces give
    ‖R‖² = ‖A‖² − c‖B‖².
  - The Lean's gram_sub (OAI26lib line 27 of Harp/Frame) proves positive semidefiniteness by the
    quadratic-form criterion, with |Mx| ≤ ‖M‖_F|x|. It factors by `CStarAlgebra.nonneg_iff_eq_mul_star_self`,
    as the filed route says.
  - The hypothesis is used only through ‖T‖_op ≤ ‖T‖_F, which is the basis of G2.
  - (c): exists_reserve (line 70) applies gram_sub at B = 1 with hedge·‖brace(b)⁻¹‖ₕ² ≤ 1.
- *§6.*
  - (a): |(⌊y⌋ − y)/(S·colScale)| < 1/S, as colScale ≥ 1.
  - (c): rate = depthRate·boost·exp(t)·δ²/master. The lower bound needs expU(4095)·S² ≤ master: each
    factor is at most expJ(6), and 1 ≺_(expJ(6)) master (RTSI II 1.3(c)).
  - (d): |z| ≤ S³.
- *§7.* rod(a, axis(i)) = peg(a, i) because z(b) = single_i(1).
- *§8.*
  - (a): bilinearity, with pitch = bow^Axis (ECE 1.2, B^I).
  - (c): ECE VII's filed §4(d), at G = Registry with pitch, H = G_d with the bow, π = ev_v(b, ·),
    f(y) = strike(v, y)(b) and c = 1. Its hypothesis ψ(π(x), z) = χ(x, f(z)) is (a). π may depend
    on the colour of the row index, because mat(u)_(ij) depends only on u(colour i, ·).
  - #G_d = d² (ECE 1.1(b)) gives the normalisation of kern_bow.
- *§9.*
  - (a): `exists_nat_pow_near` at x = β·Q_1200 ≥ 1 and y = 2 gives 2ⁿ ≤ x < 2^(n+1). Then e = n + 1
    gives x < 2^e ≤ 2x.
  - Also 2x < pencilWidth, since 2·Q_1200 < Q_10000000^(3/2). So len ≤ Qbits_1000000000 ≤
    2·log Q_1000000000 ≺ Q_0.
- *§10.*
  - (c): play(u)play(u⁻¹) = play(uu⁻¹) = play(1) = 1, and full_of_inv turns a two-sided inverse into
    Full (Mathlib `Matrix.mulVec_injective_iff_isUnit`). See Ringing.full at OAI26lib line 97 of
    Harp/Play, and the private full_of_inv at line 89.
  - (d): Δ(P) ≠ 0 follows from the third statement of Part I 1.7(e), |Δ(P)|_ι ≥ 1, which does not
    take the class. The class form, Part I 1.7(c), is avoided, as filed.
  - (f): a clone keeps Full (SVR 1.3).

No filed statement is false as written.

**Filed §11 against M1** (OAI26BSD):
- Theorem 4.63 is at line 9831. Clauses (1), (2) and (3) are at lines 9833–9838, 9839–9842 and
  9843–9849. The filed items (2), (1) and (3) match them.
- The hypotheses "m sufficiently large, 0 ≤ r < m, m^C ≤ H ≤ exp(√m)" are at lines 9826–9829. The
  remark that m and H are local to the subsection is at line 9824; that is the filed "m is local".
- Section 4.4.1 is at lines 6298–6311. There: the multiplier is nonzero on the spectrum and a unit at
  each test place, and nonsingular on every branch by Fourier inversion. Row ℓ¹-norm ≤ 1,
  denominator dividing M^(2·r_alg), and the residue cost bound r_alg·(j/B)²/η. All match item (4).
- Definition 4.3 is at lines 5877–5889: basic tests X(l·p ± b) − X(2b), smaller tests with a smaller
  dyadic integer, and the formal test. This matches item (5).

The comparison is accurate.

**Printed pages** (running heads read):
- p. 119 (line 5864), with Definition 4.3;
- p. 125 (line 6155), with Theorem 4.16 at line 6190;
- p. 128 (line 6292), with Section 4.4.1;
- p. 198 (line 9810), with Theorem 4.63.

Printed numbers equal the page positions.

## 5. The formal library, checked

- Commit 25d68c0. The ten restated files contain no `sorry` and no `axiom`.
- A script checked every filed `name :N` locator against the extraction (extraction line = file
  line + 4). All 181 named declarations sit at the stated line or within two lines of it.
- Nine apparent misses are descriptive words, and each points at the right block:
  - "frameU :55–59 and :72–76", which covers framePerm, frameGood and frameU;
  - "its laws and entries :37–63" and "its entries :119–132";
  - "the pointwise operations :62–66";
  - "the finiteness :67" (instance HFinite NoteTag);
  - "the powers :18–21";
  - "nonemptiness :43" (instance Nonempty (Pick E));
  - "its laws :21–40" (the Ringing laws).
- Private declarations: Freeze/Frames hasFrame, frame_spec, ShiftOk, exists_shift, shift_ok, ferr,
  fslack, ferr_bound and fslack_bound; Harp/Play full_of_inv. The brief says to mark them (C6).

## 6. Suppliers, at the ids of their current texts

The brief's table gives every translation. Checked at the sources:
- **Part I** (brief and filed text):
  - 1.5(a) is a test, with read ≠ 0; 1.5(b) is two-way bounded; 1.5(f) is the basic tests;
  - 1.7(a) is δ (renamed Δ by Part I's C3); 1.7(e) is the headline with the class-free third
    statement; 1.7(g) is the basic tests, two-way bounded;
  - 2.10(a)–(c) are the norms, with |Ax| ≤ ‖A‖|x| and ‖1‖ₕ = √|I|ₕ;
  - 2.11(b)–(d) are moderate elements, closeness and the entrywise criteria;
  - 2.12(a), (b) are the K_k- and G_n-valued arrays.
- **GeometryOfPositiveForms** (brief C1, filed ids frozen):
  - §8 has ε = 256^(−d);
  - §9(b) has radius, bins, length, tol and "bounded";
  - §9(c) is the theorem, with |Y| ≥ (1 − 5ε)L, the two lines and no bound on a;
  - §9(d) is the comparison with Theorem 4.63.
- **RestrictionToSynchronizedIntervalsPartII** (package README; numbering: section n = k.n):
  - 1.1(a), (b): G_n, HMatrix, HGL;
  - 1.2: all the named sizes of filed §1, with (a) the three exponential-gap clauses, (b) log expU
    and the gaps, (d) "expU(1024) below the horizon";
  - 1.3(b): |Col|ₕ < Q_501, positive counts;
  - 1.3(c), (d): job(E), master, step, cut and side, with side·cut = master and 1 ≺_master expJ(8);
  - 1.3(e): radius, bins, length, tileCount and frameRadius ≤ Q_501;
  - 1.4(a), (b), (d): Registry, Pod, Cell;
  - 2.6(a): block triangular;
  - 2.7(d): actors, strokes and actorShift, with Actor(E) testable;
  - 3.8(a): field(E).
- **HyperfiniteLengthCategories** (design; §n = k.n): 2.4 has αˢ (its §4; the filing omits it, C2),
  2.5 is transfer, 3.6(c) internal finiteness, 3.7(a) powers, 3.7(d) index data and internal
  vectors, and 4.12(a) packing.
- **HyperfiniteLengthCategoriesPartII** (design; §14 = 5.14): 1.1 and 1.2(c), (d) are moderate and
  tiny; 5.14(b) is Qbits_i and Q_i; 5.14(c) is QS_i, with v(QS_i) equivalent to Q_i; 5.14(f) is
  internal permutations.
- **EllipticCurveEnvironments (#9292):**
  - 1.1(b): #G_n = n²;
  - 1.2: bicharacters, perfect, B^I, orthogonality;
  - 4.12 and 4.13(c): environments, jobs, K = S_k and ι.
- **EllipticCurveEnvironmentsPartVI** (brief C1: §n = n.n): 1.1(b) is the reserve divisor and
  3.3(a) the perfect bow with ι∘bow = χ_d. That brief's consumer list names this part for both.
- **EllipticCurveEnvironmentsPartVII** (brief C1: §4 = 4.4; filed §4 read):
  - (a) spectra; (b) kern, inversion, shift, characters and convolution, plus the
    `AddChar.fourierTransform` identification that its C5 commits for this part;
  - (c) shift actions: the row formula, the mode, colour and character formulas, and mat as a
    K-algebra hom on finite L;
  - (d) the change of group; (e) the board order.
- **IndexBoundsOnSubquotientsPartII** (brief C1/C7): 4.13 is pm(f), entry 1 at (f(j), j). The filed
  play(hum(x))_(a,a′) = [a = actorShift(x)(a′)] is pm(actorShift x) in that convention.
- **SimultaneousVerticalRestriction** (brief C1: §k = L.k): 1.3 covers clones with the preservation
  of Full, and 1.5 covers awaken_E, a clone. That brief's consumer list has this part with exactly
  "§§3(c)(v), 5 (Definition (1)), 5(a)".
- **RestrictionSpacesOfStations (#9131):** 1.5(a) has internal station fields, mat(I, J), scalar
  matrices and Full(A) (injective x ↦ Ax).
- **ClassicalArithmeticCompletion §7.5** (main): the group determinant over a field with a full set
  of characters. **SamplingAndDiscreteFourierAnalysis §2.2** (main): the cyclic case over ℂ. Both
  are comparisons.

**Merge order.**
- In ORDER: ECE 93, HLC II 528, HLC 530, RSS 625 and RTSI II 656.
- Not in ORDER: Part I, GPF, ECE VI, ECE VII, IBOS II and SVR I.
- No supplier cites this roadmap as a supplier, so there is no cycle.

## 7. Consumers (census of the issue bodies)

I grepped the 260 bodies for "SimultaneousTranslatedFlagsPartII" and "STF II". In STF III–VI, whose
own numbering calls the earlier parts "Part I/II", I also grepped "Part II §". A script collected
the § lists. Fourteen targets cite this part:
- STF III–VI;
- FrobeniusShearsOnGrids I, III, IV, V and VI;
- SmoothedRampStates II and III;
- PresentationsOfRampStates I, II and III.

The brief lists the ids of each. Together they cite every filed section §1–§11, which is why the
filed numbering is binding (C1).

The board packages directory names this part only in the briefs of Part I, GPF, ECE VI, ECE VII and
SVR I, each time as a consumer. The PIF III and TGTM III hits are about "…PartIII". IBOS II's brief
says that its §13 has no filed consumer; this part is one.

## 8. Generality (step 3)

- **G1.** Filed 2.10(c) is invertibility of play(u) for nowhere-zero u at the internal actor action.
  - Its finite-level content holds for every shift action of a finite abelian group with a perfect
    bicharacter into any field of characteristic 0, by ECE VII 4.4(c) alone.
  - The converse holds for free actions. A counterexample with a trivial action of (ℤ/2)² shows
    that freeness is needed.
  - For the regular action, this gives the invertibility criterion for group matrices. It
    generalizes Tau Ceti `TauCeti.isUnit_circulant_iff` and SamplingAndDiscreteFourierAnalysis 2.2
    (ZMod N, ℂ) to every finite abelian group with a perfect bicharacter, over every field of
    characteristic 0.
  - It also sits naturally beside ECE VII 4.4(c). It is kept here because that part has no design
    and the filing adds nothing to other roadmaps.
- **G2.** Filed 1.5(a) is real, with a Frobenius-norm hypothesis.
  - The route uses only ‖BA⁻¹‖_op ≤ ‖BA⁻¹‖_F, and the libraries it uses (Mathlib's Gram inequality,
    Tau Ceti's Gram factorisation) are stated over `RCLike`.
  - So the statement holds over ℝ and ℂ, with conjugate transposes and the weaker operator-norm
    hypothesis.
- The filed forms stay final targets. The other filed statements are internal applications at the
  collection's sizes. Their general forms are GPF §9(c), RTSI II 2.6 and ECE VII 4.4, all owned
  elsewhere.

## 9. Sources (step 6)

- `sources.toml` has OAI26BSD (paper.pdf) and OAI26lib (keyed by Harp/Play.lean). Both are
  author-page and certified, and `sources check` reports 0 problems. These are the same keys as in
  Part I's manifest.
- The service's manifest entries lacked authors, title, year, venue and version_note. I added these
  by hand, following Part I's manifest.
- No text was missing, and no `needs-references.toml` was written.

## 10. Untrusted text

Nothing in the filed text, the issue bodies or the fetched files asked for an action outside this
job.
