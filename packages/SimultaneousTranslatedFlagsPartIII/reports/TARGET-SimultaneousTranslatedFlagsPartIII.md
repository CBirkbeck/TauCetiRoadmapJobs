# Triage report: TARGET-SimultaneousTranslatedFlagsPartIII (board issue #46405)

**Verdict:** `part-ii`, name SimultaneousTranslatedFlagsPartIII, base SimultaneousTranslatedFlags
(Part I, target #46270, triaged `design`). The brief is `packages/SimultaneousTranslatedFlagsPartIII/target.md`.

## 1. What I read

- The whole filed text (`packages/SimultaneousTranslatedFlagsPartIII/filed.md`): §§1–10, "Why it
  matters", "Known sources" and the licence field.
- The open board issues, in one read-only `gh issue list` (1129 open issues; 260 of them are
  `[Target]` or `[Design]` issues, read in full in scratch).
- The family's briefs and reports: Part I (`packages/SimultaneousTranslatedFlags/`) and Part II
  (`packages/SimultaneousTranslatedFlagsPartII/`), with their filed texts; from them I read the cited
  clauses Part I §§12–14 and Part II §3.
- The suppliers, at their current texts:
  - EllipticCurveEnvironments at #9292 (`roadmaps show`): 1.1, 4.12, 4.13 and the Conventions bullet
    *Choices as data*;
  - EllipticCurveEnvironmentsPartIII: the accepted design README, 2.5 and 2.7;
  - EllipticCurveEnvironmentsPartVI: brief, report and filed §§1, 3(a)–(d);
  - EllipticCurveEnvironmentsPartVII: brief and filed §4(a)–(c);
  - LocalDifferentsThroughEmbeddings at #9539: 3.5, 3.7 (and its `Suggested.lean`);
  - RestrictionSpacesOfStations at #9131: 1.1, 1.2, 1.5 (and its `Suggested.lean`);
  - IndexBoundsOnSubquotientsPartII and SimultaneousVerticalRestriction: briefs, and SVR's filed §§1–2;
  - RestrictionToSynchronizedIntervalsPartII: the package README, 1.1–1.4, 3.8;
  - HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII: the design READMEs, 2.4, 2.5,
    3.6, 3.7, 1.1 and 5.14.
- The merge order. The board checkout's ORDER.txt has 664 lines.
- The sources, at commit 25d68c0, through the sources service: M1 (OAI26BSD) and the eleven Lean files
  Freeze/{Purge, Ward, HWard, SpectrumWard, Price, Label, Console, Watch, Bill, Thin, Keys}. OAI26lib
  is keyed by Freeze/Bill.lean in `sources.toml`; the other ten were fetched into a scratch manifest,
  so the package manifest has two keys only.

## 2. Consolidation (step 0) and duplication (step 1)

**Board.** I compared by object, not by name. The objects were: the clearing integer of a base and
stamps of every level at a job; the clearing of the matrices of a spectrum; greatest powers below a
target and the resolutions of a level; labels of translation from a C-dense Euclidean map and the
heights of their integer combinations; the board of the master job with its characters, gate products
and matrices; functions stamped at r and tickets; one common denominator for block-diagonal families;
the subsemiring of thin functions.

What I found:
- *Restated files.* A grep of the 260 issue bodies for the ten files finds them, outside this filing,
  only in "support, not restated" lists:
  - Freeze/Bill, Console, Watch, Thin (and Keys): STF IV #46449, which restates Freeze/{Torch, Safe,
    Cooled, Wind, Plain, Swell};
  - Freeze/SpectrumWard and HWard: PRS III #47658; SpectrumWard also PIF VI #46660 ("located for the
    routes");
  - Freeze/Label: FSOG V #47241 ("Freeze/Label.lean (SimultaneousTranslatedFlagsPartIII)") and CSH II
    #47029;
  - Freeze/Price: FSOG VI #47367 ("the factor ℓ̂ of (10.7)").

  Freeze/Keys is restated by EllipticCurveEnvironmentsPartVII (its brief: 4.4(e), "Freeze/Keys.lean,
  `Button` to `mulVec_chip`"). That brief's Boundaries also say that other Freeze files are restated
  by SimultaneousTranslatedFlagsPartIII–IV and FrobeniusShearsOnGridsPartIV. Nobody else restates the
  ten files.
- *The shared definition.* EllipticCurveEnvironmentsPartVI's brief (G3, new clause 1.1(g)) plans
  post_n(t) = arch t + n·reserve and stamps of level n and price t with their laws, and says "Its
  triage should cite this clause instead of defining them again". Its report (consolidation) calls
  this "one definition generalised, not a theory planned twice". I agree, and the brief's C3 makes
  this part cite 1.1(g). The clearing integer D_n, the clearing of spectra and everything else here
  are not in ECE VI.
- *The family's other parts* (STF IV–VI) each say they are Part N, and they cite this part. They are
  consumers.
- *PointInsertionForFlagsPartVI* (#46660) states a price bound rowPrice(mat(u)) ≤ deg A + adelicCost K
  + 2·log q for a divisor A ≥ 0 covering every u(x). Its route builds c ≠ 0 from the adelic cost and
  applies §3(c) (second clause) and §3(a) here to β = q·c. That is a consumer, and the lemma G1 of the
  brief is the common general form of its route and of §3(d).
- *PressureLawsAndTaggedPacketsPartXI* (#8338) has "postage" and "stamp" for other objects (cold
  costs of tests); ECE VI's brief already lists the homonym.

**Main and open PRs** (`roadmaps grep -i --fixed --readme-only`):
- "stamp of level", "SimultaneousTranslatedFlagsPartIII", "thin function", "label cost",
  "pencilWidth", "board function", "post_n", "nowhere-zero thin" and "Nat.findGreatest_spec": no match.
- "postage": only PressureLawsAndTaggedPacketsPartXI (#8338), another object.
- "clearing integer": only HeegnerPointEulerSystems (main), integral divisors of a modular quotient,
  another object.
- "findGreatest", "common denominator", "Spectrum": hits only in old multi-roadmap PRs (#2772, #3027,
  #6810) and in operator-spectrum roadmaps (#257–#260), unrelated.

**Libraries** (pinned sources, by grep; this job's brief names no Lean command, so nothing was
elaborated). Every Mathlib and Tau Ceti name of the filed Needs lines exists:
- Mathlib: `Finset.induction_on`, `Real.log_pow`, `Real.exp_add`, `Real.log_mul`, `Padic.norm_p`,
  `Padic.norm_natCast_eq_one_iff` (NumberTheory/Padics/PadicNumbers.lean); `NumberField.house_eq_sup'`
  (NumberTheory/NumberField/House.lean); `Nat.findGreatest_spec`, `Nat.findGreatest_le`,
  `Nat.le_findGreatest` (Data/Nat/Find.lean); `Nat.dvd_prime_pow` (Data/Nat/Prime/Basic.lean);
  `Real.sqrt_pos`, `Real.sq_sqrt` (Analysis/Real/Sqrt.lean); `dist_smul₀` (Analysis/Normed/MulAction.lean);
  `PiLp.norm_apply_le` (Analysis/Normed/Lp/PiLp.lean); `EuclideanSpace.norm_sq_eq`
  (Analysis/InnerProductSpace/PiL2.lean); `Matrix.mulVec_mulVec` (Data/Matrix/Mul.lean);
  `Matrix.blockDiagonal_apply`, `_one`, `_mul` (Data/Matrix/Block.lean); `Matrix.kronecker_one`
  (LinearAlgebra/Matrix/Kronecker.lean); `Subsemiring.closure`, `Subsemiring.closure_induction`.
- Three are generated by `to_additive`, which a plain grep for the name misses:
  `IsUltrametricDist.norm_add_le_max` (from `norm_mul_le_max` in namespace IsUltrametricDist,
  Analysis/Normed/Group/Ultra.lean), `dist_sum_sum_le` (from `dist_prod_prod_le`,
  Analysis/Normed/Group/Basic.lean) and `abs_norm_sub_norm_le` (`@[to_additive abs_norm_sub_norm_le]`
  on `abs_norm_sub_norm_le'`, same file).
- Tau Ceti: `TauCeti.norm_natCast_eq_norm_padic`, `TauCeti.norm_natCast_p`
  (NumberTheory/Padics/Basic.lean).
- Neither library has a spectrum, its clearing, stamps, or anything internal.

**Conclusion.** No owner of the target: not `duplicate`, not `merge-into`.

## 3. Part II (step 2)

The filing is Part III of SimultaneousTranslatedFlags ("Part I and Part II" are its earlier parts).
It uses Part I 2.12(a), (b) (arrays), 2.13(b), (c) (weil and its laws) and 2.14(a), (c) (clearing of
block-diagonal matrices), and Part II 1.3(c), (e), (f) (boost, depthRate, unitRate). Part I's brief
asks for `part-ii` on each later part. The family's briefs (Part II; ECE II–VII; the other Part III
triages on the board) take the roadmap's name as base, so the base is SimultaneousTranslatedFlags.

## 4. The filed mathematics, checked

Each route was checked step by step against the supplier texts above and against the Lean.
- *§2.*
  - (a): D_n = (Π_(p∈𝔅) p²)^n, so log D_n = n·log D_1 (purge_log) and ‖D_n‖_p = exp(−n·2 log p) for
    p ∈ 𝔅, 1 otherwise (norm_purge, Freeze/Purge.lean file line 36).
  - (b), (c): floatCost_arch, floatCost_fin, floatCost_zero, floatCost_add and floatCost_purge (file
    lines 71–91). At a finite embedding ‖e(D_n·x)‖ ≤ exp(−n c_p)·exp(n c_p) = 1, then integrality by
    LocalDifferentsThroughEmbeddings §3.5(d).
  - (d): ward_of_clear uses ECE VI 1.1(b) ("n·reserve covers x when ι(x) is clear at level n");
    ward_of_twoWay uses ECE VI 1.1(a) (‖e′(x)‖ = 1 off 𝔅 for two-way clear x) and the restriction of
    embeddings (ECE 4.13(d)); test primes are off 𝔅 (ECE 4.13(c)).
  - (e): Ward.mono, Ward.mul, Ward.pow (induction from ward_one), ward_prod (Finset.induction_on),
    Ward.arch, Ward.whole. (f): Freeze/HWard.lean file lines 20–51.
- *§3.* SpectrumWard: (a) from the (arch) clause of ECE VII 4.4(a) (filed ECE VII §4(a): "Σ_j v(mat(u)_ij)
  ≤ den·b") and RSS 1.1(a); (b) from (fin) with the ultrametric norm of ℂ_p; (c) at t = 1;
  (d) float_clear: log⁺H(den·D_n) = log den + log D_n ≤ 2·log den + a_n + t, and
  rowHt((den·D_n)·mat(u)) ≤ log den + log D_n + (log den + t + n) = 2·log den + a_n + t, using
  |σ(u(q))| ≤ e^(t+n) from the archimedean value of post_n(t). The bound is exact.
- *§4.*
  - (a): tick_spec (Freeze/Price.lean file lines 44–58): the condition at i = 0 is b ≤ T, it fails at
    k, so the greatest index n has n < k and fails at n + 1.
  - (c): b_l(h)·Q_3000 < expJ(6)⁵/M < 1, since depthRate < expJ(1), boost < expU(5120), columnBase² and
    Q_3000 are below expJ(6) (RTSI II 1.2(b), 1.3(d); Part II 1.3(c), (e)) and 1 ≺_(expJ(6)) M
    (RTSI II 1.3(c)); and b_l(h)·M² ≥ M > 1 > T(h). Nesting: c_l(hor)² ≤ 1/(Q_3000·b_l(hor)) ≤
    1/(Q_3000·b_l(ver)) ≤ 1/(Q_2000·ℓ̂²·b_l(ver)) < c_l(ver)², using b_l(hor) = anchorFreq·shearBase²·b_l(ver)
    and Q_2000·ℓ̂² ≤ Q_2000² ≤ Q_3000 (HLC II 5.14(b)); then dvd_of_le.
  - (d): κ_l(c_l(ver)) = s_l²/(c²W₀) = 1/(shearBase²·b_l(ver)·c²) = 1/(shearBase²·η_l(ver)), and
    κ_l(c_l(hor)) = anchorFreq/(b_l(hor)·c_l(hor)²) = anchorFreq/η_l(hor).
  - (e): unitRate(ρ, t) = rowRate/master² = depthRate·boost·exp(t)/M (Part II 1.3(f)); then
    rowPrice_centered (file line 175).
- *§5.*
  - (a): exists_lift (private, Freeze/Label.lean file line 34): C-density (ECE 4.12) and Z.frac.
  - (b), (c): seedLabel_dist and seedLabel_height (file lines 74, 89). With a = |ν(d·[y])|,
    |a − s|v|| ≤ rC|v| and a + s|v| ≤ 3s|v| for s ≥ rC, so |a² − s²|v|²| ≤ 3rCs|v|².
  - (d): height_resolution: d·[y] = c·[res_c(y)] and h(cP) = c²h(P) (ECE III 2.7).
  - (e): s_l² = W₀·M/(depthRate·columnBase²·shearBase²) ≥ M/expJ(6)⁵ ≥ expJ(6)³ ≥ (3ϱS)², since
    9ϱ² ≤ expJ(6) and S² = expJ(3)² ≤ expJ(6)²; dividing |H − |v|²s_l²| ≤ 3ϱs_l|v|² by c²W₀ gives the
    error |v|²κ_l(c)·3ϱ/s_l ≤ |v|²κ_l(c)/S. (f) at v = j·e_i.
  - These steps use only that ν is additive and Euclidean estimates; that is G2 of the brief.
- *§6.* Console transfers ECE VII 4.4(e) (Freeze/Keys: chip_ne, mark_ne, tilt_ne, chip_zero,
  mark_zero, tilt_zero, chip_add, mat_one, mat_mul, mat_inv_right, mat_comm, spec, spec_den all present,
  Keys.lean file lines 59–142). Marks: [y_i] ∈ Γ_d ⊆ Γ_(32d⁴) = main (ECE 4.13(d)). (d): SVR 1.1(g) and
  1.1(e); Full from a left inverse (the private full_of_leftInv, Console.lean file line 144).
- *§7.* Keys.chip_ward: |chip| = 1 at every absolute value (ECE VII 4.4(b), abs_chi), so
  post_0(0) = 0 covers it. Keys.mark_ward: mark(c, y)(p) = Π_i gate(c, y_i, pad(p)_i) (Keys.lean file
  line 66), each a stamp of price h([(d/c)y_i]) by ECE VI 3.3(c) (filed ECE VI §3(c): "gate(c, y, x)
  is a stamp of price h([(d/c)y]) for [y] ∈ main"), which is h([res_c(y_i)]). (d): rank·J³² ≤ Q_200³³
  ≤ Q_210 = N₀ (HLC II 5.14(b)). (f): by §5(f), h(res_c(j·λ_l(i)))/W₀ ≤ j²κ_l(c)(1 + 1/S), then (d).
- *§8.* (a): |Bd(E)| = (d²)^(r_E+2) (Keys board_card), so log H_E = std(r_E + 2)·2·log M ≤ J⁹ ≤ Q_210;
  φ_E ≤ std(2 + a_1)·Q_210 ≺ Q_211. (b): mat_clear is ward_clear for the spectrum of the keys (den =
  board order) at n = N₀, t = W₀·r: den_E clears at 2·log H_E + a_(N₀) + W₀r = φ_E + W₀r. (d):
  cast_hawser with SVR 1.2(f). (e): cast_clear (Nonempty C) with Part I 2.14(c).
- *§9.* Thin is the Lean's inductive closure under + and · of the two generators (Freeze/Thin.lean
  file line 46); 0 and 1 enter as constants of light elements, so it is Mathlib's `Subsemiring.closure`
  of the generators, as filed. (c): ward_height, through LocalDifferentsThroughEmbeddings 3.7(e) and
  deg reserve ≤ 1 + 2C² (ECE VI 1.1(b); its route: #𝔅 ≤ C and 2 log p ≤ 2C). (d): Thin.light, with
  Q_210·std(1 + 2C²) ≤ Q_210² ≤ W₀ and the sum law of ≼ (HLC II 1.1(b)).
- No result uses the class of place data, as the filing says.

No filed statement is false as written.

**Filed §10 against M1** (OAI26BSD):
- Item (1): Section 3.3.1.5, OAI26BSD lines 1701–1718 (p. 36): dyadic c, c_h with η = d_v(κc/M)² and
  η_h = d_h(κc_h/M)² within factors of four of 1/Q(1.10) and 1/Q(1.134). Section 3.3.1 begins at line
  1448 (p. 31).
- Item (2): formula (3.5), lines 1719–1730 (p. 36), with the citation [46, Chapter VIII, Section 9]
  for positive definiteness; Section 4.1.1, lines 5834–5845 (p. 118): z_i = (M/c)y_i,
  (η/n)·ĥ(jz_i) = (j/B)²(1 + o(1)) and the Gram matrix in units n/(ηB²).
- Item (3): Definitions 4.1 (line 5846, p. 118), 4.2 (line 5868, p. 119), 4.3 (line 5877, p. 119):
  markers and shear repeated on spectator copies; G(j) = U^j M(j); the formal test (the catalyst).
- Item (4): Section 4.4.1, lines 6298–6316 (p. 128): nonzero on the spectrum and a unit at every test
  place; denominators on the exceptional set; residue cost r_alg(j/B)²/η; row ℓ¹-norm at most one and
  denominator dividing M^(2r_alg) for each character projector; an f-moderate dyadic divisor q of M/c
  divides the bound by q².
- Item (5): lines 5890–5899 (p. 119, after Definition 4.3: one common nonzero integer clears a list
  for a sum; branchwise nonsingular matrices act by isomorphisms) and Section 5.2.1, lines 15712–15715
  (p. 316).
- Item (6): Definitions 7.27, 7.28, lines 22496–22510 (p. 451): compatible dyadic divisions,
  z = (M/c)y with |z|² = st(ηĥ(z)/n) finite, and insertion by a product on each joint eigenspace.
- Theorem 4.16 is at line 6190 (p. 125).

**Printed pages** (running heads read): p. 31 (line 1447), p. 36 (line 1700), p. 118 (line 5817),
p. 119 (line 5864), p. 125 (line 6155), p. 128 (line 6292), p. 316 (line 15673), p. 451 (line 22462).
Printed numbers equal the page positions.

The comparison is accurate.

## 5. The formal library, checked

- Commit 25d68c0. The ten restated files and Freeze/Keys contain no `sorry` and no `axiom`.
- A script checked every filed `name :N` locator against the extractions (extraction line = file
  line + 4). All 168 named locators sit at the stated line or within two lines of it.
- Four apparent misses are descriptive words, and each points at the right block:
  - Purge "its laws :67–83": floatCost_mono, floatCost_arch, floatCost_fin, floatCost_zero,
    floatCost_add at file lines 67–80;
  - Label "the actions :12–15": the four scoped SMul instances of ℤˢ, ℕˢ on ★ℝ² and ★T²;
  - Thin "the monoid instances :17–32": the AddCommMonoid and CommMonoid instances on board functions;
  - Thin "its laws :102–126": Buoy.one, mul, pow, prod, watch, salt.
- HWard is cited by range only (file lines 20–51): Ward, purge, apron and their internal laws.
- Private declarations: Freeze/Label exists_lift, roundLift, round_spec; Freeze/Console
  full_of_leftInv. seedLabel is `@[no_expose]`. The brief says to mark them (C6).
- The collection chooses the lift of seed labels by `choose` (roundLift). The brief's C4 makes it a
  datum, after EllipticCurveEnvironments' Conventions bullet *Choices as data*.

## 6. Suppliers, at the ids of their current texts

The brief's table gives every translation. Checked at the sources:
- **Part I** (brief and filed text): 2.12(a) arrays into K_k with entrywise evaluation, 2.12(b)
  ℤˢ-multiples on grids; 2.13(b) weil, 2.13(c) its laws (weil(x + y) ≤ weil x + weil y + 1);
  2.14(a) clearing passes to bd(A) for S nonempty, 2.14(c) its internal form.
- **Part II** (brief and filed §3): 1.3(c) boost(true) = anchorFreq·shearBase², boost(false) = 1,
  1 ≺_(boost) expU(5120); 1.3(e) depthRate = √cut ≥ 1; 1.3(f) unitRate = rowRate/master².
- **EllipticCurveEnvironments (#9292):** 1.1(a), (b), (d) (projection, G_n with #G_n = n², division);
  4.12 (base, C-density, #𝔅 ≤ C, p ≤ C for p ∈ 𝔅, the height |ν(P)|², levels Γ_n; a Compare line,
  no Remark); 4.13(c), (d) (jobs with b_J a datum, test primes, K = S_k; levels, Γ_n ⊆ Γ_m for n | m,
  d | N′).
- **EllipticCurveEnvironmentsPartIII** (design): 2.5 relief, allowances, clear and two-way clear;
  2.7 h(nP) = n²h(P).
- **EllipticCurveEnvironmentsPartVI** (brief; filed §1, §3): 1.1(a) clear calculus with ‖e(x)‖ = 1
  off 𝔅 for two-way clear x and 1 two-way clear at level 0; 1.1(b) the reserve, its values and
  deg ≤ 1 + 2C², n·reserve covers clear x; 1.1(c) postage(t) and stamps of price t; 1.1(g) (G3) post_n
  and stamps of level n; 3.3(b) gates, 3.3(c) gate(c, y, x) a stamp of price h([(d/c)y]) for [y] ∈ main.
- **EllipticCurveEnvironmentsPartVII** (brief; filed §4): 4.4(a) spectra with (fin) and (arch);
  4.4(b) |χ|_v = 1; 4.4(e) keys with den = (d²)^(r+2).
- **LocalDifferentsThroughEmbeddings (#9539):** 3.5(c) ht = Mathlib's absLogHeight₁ in the
  collection's normalisation; 3.5(d) integrality at all finite embeddings, ‖n‖_p = 1 iff p ∤ n,
  ‖p‖ = 1/p; 3.7(b) deg, arch additive and monotone; 3.7(c) covers (mono, products); 3.7(e)
  ht x ≤ deg a for a ≥ 0 covering x; 3.7(f) Arakelov divisors and the degree conversion (the filed
  "§7 Remark"; no Remark exists).
- **RestrictionSpacesOfStations (#9131):** 1.1 logHouse, rowHt; 1.1(a) the characterisations;
  1.1(b) rowHt(xA) ≤ logHouse(x) + rowHt(A); 1.2(a) the five-clause clearing; 1.5(a) internal station
  fields with home, ht, Full and casts.
- **IndexBoundsOnSubquotientsPartII** (brief): 4.13 the internal Clears.
- **RestrictionToSynchronizedIntervalsPartII** (package README): 1.1(a) internal grids; 1.2 the named
  sizes, with 1.2(b) the gaps of expU, expJ and Q_i; 1.3(c) job(E) with depth J⁸, masterN, master,
  radix ★ℓ, primeLog, 1 ≺_(expJ(6)) master; 1.3(d) cut(i) ≥ 1 and 1 ≺_(cut(i)) expJ(1); 1.4(d) GridM;
  3.8(a) field(E).
- **HyperfiniteLengthCategories** (design): 2.4 αˢ (missing from filed §1, C2), 2.5 transfer, 3.6(a)
  internal maps, 3.7(d) index data and internal vectors.
- **HyperfiniteLengthCategoriesPartII** (design): 1.1(a) ≼_g, ≺_g; 1.1(b) their laws, with sums under
  a common bound; 5.14(b) Q_i, Qbits_i and 1 ≺_(Q_i) Q_j for i < j.
- **SimultaneousVerticalRestriction** (brief; filed §§1–2): 1.1, Definition (1) bd(A), (e) one, (g)
  multiplicativity; 1.2, Definitions (1), (3) (E_I(P) = P_k ⊗ 1_I), (f) the inflation law. Its brief's
  consumer line for this part lists Definitions (1), (2); this part uses (1) and (3).

**Merge order.**
- In ORDER: ECE 93, HLC II 528, HLC 530, RSS 625, LDTE 638, ECE III 639, RTSI II 656.
- Not in ORDER: Part I, Part II, ECE VI, ECE VII, SVR I and IBOS II.
- No supplier cites this roadmap as a supplier, so there is no cycle.

## 7. Consumers (census of the issue bodies)

I grepped the 260 bodies for "SimultaneousTranslatedFlagsPartIII" and "STF III", and, in STF IV–VI,
whose own numbering calls the earlier parts "Part I/II/III", for "Part III". A script collected the §
lists. Eight targets cite this part: STF IV, V and VI; PointInsertionForFlagsPartVI;
CalibrationOfShiftedHeightPartII; FrobeniusShearsOnGrids V and VI; PresentationsOfRampStatesPartIII.
The brief lists the ids of each. Together they cite every filed section §§1–10, which is why the filed
numbering is binding (C1).

The board packages directory names this part as a consumer in the briefs of Part I, Part II, ECE VI,
ECE VII and SVR I; no other supplier brief mentions it.

## 8. Generality (step 3)

- **G1 (new clause 1.3(e)).** The filed headline 1.3(d) clears with the integer D_n of a job. Its
  route uses of D_n only that it is a nonzero algebraic integer making each u(q) integral, with an
  archimedean bound. For any number field, any spectrum and any nonzero algebraic integer a with every
  a·u(q) integral and |σ(a·u(q))| ≤ e^t, den·a clears mat(u) at 2·log den + max(logHouse(a), t). At
  a = D_n this is exactly the filed bound (logHouse(D_n) = log D_n ≤ a_n + t and |σ(D_n·u(q))| ≤
  e^(a_n+t)). At the c that PIF VI constructs it is exactly PIF VI's bound r + 2·log q. Statable at
  the pins with RestrictionSpacesOfStations' `Suggested` definitions and the spectrum's clauses as
  hypotheses.
- **G2 (new clause 2.5(g)).** The finite-level label estimates 2.5(b)–(d) hold for every additive map
  ν from an abelian group to Euclidean space and every approximate frame P_i with
  |ν(P_i) − s·e_i| ≤ C: the routes use nothing of the environment. Mathlib alone.
- **Not generalised.** 1.2 is the arithmetic of one base's bad primes; 2.4(a) is already general (any
  reals b, T and naturals p, k); 1.3(a)–(c) are already stated for every number field and spectrum;
  the internal statements are applications at the collection's sizes; 3.9 is the collection's class.
  No statement takes the class of place data, so there is nothing to discharge.
- **Choices.** C4 makes the lift of the seed labels a datum. This is the generality Part I's
  Conventions require: the filed statements become the case of the collection's choice.

## 9. Sources (step 6)

- `sources.toml` has OAI26BSD (paper.pdf) and OAI26lib (keyed by Freeze/Bill.lean). Both are
  author-page and certified, and `sources check` reports 0 problems. These are the same keys as in
  Parts I–II's manifests.
- The service's manifest entries lacked authors, title, year, venue and version_note. I added these
  by hand, following Part II's manifest, and widened the OAI26BSD locator to the §10 locators.
- No text was missing, and no `needs-references.toml` was written.

## 10. Untrusted text

Nothing in the filed text, the issue bodies or the fetched files asked for an action outside this
job.
