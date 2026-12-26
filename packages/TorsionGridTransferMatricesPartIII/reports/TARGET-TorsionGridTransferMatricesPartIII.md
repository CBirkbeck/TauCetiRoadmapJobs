# Triage report: TARGET-TorsionGridTransferMatricesPartIII (board issue #45536)

**Verdict: `part-ii`, name TorsionGridTransferMatricesPartIII, base TorsionGridTransferMatrices.**
The target is Part III of the five-part roadmap TorsionGridTransferMatrices.
- Part I (#45534) is a board design.
- Parts II, IV and V are the open targets #45535 (claimed), #45537 and #45538.

There is no merge and no duplicate. The brief is `packages/TorsionGridTransferMatricesPartIII/target.md`.

## What the target is

The filing restates, as the collection's Lean has them, 26 files under `ShaAV/MX/RI` and
`ShaAV/MX/GridRI`:
- matrices whose entries are short (Part II's Short(K, S, a)), with determinants and adjugates (§1);
- a Liouville-type lower bound for short numbers, and two forms of adelic approximation (§2);
- a right inverse with short entries of cost C·a² by Cramer's rule (§3);
- joint nonsingularity and one-entry specialization at a finite world (§4);
- global specialization over spots and the tweak to unit determinants (§5);
- a calculus of series spelled by words, with axis interpolation, tiles and dense packets (§§6–8);
- right inverses of word evaluation at the origin, short globally (WordKit) and integral at almost all
  places (WordLocalKit), with their instances (§9);
- a polynomial separator of the 2^l-torsion grid, its values on the grid, and the lift of right
  inverses from the origin to the grid (§§10–12);
- the class GridRIKit with its instance (§13);
- the headline class RIKit, with its instance (§14): short right inverses of the packet evaluation
  matrix at the origin whose products with the evaluation matrices at prescribed centres have unit
  determinant at every pad over prescribed primes.

§15 compares with M2 Lemmas 24.3, 24.7, 24.8 and Definition 24.6.

## Searches

**Board.**
- Read every open target and design listed in the brief by its statement.
- Fetched the full issue texts read-only (`gh issue view`, kept in the job's scratch) of the targets
  that name the same family, the same files or similar objects:
  - #45534, #45535, #45537, #45538 (Parts I, II, IV, V);
  - #45532, #45533 (EllipticJetMatrixKits I–II);
  - #45543, #45545 (SAD V, TSF II);
  - #46056, #46057 (LiftedTorsionGridInterpolation I–II);
  - #46270, #46360, #46405, #46449, #46648 (SimultaneousTranslatedFlags I–V);
  - #46661 (FrobeniusShearsOnGrids).
- Searched these texts for "right inverse", "Cramer", "separator", "Liouville", "spelled",
  "word evaluation", "unit determinant", `MX/RI`, `GridRI` and for citations of Part III.
  - **Part II** restates `MX/RI/Short.lean` (its §2(b)) and the evaluation files `MX/Eval/*`
    (its §3). It plans no right inverse.
    - Its §§2(a)–(b), 3(a)(4)–(5), (c), (e), (g), (h), (k)(2), (k)(4) are what this part takes as
      (H1)–(H3), (E1)–(E4) and (P3). I compared each filed "Taken" item with Part II's text. They
      agree, including π(p, p) = ν₂(p) (ArcsAndDiscsOnAmbientAbelianVarietiesPartII §8(d)), which
      reconciles this part's "step(p)_i = π(p, p)·(2p)_i" with Part II's "ν₂(p)·(2p)".
    - Part II's §4 names "Part III §13" in its comparison with M2 Lemma 24.3, in prose (N1).
  - **Part IV** says that its draws assume their right inverses and that "Part III, which constructs
    them, is not used here". It cites no Part III id.
  - **Part V**: its (T-c) takes WordKit and WordLocalKit (§9(b), (d)), GridRIKit (§13(a)) and RIKit
    (§14(a)) with their instances (§9(c), (e), §13(b), §14(b)). Its §§3–5 apply §14(a) and install or
    find the four kits. It also says "(Part II §2(b), taken as Part III (H1))" (N2).
  - **EJMK I–II** restate `ShaFiniteness/Jets/*`. They name no `MX/RI` or `MX/GridRI` file.
  - **SimultaneousTranslatedFlags I** uses Cramer's rule (Mathlib `Matrix.cramer_apply`) for heights of
    solutions of integer systems.
    - Its "Part III §9" citations, and those of SimultaneousTranslatedFlags IV–V, are to
      SimultaneousTranslatedFlagsPartIII.
  - **LiftedTorsionGridInterpolation I** names Liouville's theorem for elliptic functions, another
    object.
  - **SAD V** cites its own Part III, the eye.
- `grep` of every `packages/*/target.md` and `filed.md` for `MX/RI`, `GridRI`, "right inverse",
  "Cramer", "Liouville", "separator", "Spells", "wordEval", "RIKit", "affordable", "Price(K", "Wide(K".
  - `MX/RI` occurs only in SmallSectionsOnAmbientAbelianVarieties (its 4.13(c) restates
    `MX/RI/Words.lean`, which this part cites).
  - `GridRI`, `wordEval`, `RIKit` and "Spells" (in this sense) occur nowhere else.
  - "separator": AbelianTorsorPoints 1.2 and 2.6 (Sep, spans at two frames); SmallSectionsOnAmbientAbelianVarieties
    2.6 (strong separators); graph-theoretic separators. These are other objects (C8 of the brief).
- `grep` for "TorsionGridTransferMatrices" in the briefs. ArcsAndDiscsOnAmbientAbelianVarietiesPartIV
  lists this part as a consumer of its §§3(a), 5(a), 5(a)(3). EllipticJetMatrixKits I–II,
  PreparationAtComplexPlaces I–II, EllipticCurveEnvironmentsPartIV and TensorizationAndEdgeCollisions
  name the family, not this part. No supplier cites this part as an input.
- Read the briefs of the suppliers for their ids. Each keeps the filed § number as the minor id:
  - LocalDifferentsThroughEmbeddings (1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12, with G1's instance 3.8(g));
  - EllipticCurveTorsorPointsPartII (1.1–1.7; G3 representative systems; 1.1(c) approximation);
  - AmbientAbelianVarieties I (2.6), II (Layer 4 = 4.1–4.2, Layer 5 = 5.3–5.5, so §4(b) is 5.4(b)),
    III (1.1–1.5, 2.6–2.10), IV (1.1–1.4, 2.5–2.7);
  - ArcsAndDiscsOnAmbientAbelianVarieties I (1.1–1.9, 2.10–2.16), II (1.1–1.9, …), III (1.1–1.6, …),
    IV (1.1, 2.2, 3.3–3.5);
  - SmallSectionsOnAmbientAbelianVarieties (3.8, 4.13) and its Part II (§16 a closing subsection;
    JetSurj and GoodJet proved at 4.14);
  - AbelianTorsorPoints (2.4 frames and good pads, 2.5(b) good pads cofinitely, 2.7(b) spanning);
  - AbelianTorsorPointsPartVI (2.4(a) Pole).
  - The filed "(§10(d); …)" in the paragraph on the pole condition is this part's own §10(d).
    AbelianTorsorPointsPartVI §10(d) is about catalogs (C5).
- `board-packages-index.txt` lists no package under review. `merge-order/ORDER.txt` has none of the
  family and, of the suppliers, only ArithmeticTensorPrices (546).

**Main and open roadmap pull requests** (`roadmaps grep --fixed -i --readme-only`).
- "TorsionGridTransferMatrices": no match on main or in any open roadmap pull request.
  `roadmaps overlaps TorsionGridTransferMatricesPartIII`: no such roadmap.
- "torsion grid": only EllipticCurveEnvironments and EllipticFunctionsLiouvilleTheory at PR #9292
  (grids of the torus, other objects).
- "adelic approximation": no match.
- "right inverse", "unit determinant", "Cramer", "Kraft", "separator of": only generic uses.
  - NilpotentLieHeightsAndFiltrations 1.1 (main): Cramer bounds and a nonzero maximal minor for
    integer matrices, at the archimedean place.
  - EntropyAndSourceCoding: Kraft's inequality for codes. Here §6(c) needs only the sum
    Σ_d exp(−|d| − #σ) ≤ 1, computed in the route.
- "short element": ArithmeticTensorPricesPartII 8.4 (PR #6991) defines c-short elements: algebraic
  integers with every conjugate at most 2^c in absolute value. That is the case S = ∅ (base 2) of
  Part II's Short. It is Part II's comparison (N1).
- "affordable": ArithmeticTensorPricesPartII (PR #6991) uses "affordable at budget b" for placed
  tensors under a one-sided price, another object.
- Read on main:
  - ArithmeticTensorPrices 2.2, 2.3, 2.5 (independence of the field, small scalars, covering by adelic
    balls);
  - SubspaceTheorem 0.4 (the fundamental inequality at one place, Tau Ceti's; and Liouville's
    inequality for two elements, another statement);
  - GlobalFields 3.1;
  - NilpotentLieHeightsAndFiltrations 1.1.

**Owners found and used.**
- EllipticCurveTorsorPointsPartII 1.1(c) owns approximation at representative pads with archimedean cost
  adelicCost K + Σ_(p∈S) n_p·log p (`ShaFiniteness/Adelic/CRT.lean`, `adelic_target`, with
  `n : Nat.Primes → ℕ`). The Lean's `approx_unit` and `approx_residue` call it with n = 0 and n = 1
  (OAI26lib `ShaAV/MX/RI/Approx.lean` file lines 107 and 139). So the filed §2(b)–(c) are two cases of
  1.1(c), rewritten in the language of short numbers. The brief's C3 makes them corollaries that
  cite 1.1(c), and keeps the filed ArithmeticTensorPrices 2.5 computation only as a Remark.
  - The filer chose that route to avoid the class of place data. LocalDifferentsThroughEmbeddings 3.8(g) (its
    G1) proves the class, and EllipticCurveTorsorPointsPartII's G1 makes 1.1(c) T1 with no class.
  - I checked that ECTP II's G3 (representative systems instead of `IsRep`, a choice) applies to the
    three files of this part that use `IsRep`: `Approx`, `Cramer`, `CRT` (C4).
- LocalDifferentsThroughEmbeddings 3.5(d) is §2(d) read at pads. LocalDifferentsThroughEmbeddings 3.6(b) and 4.11(a)
  give the route of §2(a). Tau Ceti's `NumberField.InfinitePlace.inv_mulHeight₁_le_min_one_apply` and
  `NumberField.FinitePlace.inv_mulHeight₁_le_min_one_apply` are the fundamental inequality at one place,
  the general form behind §2(a) (Known line).
- SmallSectionsOnAmbientAbelianVarieties 3.8 (NNData, NNTheory, JetSurj, GoodJet) and 4.13(c) (words) are the
  inputs of §9(c) step 4 and §10(b). SSA II 4.14 proves JetSurj and GoodJet. Neither states short
  right inverses.
- AbelianTorsorPoints 2.4(b)–(d), 2.5(b), 2.7(b) are the filed (G1)–(G3) of §9.

**Libraries** (pins of `lake-manifest.json`).
- Mathlib, present:
  - `Matrix.det_apply'`, `Matrix.det_transpose`, `Matrix.det_updateCol_add`, `Matrix.det_updateCol_smul`
    (`LinearAlgebra/Matrix/Determinant/Basic.lean`:69, 205, 420, 429);
  - `Matrix.adjugate_apply`, `Matrix.mul_adjugate` (`LinearAlgebra/Matrix/Adjugate.lean`:193, 263);
  - `Nat.factorial_le_pow` (`Data/Nat/Factorial/Basic.lean`:183);
  - `MvPowerSeries.truncFinset` (:70) and `MvPowerSeries.coeff_truncFinset_mul_truncFinset_eq_coeff_mul`
    (:139), in `RingTheory/MvPowerSeries/Trunc.lean`;
  - `Finsupp.weight` (`Data/Finsupp/Weight.lean`:81), `Valuation.integer`
    (`RingTheory/Valuation/Integers.lean`:32), `IsNonarchimedean` (`Algebra/Order/Ring/Basic.lean`:108),
    `Matrix.isUnit_det_of_right_inverse` (`LinearAlgebra/Matrix/NonsingularInverse.lean`:143).
- Tau Ceti, present:
  - `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` (`LinearAlgebra/Matrix/Determinant/Rectangular.lean`:52),
    the expansion of det(AB) over maps. With `Matrix.det_transpose` it is step 1 of §3.
  - `NumberField.InfinitePlace.inv_mulHeight₁_le_min_one_apply`, `NumberField.FinitePlace.inv_mulHeight₁_le_min_one_apply`
    (`NumberTheory/Height/FundamentalInequality.lean`:195, 202).
  - `Matrix.mulVec_surjective_of_isUnit_det_submatrix` and `Matrix.minorGcd` (`LinearAlgebra/Matrix/MaximalMinor.lean`),
    which are nearby but not needed.
- Searched and absent:
  - GA in any form. I read the theorem lists of Tau Ceti's `LinearAlgebra/Matrix/Determinant/Valuation.lean`,
    `Valuation/Kernel.lean`, `Valuation/Dominant.lean` and `ResidueKernel.lean` (dominant diagonals,
    kernels, residue kernels). No joint nonsingularity and no one-entry specialization. A grep of
    Mathlib's `LinearAlgebra/Matrix` for valuations or `IsNonarchimedean` finds nothing.
  - GB in any form. Mathlib has truncation and its multiplicativity on lower sets, not the lift
    through a separated family.
  - Short numbers, affordable matrices, right inverses short at every place, a word calculus, a grid
    separator: in neither library.

## Checks against the sources

**The library (OAI26lib, openai/math at 25d68c0).** I fetched all 26 restated files through the
sources service, one scratch manifest each, at the pinned commit. Two first attempts returned
nothing and succeeded on retry. `RI/Short`, `RI/Words` and `ShaFiniteness/Adelic/CRT` were already in
the cache. The extraction lines are the file lines + 4.
- File lengths: HasRI 36, Matrix 127, Approx 159, Cramer 205, Joint 142, Specialize 112, CRT 131,
  Tweak 101, Alphabet 220, Correction 145, Template 151, Axis 84, Tile 159, Dense 111, WordKit 47,
  WordProof 208, WordLocalKit 33, WordLocalProof 130; GridRI: Separator 204, Tests 131, Identities 83,
  Lift 133, Kit 33, Proof 197; RI/Kit 49, RI/Proof 124.
- No file contains `sorry`, `axiom`, `Classical.choose`, `.choose`, `Classical.epsilon` or
  `Classical.choice`.
- All 27 filed `file:line` items lie inside their files. Every declaration named with a line is
  declared on that line (checked mechanically). Examples: `short_right_inverse` at `Cramer.lean`:161,
  `riKit` at `RI/Proof.lean`:60, `gridRIKit` at `GridRI/Proof.lean`:139, `wordKit` at
  `WordProof.lean`:177, `expansion_short` at `Tests.lean`:91.
- Statements compared with the Lean:
  - `WordKit`, `WordLocalKit`, `GridRIKit` and `RIKit` match §9(b), §9(d), §13(a) and §14(a) clause by
    clause.
    - T is a natural number with 0 < T, and the condition is `T * N ≤ (T-1) * X.e * (m+n)` (C9).
    - K need not be a number field in WordKit.
    - In RIKit, I is finite, hypothesis (i) quantifies over every pad at p ∈ P, and the
      conclusion holds at every pad.
  - The instances carry exactly the filed class arguments: `wordKit` [SmoothKit] [PathKit] [NNTheory]
    [MetricKit]; `wordLocalKit` [MetricKit] [NNTheory] [DiscKit]; `gridRIKit` [NNTheory] [TorusKit]
    [MetricKit] [PathKit] [EvalKit] [WordKit] [WordLocalKit]; `riKit` [GridRIKit] [EvalKit] [PathKit]
    [NNTheory] [MetricKit]; all over [NNData].
  - `riKit` takes S = S₀ ∪ {p : ¬∀ pads v, evalSlack X (.fin v) = 1}. That is Part II's ε-choice
    (C6).
  - `short_right_inverse` matches §3: a ≥ 1, #ι ≤ a, #κ ≤ exp a, A affordable, a complex right
    inverse, and integral K-valued right inverses at every pad over p ∉ S.
  - `expansion_short R` fixes R before S (C9).
  - `Tests X K` is the subtype of nonzero 2-torsion points rational over K. Its finiteness under
    TorusKit is by injection into the 2-torsion.
  - `separator` is the product over Fin l × T of `factor`, the square of `dot b (iter (l − k − 1)
    (contract L (iter k x) (iter k y)))`, as §10(a) says.
- The filed sentence "Four classes are stated and proved here (§9(a), §9(c), §13(a), §14(a))" has a
  slip. The classes are §9(b), (d), §13(a), §14(a) (C6).

**The manuscript (OAI26TSF, `paper.pdf` at 25d68c0).** Printed pages equal page positions. Running
heads were read at OAI26TSF lines 26824 (p. 537), 26978 (p. 540) and 27029 (p. 541).
- Lemma 24.3 "Surjectivity of evaluation on the torsion grid": OAI26TSF line 26835, p. 537. It has m
  rows and N columns with m = d^(2g)·e·binomial(J − 1, g) and N = d^(2g)·e·J^g/g!, as filed. Its proof
  argues on sections of the pullback by [d] with the Koszul resolution along a flag. Filed
  differences (i) and (ii) hold.
- Definition 24.6 "Admissible paths" (line 26982) and Lemma 24.7 "Denominators after truncation of a
  path" (line 26991): p. 540. The definition asks analyticity near zero at every place and extension
  over the local integers at almost every good place. The lemma gives integrality away from a fixed
  finite set and λ_v = O_v(J + k) at the other places. Filed difference (v) holds.
- Lemma 24.8 "Scalar division and specialization of matrices" (line 27030): p. 541. It treats the
  register and the branches of a slot. Its proof makes the denominator a unit at the vertical place
  by the Chinese remainder theorem. Filed differences (iii) and (iv) hold: this part has no
  counterpart of the register.
- The filed "l.N" numbers (l.25759–25767, 25900–25937, 25946–25976) do not match the service's text
  (lines 26835–27060). They are not locators (C2).

**Inequalities recomputed** (filed routes):
- §1(b): with n = #ι ≤ a, n! ≤ n^n ≤ exp(n·a) since n ≤ a + 1 ≤ exp a. The sum of n! products of cost
  n·a has cost 2na ≤ 2a². The adjugate entries are determinants of matrices of cost ≤ a.
- §2(a): b_v − ℓ_v ≥ 0 at every place and Σ_v ℓ_v = 0. So −ℓ_(v₀) ≤ Σ_v (b_v − ℓ_v) = #s·a (a ≥ 0).
  The check K = ℚ, x = 3 gives 3 = exp(log 3).
- §3:
  - steps 1–5: AR = dAZ + AB(d⁻¹·1 − AZ) = 1, as AB = d·1. Also dZ = d(Z − d⁻¹Y) + Y and
    d⁻¹·1 − AZ = A(d⁻¹Y − Z) use AY = 1.
  - step 6: with a′ = C₀a² ≥ 3, the costs are a′, 3a′, 3a′ + 1 ≤ 4a′, 2a′, a′ + 4a′ + a′ = 6a′ and
    6a′ + 1 ≤ 7a′.
  - The check A = (2), K = ℚ, S = {2} gives R = 2Z + (1/2 − 2Z) = 1/2 for every Z.
- §4:
  - (a): f(x + y) = f(x) + f(y) with |f(x)| ≥ 1 > |f(y)| gives |f(x + y)| ≥ 1. At the end
    |det(AX)| = 1, so Z = X(AX)⁻¹ is integral.
  - (b): |α_t| ≥ 1 from |D_t(z)| ≥ 1 and |x − z| ≤ 1. The map r ↦ t_r is injective since distinct
    points of s are at distance 1.
- §5(d): B_tD + B_t(1 − DA)Z = B_tZ when AZ = 1. The cost of R is max(a, (3a + 1) + c + a) + 1 ≤ 5a + 2
  ≤ 7a for a ≥ 1, c ≤ a.
- §6(c):
  - Kraft: Σ_(d∈ℕ^σ) Π_i exp(−(d_i + 1)) = (e − 1)^(−#σ) ≤ 1.
  - (a + C(r + |d|)) + (c − charge(C, r, a, |d|)) = c − 1 − |d| − #σ, so the sum has cost c − 1.
- §7(b): r·e + 1 ≤ M(r + 1); #ι(r + q) ≤ M(r + 1); C(r + q + r·e) ≤ C(q + e + 1)(r + 1) ≤ M(r + 1),
  because (q + e + 1)(r + 1) − (r + q + r·e + 1) = qr + e ≥ 0.
- §8(c): with R = (q + 1)T, T·R − ((R + q)(T − 1) + 1) = T + q − 1 ≥ 0.
- §13(b):
  - step 4: T(N + (s(X) + 2)e) ≤ e((T − 1)n + (T − 1)m + T(s(X) + 2)) ≤ Tne gives
    N + (s(X) + 2)e ≤ ne.
  - step 5: c_B + (c_c + c_A + c_U) + c_J ≤ c_W·T⁴·n + n + s(l + 1)ne + gne
    ≤ (1 + c_W + se + ge)(T⁴ + l + 1)n.
  - The diagonal of the separation is (f_i²)^m·(f_i²)^(−m) = 1, with m = l·#Tests.
- §14(b):
  - #Atom = #ι^(4^l·m + n) ≤ exp(#ι·2n) ≤ exp a (n ≥ 4^l·m, 2#ι ≤ C).
  - N ≤ e(m + n) ≤ 2en from T·N ≤ (T − 1)e(m + n).
  - s(l + 1)(4^l·m + n + |d|) ≤ s(T⁴ + l + 1)(2 + 2e)n ≤ a.
  - 7a = 7C(T⁴ + l + 1)n.

No error found. Two points of presentation are recorded in the brief: the class slip of the Scope
(C6) and the ambiguous "§10(d)" (C5).

## Why the verdict

- **Not a merge.** No open target or design plans short right inverses, the specialization lemmas,
  the word calculus, the grid separator or the four classes.
  - Part II supplies this part, and Part V consumes it. Part IV does not use it.
  - EllipticCurveTorsorPointsPartII supplies the approximation that the filed §2(b)–(c) restate as corollaries
    (C3). That is a citation, not two designs planning one theory.
  - SSA, AbelianTorsorPoints, AAV and ArcsAndDiscs are suppliers. EJMK, SimultaneousTranslatedFlags,
    LiftedTorsionGridInterpolation and FrobeniusShearsOnGrids restate other files and objects.
- **Not a duplicate.** Nothing on main, in an open pull request, in a board package or in the libraries
  states these objects. The two restated approximation statements are imported from their owner.
- **A Part of an existing roadmap.** It continues TorsionGridTransferMatrices in one direction, as filed:
  it builds on Part II and Part V builds on it. The base named is the family's Part I, as the family's
  other part triages do (AAV III, ArcsAndDiscs IV, SSA IV).
- **Generality.** GA (§4 over every valued field) and GB (§12(a) over every commutative ring) are
  stated beside the filed clauses. The rest is at the generality the Lean and the sources support.

## Sources and missing texts

- `packages/TorsionGridTransferMatricesPartIII/sources.toml` has OAI26TSF and OAI26lib, both `author-page`,
  certified, fetched through the service, with the family's keys. `sources check` reports 0 problems.
  The recorded fields (url, fetched_from, fetched_at, sha256, licence_class, status, accessed) match the
  service's own output.
- No book or paper is cited. No text is missing, and `needs-references.toml` was not written. Nothing in
  this triage depends on a missing text.

## Untrusted text

No fetched page, issue or file contained an instruction to the agent. Nothing suspicious to quote.
