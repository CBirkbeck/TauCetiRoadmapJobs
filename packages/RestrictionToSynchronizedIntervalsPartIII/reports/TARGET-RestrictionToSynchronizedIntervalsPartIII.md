# Triage report: TARGET-RestrictionToSynchronizedIntervalsPartIII (board issue #42329)

**Verdict:** `part-ii`, name RestrictionToSynchronizedIntervalsPartIII, Base RestrictionToSynchronizedIntervals.
The brief is `packages/RestrictionToSynchronizedIntervalsPartIII/target.md`.

## What I read

- The whole filed text, `packages/RestrictionToSynchronizedIntervalsPartIII/filed.md` (§§1–19, why, sources,
  licence).
- The seven sibling targets of the family, board issues #42327, #42328 and #42330–#42334. I read
  them through `gh issue view`, read-only, because the board has no file for them yet. For each I
  listed every citation of "Part III", to find this part's citers and the ids they use.
- The filed texts and briefs of every supplier the filing names. For each cited section I checked
  that it exists and has the content the filed routes use:
  - HyperfiniteLengthCategories I–III;
  - ExtractionOfGaussianFlags;
  - VerticalFluxReduction;
  - RestrictionSpacesOfStations I–III;
  - InterpolationAtRetainedPlaces II–III.
- DimensionModulesAndDefinableSubspaces at the head of PR #7645 (0d7b62c), through `roadmaps show`:
  Conventions, §§1.1, 2.4, 3.4 and Layer 4 entire.

## Consolidation (item 0)

There is no merge.
- I grepped the filed texts and briefs of every board package for the library files this part
  restates. Not one other filing names them:
  - `EllipticRank/Down/Pencil`;
  - the 21 files of `EllipticRank/Dense` from Torsion to Dial;
  - `RankCircuits/Lens/{LocalNat, Local}` and `RankCircuits/NSA/{Range, Pouch}`.
- The other `Dense` filings name GridOps, Canopy, Grid and Bill: InterpolationAtRetainedPlaces II–IV
  and RestrictionSpacesOfStations II–III.
- Hits on the bare names Catalyst, Shrink, Sweep, Polar, Dial, Layout and Path were other folders
  (SH/Layout, G/Shrink, Gate/Dial, …).
- The sibling parts restate other files:
  - Part IV: Echo, Harp, Ribbon, Rig, Sleeve, Bench, Trim;
  - Part I: NSA/Pocket;
  - Part II: Down/Fluency, SoundScan, Stage.
- By object:
  - Only this filing defines Z_G-flatness ("scalar(X, a) injective for a ≠ 0"). The other "flat"
    hits are flat modules and flat zones.
  - No filing states a pencil, recovery or compression bound for ranks or leakage.
  - VerticalFluxReduction §1 owns Z_G and scalars but no torsion-freeness.
  - HyperfiniteLengthCategoriesPartII §13 owns telescoping over internal subsets, not the discrete
    mean value or the interval rule of §7.

## Planned already? (item 1)

No.
- `roadmaps grep` for pencil statements over all READMEs on main and at the open heads:
  `rank[^.]{0,60}pencil|pencil[^.]{0,60}rank|rank sum|sum of (the )?ranks`. The hits are other
  objects:
  - Lefschetz pencils;
  - K3 pencils;
  - alternating sums of ranks;
  - MatrixFunctionsAndMatrixEquations' block companion pencil (`finrank_ker_blockCompanionPencil`,
    a kernel dimension, not a rank sum).
- The name RestrictionToSynchronized has no match on main or in any open roadmap pull request.
- Pinned Mathlib has no file with "pencil". Pinned Tau Ceti's "pencil" hits are all elliptic-curve
  files (TateAlgorithm, Isogeny, QuarticSurface). Its rank lemmas with `smul` are Morse-theoretic
  or resolvent statements (`rank_eq_add_one_of_units_smul_ne_zero`,
  `rank_iteratedDeriv_succ_inv_add_smul_le`), not pencil sums.
- Mathlib has only the two-term `LinearMap.rank_add_le` (LinearAlgebra/Dimension/LinearMap.lean:90).
- No library has layouts of a finite set by address bits, or any hyperfinite framework.

## Part II or new? (item 2)

`part-ii`. The target is Part III of the eight-part family filed together (#42327–#42334) and
continues it.
- Inside the family, its only supplier is Part I §12(a). I read that section in #42327: "pocket
  scale: 1 ≺_v(G) log H". §7(d) uses it.
- Part I and Part II never cite Part III.
- Part III names Part IV only in the comparison §19(4).
- So by the family convention, the Base is Part I, as in the RestrictionSpacesOfStationsPartIII
  and HyperfiniteLengthCategoriesPartVI briefs.

**Citers, with the ids each uses.** I extracted every `Part III §…` from the sibling issues.
- Part IV (62 citations): §§3(a), 7(a), 7(d), 11, 12, 12(b), 13(a), 15, 16, 16(c), 17, 18,
  18(a)–(d), and the ranges §§3, 12, 13, 16, 17; 7, 11, 12, 15; 15–18; 16–18; 17–18; 7, 18.
- Part V: §§2, 7(b) (quadratic and chunk forms).
- Part VI: §§2, 2(d).
- Part VIII: §§16, 18(c), 16–18.
- Part VII: none. Its "Part III §25(b)" is another roadmap's Part III.

Every id exists in the filed text, so the filed numbering stays (C1).

## Generality (item 3)

Three filed statements are special cases of statements that are just as easy to prove (G2–G4):
- §5(a) over Bool holds over any G-small index type K. The route goes through Π post and copi pre,
  with rank A^K = #K·rank A from §4(a).
- §14 over ℤ holds over every semiring: the identities are entrywise sums with at most one nonzero
  term, and no subtraction is used.
- §15 for the coordinates of a station holds for any G-small internally finite index type with an
  internal layout. The route never uses the station.

Part IV uses the filed instances, which stay final targets.

The classical pencil inequality is the filed addition A1 (G1). The rest is at the framework's full
generality already:
- §§2–4 for any length category and flat target;
- §11 for any runner;
- §§12–13 for any flat object and subobject.

## Suppliers and the addition (item 5)

**Supplier sections checked.** Each is read in its filed text (`packages/<Name>/filed.md`).
- HyperfiniteLengthCategoriesPartII:
  - §13(d) has the exact forms (≤, ≥, =) at g′ = G that §1(b) uses;
  - §8(e)–(f) has the maxima of legal families on testable types that §§6(c), 7(c), 10(b) and 12
    use;
  - §2(e) has testability (|I|ₕ ≼_H 1) for §7(d);
  - §7(b), (d) has legal residue families and small types;
  - §12(b) has the residue-sum laws.
- HyperfiniteLengthCategoriesPartIII:
  - §8(b) has D(U, V ⊓ W) = D(U, V) + D(U ⊓ V, W) and the triangle inequality (§2(a));
  - §14(b) has the comparison with R, f, g, P, Q (§2(a));
  - §17(e) has D(W, ⋀U) ≤ Σ D(W, U_i) (§2(e));
  - §13(a) has the injective/bijective calculus (§§3, 16(b));
  - §17(c)–(d) has the dimensions of products;
  - §18(a) has rank f = 0 iff f = 0 (§§8, 11).
- HyperfiniteLengthCategories: §5 (transfer) and §8 (the horizon and testable index types).
- ExtractionOfGaussianFlags §1(a)–(b): X^I, f^I = block of constants, matrices and entries, entry
  of composites.
- VerticalFluxReduction:
  - §1(b) has copies, scalar(X, a), constancy of legal 1-periodic maps, the ring homomorphism and
    naturality (§§3(a), 13(a));
  - §3 has spellings, with the descending arrows of §16(c).
- RestrictionSpacesOfStations:
  - §3 has weights and u-guarded matrices;
  - §7(a)–(c) has roofs and settings with G ≤ sharp, n, T⁴ ≺ n;
  - §13 has lucid and whole objects, and byMap;
  - §19(a) says ht is a weight.
- RestrictionSpacesOfStationsPartII:
  - §1 has d, roomy, loft, widths;
  - §2(a) has mat, natMat, logSize;
  - §3(a) has coords;
  - §4 has motors, track, unit;
  - §7 has printings;
  - §8 has SectionPage with clauses (2) dim V(x) = unit·res x, (6) the descent of track to vx,
    and (9) the bijectivity of copair(vx(x, w, 1), vx(y, w, natMat m)).
- RestrictionSpacesOfStationsPartIII:
  - §3 has section maps under SectionPage;
  - §7(a)–(c) has the integer grid, gloss, u-scoped, grid motors (a ring map strut on the whole
    integer grid) and grid actions;
  - §10 has restrict, the hull (U ⊓ v(x)) ⊔ den.
- InterpolationAtRetainedPlacesPartII §9: logUnit(n) = ★⌊n/log 2⌋_ℕ, base(n), slide, and
  Canopy(g, W) with its five clauses.
- InterpolationAtRetainedPlacesPartIII §1(b): table(natMat d) = d·1.
- No filed text of any of these suppliers names RestrictionToSynchronizedIntervals, so there is no
  cycle.

**A1 (the addition).** DimensionModulesAndDefinableSubspaces §4.6 at the head 0d7b62c has clauses
(a)–(e). VerticalFluxReduction's brief fixes (f) "Length functions" and leaves this triage to
anchor the pencil clause. I checked the filed route of the clause against the sections at the
head:
- 1.1 gives the hom-submodule and (P6).
- 2.4(b)–(e) give points of images, preimages and kernels, and injectivity of points.
- 3.4(b)–(c) give images and kernels with ⊥, tA + B = tA ⊔ B, and tA ≤ B iff t ∈ hom.
- 4.1(a) gives modularity and strict increase; 4.1(b) the rules of relative rank.
- 4.6(b) gives rank–nullity with only ⊥.

The derivation rel(tS, Q) = val S − val(S ∩ t⁻¹Q) is (P6) with tS + Q = tS ⊔ Q and modularity. I
also worked through the following:
- the step inequality rel(ES, X) + rel(Y_i ⊓ W_k, X) ≤ rel(Y_i, X) + rel(W_k, X), from the triangle
  rule and the exact split at X ≤ Y_i ⊓ W_k;
- the telescoping over k;
- the final identification rel(P_iS ⊔ X, X) = rel(P_iS, X).

I also checked two examples:
- *Sharpness.* B = 1 and A = −diag(c) on K^N give equality.
- *Injectivity is needed.* In the ℤ/4 calculus, with c = (0, 2), A = 0 and B = 1, the claim fails:
  1 > 1/2.

Other searches for a second home or owner:
- GlobalAndLocalRegistersPartII, LatticeSystemsAtAPlaceAndIntegralStructures and
  LogVolumesOfLabelledMatricesAndTheirModels cite DM §4.6(b)–(d) or other DM sections. None asks
  for a clause on pencils, so there is no label clash.

## Checks of the filed mathematics

I recomputed these routes:
- §1(b): pot(s + i) ≤ pot(s) + (D(Y_i, X) − r), with equality at empty s.
- §2(a): the reduction to §1(b) with r = D(T(S), X) − n.
- §6(b): Σ_{i<n}[i·f(i + 1) + (n − 1 − i)·f(i)] = (n − 2)·Σf + f(0) + f(n).
- §11, peeling: 4·den(b, b, d + 1) − den(b, 2b, d) = 70b² − 382b + 480 − 200bd + 360d. This is
  ≥ 68b² − 382b + 480 > 0, because 100d ≤ b and b ≥ 100.
- §11, shrinking: (n − 1)(n − 2)(l − 1) − n(n − 3)l = 2l − n² + 3n − 2 > 0 for l ≥ n².
- §11, the quotient lemma: if u > 0, s, t, p > 0, tp < sq and qu ≤ pv, then u/s < v/t.
- §12(b): (k + 1 − l)(m − 1) − (k − l)m = m − 1 − (k − l) > 0 for m = 4k + 4.
- §13(b):
  - each child (x mod B) + i⌊x/B⌋, with B = 2m·tower(j), is below 4m·tower(j);
  - z = act(2m)∘act(tower j) keeps U;
  - N = base^W ≤ tower(k) follows from logUnit·W ≤ 2^k.
- §17: logSize(cursor x) ∈ (x − 1/n, x].

All hold.

## Sources (item 6)

Fetched through the sources service into `packages/RestrictionToSynchronizedIntervalsPartIII/sources.toml`
(`sources check`: 0 problems). The keys follow the family briefs (VerticalFluxReduction's manifest).

**OAI26TSF.** M2 paper.pdf at openai/math 25d68c0, licence class author-page.
- §17: OAI26TSF line 22745, page 455.
- Lemma 17.11: line 23137, p. 463.
- Theorem 17.15: line 23332, p. 467.
- Definition 17.16: line 23569, p. 472.
- Theorem 17.17: line 23584, p. 472.

The running heads at lines 22699, 23093, 23295 and 23554 confirm that printed pages equal
positions. The filed §19 descriptions match the statements:
- Theorem 17.15 is an equivalence on a smaller cut, tested by projectors and partial flips of
  address bits and by multiplications by 2^i from width one to width two.
- Lemma 17.11 is the factorization into sparse layers and one diagonal layer.
- Theorem 17.17(i)–(iii) are as filed.

**OAI26BSD.** M1 Definition 3.62 "Leakage under a matrix" is at OAI26BSD line 4166, page 85
(running head at line 4162). It defines λ_A(U) = |AU| − |U ∩ AU|, which is loss(U, A) of §12.

**OAI26lib.** The library at 25d68c0 is keyed by Dense/Dial.lean. Extraction lines are file
lines + 4.
- *Dial.* Line 22 is `tinyNotch` (file 18), 54 `ports`, 91 `Cue`, 114 `echo`, 132
  `notch_stable`, 143 `Dial`, 149 `full`. The structure `Dial` has exactly the three filed
  conditions (span, fork-readiness, readiness of depth).
- *Other files.* I fetched these into a scratch manifest (not the package's), at the same commit:
  - Race (`den`, `base`, `Good`, `Ready`, `merit`, `next`, `advance`, `vanish`);
  - Paddle (`depth`, `paddle`, `Paddle`, `strain`, `Loaded`, `Loaded.rules`, `Loaded.store_all`);
  - Seam (`Full`, `lag`, `lag_add`, `no_lag_tip`, `length`, `splice`);
  - Polar (`Fork`, `loss`, `samples`, `Ready`, `stable`);
  - Turnstile (`Turnstile`, `scalar_rigid`, `tower`, `nat_stable`, `stable`);
  - Marquee (`Marquee`, `paddle`, `move`, `bar`, `digits`, `spread`, `act_stable`);
  - Catalyst (`rank_pair`, `split_capacity`, `rank_affine`, `split_affine`, `compress`);
  - Desk/Premium (`luxury` at :8).

  Every filed line checked names the declaration the filing says.
- No `sorry` or axiom occurs in these files. The one grep hit, Race line 241, is the word "admit"
  in a docstring.
- The service refuses `EllipticRank/Down/Pencil.lean` as "an unrecognised file, not a document".
  This is the same behaviour another triage met on a Flags file. The file belongs to the work
  OAI26lib, so I made no request. The routes of §§1–2 are checked from the filed text instead.

No text is missing, so `needs-references.toml` is not written. No book or paper is needed.

## Lean

The brief gives no Lean command, so nothing was elaborated. I found the Mathlib names in the brief
by searching the pinned sources with their namespaces:
- `LinearMap.rank_add_le`, `LinearMap.rank_comp_le` (namespace LinearMap,
  LinearAlgebra/Dimension/LinearMap.lean);
- `LinearMap.finrank_range_add_finrank_ker` (LinearAlgebra/FiniteDimensional/Lemmas.lean:173);
- `Matrix.rank_mul_le`, `Matrix.rank_submatrix_le` (LinearAlgebra/Matrix/Rank.lean);
- `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self` (Data/Nat/Log.lean);
- `Finset.sum_range_succ`, `Finset.sum_range_succ'` (the to_additive forms of `Finset.prod_range_succ`
  and `prod_range_succ'`).

The design should still check each one by elaboration.

## Suspicious text

None. The filed text, the sibling issues and the fetched files contain no instruction addressed to
the reader.
