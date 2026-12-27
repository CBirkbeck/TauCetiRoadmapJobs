# Triage report: TARGET-SimultaneousTranslatedFlags (board issue #46270)

**Verdict:** `design`, name SimultaneousTranslatedFlags, Part I of a six-part roadmap (Parts II–VI are
targets #46360, #46405, #46449, #46648, #46808). The brief is `packages/SimultaneousTranslatedFlags/target.md`.

## 1. What I read

- The whole filed text (`packages/SimultaneousTranslatedFlags/filed.md`), §§1–15 with the "Why it
  matters", "Known sources" and licence fields.
- The 125 open target issues of the board with their bodies (one `gh issue list` read; no write), and
  every target and design file under `packages/`. That includes the briefs of
  EllipticCurveEnvironmentsPartVI and PartVII, IndexBoundsOnSubquotientsPartII,
  EllipticCurveTorsorPointsPartIII and LiftedTorsionGridInterpolation, plus the board-main brief of
  SimultaneousVerticalRestriction (triage PR #47897, merged).
- Supplier READMEs at their heads, through `roadmaps show`:
  - EllipticCurveEnvironments (#9292), LocalDifferentsThroughEmbeddings (#9539),
    PressureLawsAndTaggedPacketsPartIII (#8415), RestrictionSpacesOfStations (#9131) and Part II
    (#9230), NonstandardExtensionsAndTransfer (#8484).
  - The board designs of EllipticCurveEnvironmentsPartII and PartIII, HyperfiniteLengthCategories I
    and II, and the board package RestrictionToSynchronizedIntervalsPartII.
  - DiophantineApproximationAndTranscendence §2.8 and NilpotentLieHeightsAndFiltrations §1.1 on main.
- The merge order (board checkout and board origin/main: identical, 664 lines).
- The sources:
  - OAI26BSD, M1 at commit 25d68c0;
  - OAI26lib: all 21 restated Lean files and Frames/Cast and Place/Complete, at commit 25d68c0,
    fetched through the sources service; the 22 non-key files went to a scratch manifest, so
    `sources.toml` has two keys only.

## 2. Consolidation (step 0) and duplication (step 1)

**Board targets and designs.** I compared by object: spaces of functions with containment up to a
factor; pencils of degree two; images of evaluation and readings; tests, fresh labels, quadruples and
basic tests; ω and the shift lemma; the shifted ζ-value; covers of determinants and the descent;
families read with denominators; internal norms, closeness, arrays, the internal height, the price of
a scalar matrix; clearing of block matrices.
- *The family's later parts* (STF II–VI) each say they are Part N of this roadmap and list Part I as
  owned elsewhere. They are consumers, not merges.
- *Restated files.* No other filing restates any of the 21 files. PointInsertionForFlagsPartVI
  restates Spectral/{Coupons, Stacks, Separate, Color, Price}. EllipticCurveEnvironmentsPartVII
  restates Spectral/{Spectrum, Fourier, Change, Kernel} and Freeze files. EllipticCurveEnvironmentsPartVIII
  restates Exterior files. A grep of all target bodies for the 21 file names found them only in
  consumers' "owned elsewhere" lists: STF II, III, IV; PIF VI, which names Spectral/Codes, Monomials,
  Series, Fund, Test and Drop "located for the routes"; and FSOG I, which names Marker/Magnitude and
  Grid/Real "cited as support".
- *EllipticCurveTorsorPointsPartIII 2.6* ("the pencil": V·Sects(m, n) spans Sects(m, d + n) for a
  base-point-free V and d < n) is a statement about level-m sections of a metrized theta model, from
  other files. 1.3(c) here is about S(d, z) of theta data. Both are corollaries of
  EllipticCurveEnvironmentsPartII 1.5, which owns the pencil trick. Shared technique, not shared
  theory: no merge.
- *LiftedTorsionGridInterpolation 1.5* (pull-backs with a common denominator) concerns budgeted
  filtrations, and its brief already calls STF §8(e) "a neighbour, not an overlap".
- *RestrictionSpacesOfStationsPartII 1.2(c)* bounds price(scalar c) for integral c only.
- *SimultaneousVerticalRestriction 1.1–1.2* own bd(A), P ⊗ 1_L and their sizes. Filed §14 cites them
  and adds only the clearing.
- *IndexBoundsOnSubquotientsPartII 1.1(c)* (block-diagonal V_x of integer matrices) is another object.

**Main and open PRs** (`roadmaps grep`, fixed strings): "disequation", "nowhere-vanishing multiplier",
"base-point-free pencil", "pencil trick", "Frobenius norm", "logHeight₁_det_le",
"card_filter_piFinset_eval_eq_zero_le", "eq_of_residue_eq_of_pow_eq_one", "multiplicity_pow_sub_pow",
"SimultaneousTranslatedFlags". The hits:
- the base-point-free pencil trick of CanonicalModelsAndGonality §3.7 (curves; compared in ECE II
  1.5);
- `Matrix.logHeight₁_det_le` used by SubspaceTheorem;
- Frobenius norms in unrelated roadmaps;
- no roadmap named SimultaneousTranslatedFlags, and no statement with disequations.

**Libraries** (pinned sources, by grep; this job's brief names no Lean command, so nothing was
elaborated):
- Mathlib has the semiring of submodules with `Submodule.mapHom` (Algebra/Algebra/Operations.lean),
  `span_mul_span` and `prod_span`, the Frobenius norm laws (Analysis/Matrix/Normed.lean), Cramer
  (LinearAlgebra/Matrix/Adjugate.lean), `Nat.multiplicity_pow_sub_pow` (NumberTheory/Multiplicity.lean,
  namespace Nat), `AlgHom.IsArithFrobAt.apply_of_pow_eq_one` (RingTheory/Frobenius.lean), `PadicComplex`
  and `NumberField.absLogHeight₁` (NumberTheory/Height/NumberField.lean).
- Tau Ceti has these:
  - `TauCeti.eq_of_residue_eq_of_pow_eq_one` (RingTheory/RootsOfUnity/LocalRing.lean, namespace
    TauCeti);
  - `AbsoluteValue.isArithFrobAt_iff_forall_apply_smul_sub_pow_lt_one`
    (Analysis/AbsoluteValue/Frobenius.lean);
  - `Matrix.logHeight₁_det_le` (NumberTheory/Height/LinearForm.lean, namespace Matrix);
  - `Height.logHeightAff_le_sum_logHeight₁`, a `lemma` in NumberTheory/Height/Affine.lean, namespace
    Height;
  - `MvPolynomial.card_filter_piFinset_eval_eq_zero_le` (Algebra/MvPolynomial/SchwartzZippel.lean);
  - `NumberField.absLogHeight₁_natCast` (NumberTheory/Height/NumberField.lean).
- Every name of the filed Needs lines exists.
- Tau Ceti `Finset.exists_forall_dotProduct_ne_zero` (Data/Matrix/DotProduct.lean) gives some
  w with w·v ≠ 0 for finitely many nonzero v over an infinite domain. That is filed §8(d) without the
  bound by |J| and without the support condition, so it is a comparison, not an owner.
- I searched Tau Ceti for a descent with disequations or with "Siegel" in a height statement and found
  neither.
- Nothing internal exists in either library.

**Conclusion.** No owner of the target: not `duplicate`, not `merge-into`.

## 3. New roadmap or Part II (step 2)

A new roadmap. Part I continues no existing roadmap in its own direction. Its objects are new, and
it is the first of six parts, each filed as its own target. `part-ii` belongs to the later parts.

## 4. The filed mathematics, checked

Each route was checked step by step. Points worth recording:
- *1.2.* The multiplier laws need only that a product of nowhere-zero functions is nowhere zero, so
  they hold over any field (G1). In (e), the generators of (cell(u) + cell(v))^(n+1) have exponent
  sum ≤ n + 1, as claimed.
- *1.3.*
  - (c) is the product form of EllipticCurveEnvironmentsPartII 1.5 at degree 2. At d = 2 the
    hypothesis [w] ≠ [z] is needed: the Check of ECE II 1.5 shows the kernel of dimension 1 at w = z.
  - (d) needs the side condition only at k = 0. (f) uses (c) twice with degrees 4k and 4k + 2, both
    > 2.
  - (g): ψ_a^m·ψ_b·ψ_(y−b) ∈ S(m + 2, m·a + y) = S(d, z) with y = z − m·a.
- *1.4.*
  - (c): ECE I 2.6(a) gives f(x) = μ(x − y, y)^d·f(y) for [x] = [y], independent of the label, as
    the route needs.
  - (e): d + 2 ≤ 2k + 2, so (b) applies.
- *1.5.*
  - The common-zero argument of (d): [a′] = [c] forces [a] = [c′] through the equation.
  - The primary quadruple: −4 + 2 = −3 + 1. Differences 1 and 5 (conditions of (d)), 6 (hypothesis of
    (e)) and 4 (labels) are all ≤ 100 ≤ d³, so ECE I 4.13(d) gives distinct classes.
- *1.6.*
  - (a): with q = p^(ℓ−1), v_ℓ(q^r − 1) = v_ℓ(q − 1) + v_ℓ(r), so D ≤ (q − 1)·r <
    d^(ℓ−1)·d^256 < D. The Lean writes m = ℓ.totient (OAI26lib Spectral/Inoculate line 29).
  - (e): the Lean uses only `frobeniusAt_spec` (statement 4) and `frobeniusAt_norm` (statement 6) of
    the class (Spectral/Inoculate lines 115 and 137), which gives G2(h) for any field and any isometric
    Frobenius-like automorphism.
  - (f) uses an embedding into ℂ₂ (Spectral/Inoculate line 153).
- *1.7.*
  - (c): G_(d⁸) has d^16 ≤ d^256 points, so among d^256 + 1 iterates two coincide, and r = j − i ≤
    d^256.
  - (d): ⌈exp(k^64)⌉ + 2 < exp(k^64) + 3 ≤ e³·exp(k^64).
  - (f): 5 + k^64 ≤ k^65.
  - At a place over p ∉ 𝔅 the relief is 0 and the allowance 1 (ECE III 2.5), which gives |Δ(P)|_v ≤ 1.
  - (g): 4k⁴ ≤ k⁵.
- *1.8.*
  - (e): Steps 1–4 of the addition check out. The transpose identity Aᵀ·adj(A)ᵀ = det(A)·1 gives
    det(A)·w_j = Σ_k c_(j,k)·A_k.
  - J empty gives y = 0. The Schwartz–Zippel count (m + 1)^(|s|−1)·m < (m + 1)^|s| needs characteristic
    0, or more than m distinct values.
  - log(n!) + n(n − 1)H + n·log m ≤ n²(H + log m + 1) for H ≥ 0.
- *1.9.* (c): heights of e_r(p)u_i(p) ≤ 2H, and n²(2H + log|S| + 1) ≤ 4H·n² when log|S| ≤ H and
  1 ≤ H. The route works for any target field C (G1).
- *2.10–2.14.*
  - 2.11(c): g⁻¹ − h⁻¹ = g⁻¹(h − g)h⁻¹.
  - 2.13(a): with b from LDTE 3.8(e), logHouse(b) ≤ r and rowHt(a·1_I) ≤ logHouse(a) ≤ r (RSS I
    1.1(b)).
  - 2.13(d): 1/n is tiny at sharp, hence at G ≤ sharp, and adelic(k) is moderate at u ≤ G.
  - 2.14 uses the entry rule and sizes of SVR 1.1(a), (j).

No filed statement is false as written.

**Filed §15 against M1:**
- Definition 3.18 has g(p, z) = σ(p − b + z)/σ(p − b) (OAI26BSD line 1838).
- Lemma 3.19 has the pencil a_T for T = 0, 2b, the bound H = h(z)/2, the ratio X(p − b + w) − X(2b)
  up to a multiplier of two-sided bound zero, Bézout coefficients with bound −H and loss 2H above 2
  or above 3, and the basic tests A = X(p − b) − X(2b), A′ = X(p + b) − X(2b) (OAI26BSD lines
  1843–1857).
- The rule on solvable linear systems by minors and a grid is on p. 135 (OAI26BSD lines 6647–6651).

The comparison is accurate. Its zero/pole count for ψ_(−3b̃)ψ_(b̃)/(ψ_(−4b̃)ψ_(2b̃)) against A checks
out by ECE I 2.6(c).

**Printed pages** (running heads read): p. 38 (OAI26BSD line 1813), p. 40 (line 1906), p. 125 (line
6155), p. 126 (line 6204), p. 134 (line 6587), p. 135 (line 6636).
- Definition 3.17 is at line 1819, Definition 3.18 at line 1836 and Lemma 3.19 at line 1843, all p. 38.
- Definition 3.20 is at line 1919, p. 40.
- Theorem 4.16 is at line 6190, p. 125.
- Definition 4.26 is at line 6622, p. 134.
- The rule is on p. 135.

## 5. The formal library, checked

- Commit 25d68c0. The 21 restated files and the two support files contain no `sorry` and no `axiom`.
- Every filed `file:line` locator was checked against the extraction (extraction line = file line +
  4) for Codes, Monomials, Pencil, Series, Test, Weft, Basic, Inoculate, Drop, Blue, Descend, Fund,
  Marker/Magnitude, Grid/Adelic, Grid/ClearBlock and Place/Complete:84 (`placeAPI`). All point at
  the declaration named.
- Two apparent misses are not misses. Test `flip_read` :48 is the statement line of that lemma
  (OAI26lib Spectral/Test line 52), whose name is on the line before (line 51). Basic :95 is the instance
  `Nonempty (Test J)`, which is "the existence" (Spectral/Basic line 99).

## 6. Suppliers, at the ids of their current texts

The brief's table gives every translation. Checked at the sources:
- **EllipticCurveEnvironments (#9292).** Its Conventions map §§1–3 → 1.1–1.3, §§4–7 → 2.4–2.7,
  §§8–10 → 3.8–3.10 and §§11–14 → 4.11–4.14. These are present:
  - 1.1(b) (#G_n = n²) and 1.1(c) (T² infinite);
  - 2.6(a)–(c) (multiplier law, f·φ(w − z, ·)², zeros of ψ_z);
  - 2.7(b), (c) (constants, positive degree has zeros, genericity);
  - 3.10(d) (ζ(g·P) = g(ζ(P)));
  - 4.11(a) (places of ℂ);
  - 4.13(b) (S_k contains the d^(256+ℓ)-th roots of unity);
  - 4.13(c) (job, b_J, main, full, test primes, ι, reading);
  - 4.13(d) (G_n ⊆ Γ_n, n·b_J ∉ main for 1 ≤ |n| ≤ d³, values in S_k, act).
- **EllipticCurveEnvironmentsPartII** (design #47498): 1.1(a) (addition law in x), 1.4(c)
  (dim S(d, z) = d), 1.5 (pencil trick).
- **EllipticCurveEnvironmentsPartIII** (design #47484): 2.5 (relief, allowance, clear, two-way
  clear), 2.6 (ζ(P) clear and ψ_z(u) two-way clear at level k⁴ on G_N).
- **EllipticCurveEnvironmentsPartVI** (brief): 1.1(a), the clear calculus, and the labelled
  Conventions bullet **Notation**, which that brief keeps for this roadmap's citation.
- **EllipticCurveEnvironmentsPartVII** (brief): 3.3(b), localisation with a rank, ζ with rank 2 when
  np ≠ 0, and pairs with rank 4.
- **LocalDifferentsThroughEmbeddings (#9539).**
  - Its Conventions map §§5–9 → 3.5–3.9 and §§10–12 → 4.10–4.12.
  - 3.8(b) is the class with nine statements; 4 and 6 are the ones used.
  - 3.8(e) is numerator–denominator given the class, 3.8(g) proves the class (`placeAPI`), and 3.8(h)
    is numerator–denominator without it.
  - 4.10(a): z^n = 1 gives |z|_w = 1.
- **PressureLawsAndTaggedPacketsPartIII (#8415).** The Conventions bullet *Frobenius elements*
  defines a Frobenius at v and Frob_v. 3.6(a) gives existence for K Galois, and its route item (a)
  identifies a Frobenius at v with an arithmetic Frobenius at 𝔭_v. There is no "Known results"
  heading (C2).
- **SimultaneousVerticalRestriction** (brief on board main): its C1 numbers filed §1 → 1.1 and §2 →
  1.2 with definitions and clause letters kept. The filed SVR §1 has Definitions (1) bd(A), (2)
  P ⊗ 1_L, (j) sizes; §2 has the internal Definitions (1), (2). The filing cites no STF.
- **IndexBoundsOnSubquotientsPartII** (brief): filed §13 → 4.13 (C1 of that brief), Clears = ★ of
  RSS I 1.2(a).
- **NonstandardExtensionsAndTransfer (#8484):** §1 → 1.1, §3 → 2.3, §5 → 3.5 (3.5(d) extrema).
- **HyperfiniteLengthCategories** (design #45021): §5 → 2.5, §6 → 3.6 (|·|ₕ), §7 → 3.7 (3.7(c) √,
  log; 3.7(d) index data).
- **HyperfiniteLengthCategoriesPartII** (design #45038): 1.1(a) (≼, ≺, ≤ₐ, =ₐ), 1.2(d) (moderate,
  tiny).
- **RestrictionToSynchronizedIntervalsPartII** (package #47588): 1.1(a) (ℤ/n, G_n internal), 1.1(b)
  (HMatrix, HGL, m).
- **RestrictionSpacesOfStations (#9131):** 1.1 (rowHt, logHouse), 1.2(a)–(b) (b clears A at r,
  rowPrice), 1.5(a) (internal station fields, K_k, mat, dg, rd), 1.7(c)–(d) (settings, station
  parameters, Fits).
- **RestrictionSpacesOfStationsPartII (#9230):** 1.2(a) (scalar), 1.2(b) (price = ★rowPrice/n).
- **DiophantineApproximationAndTranscendence §2.8 (main):** fixed-field and relative-field Siegel
  lemmas (`exists_ne_zero_height2_le`, kernel-lattice covolume), with no disequation. The requested
  addition is new there, so it is A1. The filed bound log(n!) + n(n − 1)H + n·log m is the addition's,
  and §8(e)'s n²(H + log m + 1) follows from it.
- **NilpotentLieHeightsAndFiltrations §1.1 (main):** minors and Cramer's rule for integer matrices,
  a comparison only.

**Merge order.**
- In ORDER: ECE 93, ECE II 173, HLC II 528, NSET 529, HLC 530, PLTP III 560, RSS 625, RSS II 636,
  LDTE 638, ECE III 639, RTSI II 656.
- Not in ORDER: ECE VI, ECE VII, SVR I and IBOS II.
- No supplier cites this roadmap, so there is no cycle.

## 7. Consumers (census of the target bodies)

Sixteen targets cite this part by filed id, through "SimultaneousTranslatedFlags §…" or "STF I §…":
STF II–V, ECE VIII, ECE IX, PIF VI, LTGI III, PRS I–III, FSOG I, III and V, and SRS II and III. The
brief lists the ids of each. STF VI names the family only. The design briefs of ECE VI, ECE VII and
SVR I list this part as their consumer.

## 8. Generality (step 3)

- **G1.** Filed §2 and §9 are stated over ℂ, the Lean's choice. Their routes hold over any field,
  and §8(e) is already over any C.
- **G2.** The ℓ-adic bound and the shift lemma hold without the job and without the class, for any
  field with an isometric automorphism of Frobenius type.
- **G3.** The class of place data is proved (LDTE 3.8(g)), so the "given the class" statements also
  hold unconditionally. The filed forms stay, since PartIV cites one.

## 9. Sources (step 6)

`sources.toml` has OAI26BSD (paper.pdf) and OAI26lib (keyed by Spectral/Descend.lean). Both are
author-page and certified; `sources check` reports 0 problems. No text was missing, and no
`needs-references.toml` was written.

## 10. Untrusted text

Nothing in the filed text, the issue bodies or the fetched files asked for an action outside this
job. One filed comparison names a roadmap on the board's never-cite list. The brief tells the design
to drop it (C7) and does not repeat the name.
