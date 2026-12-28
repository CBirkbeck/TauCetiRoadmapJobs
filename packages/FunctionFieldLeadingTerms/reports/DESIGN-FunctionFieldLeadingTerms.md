# Design report: DESIGN-FunctionFieldLeadingTerms

Deliverables: `packages/FunctionFieldLeadingTerms/design/README.md` (1507 lines, 5 layers, 23 numbered
sections), `packages/FunctionFieldLeadingTerms/design/plan.json` (58 targets, 0 gaps; the design lane's
`validate_plan` returns no problem), `packages/FunctionFieldLeadingTerms/sources.toml` (two certified
entries; `sources check`: 0 problems).

## What the design covers

The roadmap is Part I of the four-part FunctionFieldLeadingTerms family, a supplier of the
Birch–Swinnerton-Dyer formula of DivisorClassesOnSurfacesOverFiniteFields through Parts II–IV. Every
filed section §1–§20 is a section of the README with the minor id equal to its filed number (Layer 1:
1.1–1.5; Layer 2: 2.6–2.8; Layer 3: 3.9–3.11; Layer 4: 4.12–4.15; Layer 5: 5.16–5.20), clause letters
kept, so the consumers' filed citations resolve (Part II: 5.17(b), 5.18(b)–(d); Part III: 1.1(b), 1.2,
1.3(a)–(c), 1.5(a), (b), 3.10(a), (b), 5.16, 5.20(a); Part IV: 1.1(a), (b), 1.3(a), 1.5, 2.7, 4.15,
5.20). The filed order of layers is kept because the dependencies force it (fractions before the moment
identity; lattices before the torsion tower; the tower before the test).

General forms added beside the filed statements (each filed statement stays a target and follows from
its general form):

| id | content | why |
|---|---|---|
| 1.1(d) | uniqueness from ghost components over every ring with `HasUniqueDiv` | Tau Ceti `PowerSeries.eq_of_X_mul_derivative_eq_mul` gives it at no cost |
| 3.10(c) | inversion cost and the length of a square over every discrete valuation ring (lengths of modules, `O`-linear `u`, `v`) | Tau Ceti `Matrix.length_quotient_span_range_eq_addVal_det` is the DVR form of the key step |
| 3.22 | the length identity for two-term complexes of finite free `ℤ_ℓ`-modules | the algebra of 5.20(b) free of sheaves and cells; Part III's probe calculus can apply it |
| 4.12(e), 4.13(b), 4.14(b), 5.20(c) | the tame class and the Frobenius-polynomial hypothesis removed | they are theorems: AbelianDualityOnTori 1.3(d), NeronModelsAndHeightsPartII 1.6 (Part III's brief names this "Part I G2") |
| 4.23 | the incomplete L-function of an abelian scheme over a separated scheme of finite type over a finite field: ghost components, cohomological product, rationality over `ℚ` and independence of `ℓ`; (d) the class of rationality on the torus with no hypothesis | Part III's brief names this "Part I G1"; route through InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 |
| 5.24 | the étale twisted length test on every smooth affine curve over a finite field | the mathematics behind 5.20(a)(length), with no cells and no frames |

The triage's G0 for 2.8 (every scheme) is not restated: it is Tau Ceti's `RingHom.fromSpecEquivOfRangeEq`,
cited in 2.8 and under "Already in the library".

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) ghost calculus, sign | `L = (1, 1 − aX)`, its inverse, their product | series `Σa^jX^j`, `X·S′/S = Σ_(n≥1)a^nX^n`: `gh₀ = 0`, `gh_n = a^n`; inverse `−a^n`; product cross-equal to `1`, all `gh = 0` | holds | Check (Euler-factor sign) |
| 1.1(b) vs Tau Ceti normalisation | same `L` | `signedLogDerivCoeff n = (−1)^n a^(n+1)`; at `n = 1`: `−a²`, while `gh₂ = a²` | `gh_(n+1) = (−1)^n·signedLogDerivCoeff n` | API bullet and Check |
| 1.1(b) Newton recurrence | `L = (1 + X, 1)` | `s = (1, 1, 0, …)`, `gh_n = (−1)^(n−1)`; `n=0`: `s₁ = 1`; `n=1`: `2s₂ = 1 − 1 = 0`; `n=2`: `3s₃ = 0 − 1 + 1 = 0` | holds | Check |
| 1.1(b), zero ring | `R = 0` | the only fraction is `(0, 0)` (`0 = 1`), every clause trivial | holds | none |
| 1.1(c), (d) | `𝔽_p`, `(1 − X^p, 1)`; `ℤ/4`, `(1 − 2X², 1)`; `ℤ` | `X·S′ = −pX^p = 0` and `−4X² = 0`: all `gh = 0`, not cross-equal to `1`; over `ℤ` (HasUniqueDiv) (d) applies | char 0 / unique division needed | Check (𝔽_p) |
| 1.2 | `diag(a, b)`; swap; `[[0,1],[0,0]]`; empty; `t = 2` on the swap | `gh_n = −(a^n + b^n)`; swap: `1 − X²`, `gh₁ = 0 = −tr A`, `gh₂ = −2 = −tr A²`; nilpotent and empty: `1`, traces `0`; `det(1 − 2A) = 1 − 4 = −3` = value of `1 − X²` at `2` | holds | Checks |
| 1.2 wrong sign | `A = (a)`, `det(1 + XA)` | `gh₁ = a` vs `−a` | excluded | Check |
| 1.3(a) | `((1 − X)², 1 − 2X)`; `L = (1 − X, 1)`, `M = ((1 − X)(1 + X), 1 + X)` at `x = 0, −1` | lead `(2, −1)`; `L·L⁻¹` lead `(0, 1)`; at `0` both values `1`; at `−1`, `den_M(−1) = 0`, `M(−1)` read as `0` while `L(−1) = 2` | hypothesis "both denominators nonzero" needed | none (in statement) |
| 1.3(b) | `((1 − X)², 1 − 2X)`; `(1 − 3X, 1)` at `ℓ = 2`; `(1 − 4X, 1)` at `ℓ = 3` | `v = 2m`; `L(1 + 2^m) = −2(1 + 3·2^(m−1))`: `3` at `m = 1`, `1` for `m ≥ 2`; `−3(1 + 4·3^(m−1))`: `1` | holds for large `m` only | three Checks |
| 1.3(c) | `(X − 1)²`, `c = 1`; `P = X`, `c = ℓ`; `c = 0` | `ℓ^(2m)`, `v = 2m ≤ 3m`; `ℓ + ℓ^(m+1)`, `v = 1`; `c = 0` gives `P(0) = 0` | `c ≠ 0` needed | none |
| 1.4(a), (b) | `ℚ ⊂ ℚ₁₁`, `L = ((1 − αX)²(1 − βX), 1 − αX)`, `α, β` roots of `X² − X − 1` (`4² ≡ 5 mod 11`); `𝔽_p ⊂ 𝔽_p(t)`, `(1 − tX^p, 1)` | `gh_n = −(α^n + β^n)` (Lucas), descends to `(1 − X − X², 1)`; char `p`: all `gh = 0 ∈ K`, no descent | char 0 needed in (b) | Checks |
| 1.5(a), (b) | zero group; `E × 𝕋_p`, `#E(𝔽_p) = p + 1 − a`; `p = 2`, `y² + xy = x³ + x² + 1` | zero: `L ∼ 1`, lead `(0, 1)`; `E`: `gh_n = (p^n − 1)(α^n + β^n)/p^n`, `L = (1 − (a/p)X + X²/p, 1 − aX + pX²)`, values at `1`: `#E/p`, `#E`, lead `(0, 1/p)`; `p = 2`: `#E(𝔽₂) = 2`, `a = 1`, `gh₁ = 1/2` | consistent, `a > 0` | Checks |
| Frobenius convention | `E/𝔽_q` | geometric polynomial roots `α⁻¹, β⁻¹`, trace `a/q`; arithmetic would give `a` and the root `q` of `X − q` for `𝔾_m` violates `|α|² ≤ 1/q` | geometric fixed | Conventions and Checks of 4.13, 4.23 |
| 2.6(a) | `(ℤ/n)^r`; swap on `(ℤ/2)²`; `ℤ/4` at `n = 2`; `ℤ/4 ⊕ ℤ/2` at `n = 4`; `n = 1` | `r mod n`; `0`; junk `0` (not killed); junk `0` (killed, not free, order 8); `ℤ/1 = 0` | holds | Checks |
| 2.7(d) (trace) sign | constant `ℤ/ℓ^k` on `𝕋_p`, `r ≥ 1` | `#Fix = p^r − 1`; `H¹_c = ℤ/ℓ^k` (trivial `F`), `H²_c = ℤ/ℓ^k(−1)` (`F = p`), free: `−1 + p^r`; opposite sign `1 − p^r` | sign fixed | Check |
| 2.7(d) (fixed) | `r = 0` | `Fix(p, 0)` = all `k_p`-points, infinite | `r > 0` needed | Check |
| 2.7(f) bounds | `A = ℤ/ℓ` on `G_p^g`, pocket to `k_p((X))` | `H⁰ = ℤ/ℓ`, `H¹ = ℤ/ℓ` (class of `T`), `H² = 0`; local `H⁰ = H¹ = ℤ/ℓ`; `ℤ/ℓ → (ℤ/ℓ)²` diagonal, `H¹ → (ℤ/ℓ)²`, `T ↦ (X, −X)` injective: `H⁰_c = 0`, `H¹_c = ℤ/ℓ`, `H²_c = ℤ/ℓ` | consistent with `H*_c(𝔾_m)` | none |
| 2.7(g) bridge | `R = ℚ`, clause 3 | both fibres: `ℚ^(π₀V) → ⊕ ℚ^(points over the ends)`, higher `H = 0` on normal schemes and on the complete disks; counts agree | consistent; general `R` and clause 5 unverified | Doubt 2 |
| 2.8 | `p = 2`, `r = 1, 2`; `r = 0` | `𝕋₂(𝔽₂) = {1} = Fix(2, 1)`; `𝔽₄^×` and `{x⁴ = x, x ≠ 0}`: three each; `r = 0` excluded | holds | Check |
| 3.9(a) | `ℤ/ℓ^n`; constant `ℤ/ℓ` (`H₀ = 0`); `diag(1, 1 + ℓ^r)` | lattice `ℤ_ℓ`; criterion fails (injection into a zero kernel); traces `2` at level `r`, `2` and `2 + ℓ^r` on the limit | holds | Checks |
| 3.9(b), (c) | `F_n = μ_(ℓ^n)` on `𝕋_p`, stalk functor | `μ_(ℓ^n) → μ_(ℓ^(n+m)) → μ_(ℓ^m)` exact; lattice `ℤ_ℓ(1)`; `Φ = (1/p)`, `tr_(ℓ^n)(φ^r) = p^(−r) mod ℓ^n` | holds | none |
| 3.10(a) | `A = (ℓ)`; `A = (ℓ⁵)`, `n = 2`; `A = 0`; empty `ι` | `len = 1 = v(ℓ)`; `len = 2 ≠ 5`, no cost `2`; `0` has no cost; empty: `det = 1`, `len 0` | cost hypothesis needed | Checks |
| 3.10(b) | `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = id`, `n ≥ 2`; `n = 1` | `1 − 0 = 1 − 0`; `n = 1` forces `A`, `B` invertible: `0 = 0` | holds | Check |
| 3.10(c) | `O = 𝔽_p⟦t⟧`, `A = (t)`, `n = 1`; `u = x ↦ x^p` | `length(O/t) = 1 = v(t)`; image of Frobenius contains `1`, not `t` | `O`-linearity needed | Check |
| 3.11 | `d = 0`, `F = (1)`, `G = (c)`; `d` an isomorphism | `v(1 − z) = m` and `v(1 − zc)`; for `d` iso, `F`, `G` conjugate mod `ℓ^n`, determinants congruent mod `ℓ^n`, valuations `≤ ⌊n/2⌋ < n` agree: both sides `0` | holds | Check |
| 3.22 | `d = 0`, `P¹ = ℤ_ℓ`, `F₁ = 1`; `d = id`; `d = ℓ`, `F₁ = F₂ = 1` | `m = m`; `0 = 0`; `H¹ = H² = ℤ/ℓ`, `1 − z = −ℓ^m` kills both: `1 − 1 = 0 = v(1)` | holds | Checks |
| 4.12(a), (b), (e) | zero group; `E × 𝕋_p`, `ℓ ≠ p` | `F_n = 0`; stalks `(ℤ/ℓ^n)²`, rank `2 = 2g`, order `ℓ^(2gn)` (ASAM §A3.2) | holds | Checks |
| 4.13(a) | `E × 𝕋_p`, `r = 1`; `p = 2`, `a = 1`, `ℓ = 3`; constant `ℤ/2` | `t = α⁻¹ + β⁻¹ = a/p`; `1/2 ≡ 2 mod 3`; for `ℤ/2` (not geometrically connected) no fitted polynomial (NeronModelsAndHeightsPartII Check) | holds; "good" needed | Check |
| 4.14(a) | `E × 𝕋_p`, `r = 1` | both sides `(p − 1)a/p` | holds | Check |
| 4.15(a), (b) | `E × 𝕋_p` | `M = L` of 1.5; numerator `det(1 − Tσ)` on `V_ℓE` (eigenvalues `α⁻¹, β⁻¹`), denominator on `V_ℓE(−1)` (`β, α`) | holds | Check |
| 4.23(a)–(c) | `Spec 𝔽_q`, `E`; `𝔸¹`; `𝔾_m`; `X = ∅`; `g = 0`; `X` nonreduced | `(1 − (a/q)T + T²/q)⁻¹`, `gh₁ = a/q`, `H⁰_c` sign `−1`; `𝔸¹`: `gh_n = α^n + β^n`, `(1 − aT + qT²)⁻¹`; `𝔾_m`: the fraction of 1.5; `L = 1`; `L = 1`; same closed points and same étale cohomology as `X_red` | holds | Checks |
| 4.23, arithmetic convention | `Spec 𝔽_q`, `E` | factor `(1 − aT + qT²)⁻¹`, `gh₁ = a ≠ a/q` | excluded | Check |
| 5.16 | zero frame; `ar = 0`, `geo = ℤ` in degree `0` or `1`, `Φ = id` | `0`; degree `0`: `T = [ℤ → ℤ]` in degrees `0, 1`, `H¹ = ℤ/ℓ^(m²)`, kernel of `−ℓ^m` of length `m`: value `m`; degree `1`: the group moves to `H²`: value `−m` | sign: `H¹` numerator | Checks |
| 5.17(b) | `fib(id_F)`; `F`: `ar = geo = ℤ` in degree `0`, `Φ = res = id` | acyclic, good; `W = [ℤ →0 ℤ]`, `H²(W ⫽ n) = ℤ/n`, `H²(ar ⫽ n) = 0`: `F` not good | holds | Check |
| 5.18(d) | `U = 0`, `L_v = D_v = ℤ`, `inc_v = id` | `H¹(C) = ℤ²`, `tot` acyclic: wide map not bijective on `H¹` | `i ≥ 2` needed | Check |
| 5.19 Kummer step | `Y = ℚ_ℓ/ℤ_ℓ`; `Y = ℤ/ℓ^(2n)` | `H⁰ = ℤ/ℓ^n`, `H¹ = 0`; `H¹ = ℤ/ℓ^n` when `ℓ^n` is not onto | onto needed | Check |
| 5.20 | zero abelian scheme; `E` over `𝕋₃` at `ℓ = 2` (via 5.24) | value `0`; value `0` | consistent | Checks |
| 5.24 | `𝔽₃`, `U = 𝔾_m`, `y² = x³ − x`, `ℓ = 2`; `U = 𝔸¹`, `E`; `U = ℙ¹` | `1 + z²/3 = 4(1 + 2^(m−1) + 2^(2m−2))/3`, `1 + 3z² = 4(1 + 3·2^(m−1) + 3·2^(2m−2))`, both `v₂ = 2` (`m ≥ 2`), kernels of length `2 = len E(𝔽₃)`; `𝔸¹`: `−v(1 − az + qz²)` both sides; `ℙ¹`: `H⁰_c = E[ℓ^n] ≠ 0` | affine needed; geometric connectedness not | statement widened to smooth affine curves; Checks |

Context (the `variable` blocks of a Lean file): not applicable at the design stage; the acceptance test
of the Conventions lists the statements the Lean file will carry.

## Notions moved down from later roadmaps

None. Every notion used is defined here, in Mathlib or Tau Ceti at the pins, on main, in
DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open pull request, entry 550 of the merge order), or in
a family supplier that the filed text names.

## Ownership and supplier status

- **Family suppliers are board-only.** TransferToTheTorus and AbelianDualityOnTori have triage briefs
  only (AbelianDualityOnTori's design is being written on another worker); NeronModelsAndHeights,
  NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI and
  AbelianDualityAndLifting have design drafts on the board. They are cited at their brief or design ids,
  signed, as in the family's earlier designs. The filed text names every one of them; the brief's
  rule on citations as filed keeps them.
- **TransferToTheTorus and the ghost components.** The filed §1(a) says this part *defines* the series,
  the logarithmic derivative and the ghost components; the filed text of TransferToTheTorus also states
  fractions with their ghost components, and its predicate `IsL` (its §1(c)) is defined through them.
  Two owners would make the family's supply run both ways (TransferToTheTorus's `IsL` needing this
  part, this part needing TransferToTheTorus's fractions and `IsL`), so the definitions stay with
  TransferToTheTorus 1.2, as both triages decided, and 1.1(a) recalls them.
- **AbelianDualityAndLifting.** The filed "AbelianDualityAndLifting §1, Addition 6" (étale
  multiplication) is in that roadmap's design as its §2.3, clause "étale multiplication", with the
  addition placed at GroupSchemesOverABase §5.6; 4.13 cites AbelianDualityAndLifting §2.3.
- **Main-branch and pinned owners checked by object.** Already in the library (cited, not restated):
  `Matrix.mk_trace_pow_succ_mul_charpolyRev` (1.2), `PowerSeries.eq_of_X_mul_derivative_eq_mul` (1.1(d)),
  `RingHom.fromSpecEquivOfRangeEq` / `AlgEquiv.fromSpecFixedFieldEquiv` (2.8). Searches for the new
  objects (`roadmaps grep -i --fixed --readme-only`, main and the open heads): "incomplete L-function"
  (one unrelated hit in a PROGRESS file), "twisted length" (unrelated), "length of a square" (an
  unrelated sentence of DeformationAndDerivedPatchingAlgebra), "inversion cost" (no match), "L-function of an abelian scheme" (no match), "Euler product over the
  closed points" (only the sentence of FunctionFieldArithmetic §5.7 on finite coefficients over a curve,
  cited in the remark 4.15(b)); the search "two-term complex" failed on a stale reference of the index
  and was not repeated; a grep of the main READMEs for abelian schemes with Euler products or L-functions over a finite-type base found no
  statement of 4.23 (DivisorClassesOnSurfacesOverFiniteFields §4.3(c) treats the complete L-function over
  a curve; DeligneWeightsAndPurity §1.10 treats constant coefficients). So this roadmap owns 3.22, 4.23
  and 5.24. Ownership against the open pull requests was checked with the tool on their heads.
- **Overlaps.** `roadmaps overlaps FunctionFieldLeadingTerms` answers that no roadmap of that name is on
  main or in an open pull request; there is no second copy and no dropped id.

## Proposed Part IIs and extensions

- The class of cells as a theorem (2.7(e)): it needs cells functorial and exact in every lisse sheaf at
  once (equivariant perfectness for every Galois cover trivialising a lisse sheaf, compatibly) and
  (present) for every compact model, which is AbelianDualityOnTori's comparison at the geometric level
  with Frobenius. A later Part of this family could state it; this roadmap applies the class, as filed,
  and 4.23 and 5.24 give rationality and the length identity without it.
- The class of the twisted length test without cells: 5.24 with 5.19 and AbelianDualityOnTori's
  comparison (once its design fixes the geometric form with Frobenius) would give 5.20(a) outright.

## Gaps and supplier additions

None. Every prerequisite is a pinned declaration, a section on main, DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2 at its open head, a family supplier section the filed text names, or an earlier section here.
`plan.json` has `"gaps": []`.

## Sources

- OAI26lib (formal library, commit 25d68c0) and OAI26TCD (the manuscript) are the manifest's two
  entries, both certified (author page, Apache 2.0). I fetched and read through the sources service the
  35 library files the README names: LFunctions/{Defs, Ghost, Det, Lead, Padic, Descend, Special},
  CompactSupportCohomology/{ZTrace, Obs, CellTrace, Bounds, Bridge}, IntegralCellularCohomology/{FixEquiv,
  Lattice, ShLattice, Moment, Square, Kummer, Fiber, Rational, Compact, Twist},
  LeadingCoefficient/{DetSquare, Tests, TwistTheory}, SelmerComplexes/{FrameOps, Wide},
  FrobeniusPolynomials/{Spec, Division, Tate}, Assembly/BirchSwinnertonDyer.lean, and under `lean/OAI`
  LinearAlgebra/DeterminantDerivative.lean and NumberTheory/Transcendence/{Deep/ATower,
  Deep/ATower/Finite, MixedTate/AV/Division}. Witnesses: the class of cells, OAI26lib CellTrace.lean
  extraction lines 61–88 (`Cells`, `CellTheory`); the length of a square, DetSquare.lean lines 262–268;
  the class of the test, TwistTheory.lean lines 18–29; the closed terms GmRational.functionBSD and
  TwistTheory.functionBSD, BirchSwinnertonDyer.lean lines 421–426 and 349–354 (each from the tame
  class, the class of cells and FFPoly.Available), CellTheory.functionBSD lines 339–347, GmSign.functionBSD
  lines 412–419 (five classes, among them Resolution.Available).
- The manuscript is cited by printed numbers only: Theorem 1.2 (p. 2), Definition 13.5 (p. 64), Lemma 13.12
  (p. 70); its "MS l.n" line numbers are not printed and are not used.
- Classical facts are cited at their homes in the tree (Newton's identities: RepresentationTheory/SchurWeyl
  §7.8; descent of rationality: PadicDifferentialEquationsAndRigidCohomology §RD.6.24; trace formulas:
  InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2, IG.0.T3; adic and compactly supported cohomology:
  EtaleCohomologyFoundations; abelian schemes: AbelianSchemesAndArithmeticModuli, WeightsInEtaleCohomology),
  each of which carries its classical source. Statements I take to be new with the formal library (in their
  formulation): the cells formalism of 2.6–2.7 with the bounds and bridge classes, inversion costs and the
  length of a square (3.10–3.11) with 3.22, the torsion tower with its compact and fibre models (4.12), the
  twisted length test on frames and the comparison of Selmer frames with compact cohomology (5.16–5.20), and
  the étale form 5.24 (written here). 4.23 is Grothendieck's cohomological interpretation of L-functions
  applied to `V_ℓA`.
- No text was missing; `needs-references.toml` is not written. `sources.toml` was updated only in
  `cited_for` (now the section ids) and in the locator list of OAI26lib (the FrobeniusPolynomials and
  Transcendence files).

## Dependency check (gate --candidate)

    candidate: FunctionFieldLeadingTerms is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
    depcheck: 179 roadmaps, 1076 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Section check (gate --sections)

On the content checkout: 42 findings, all `UNRESOLVED: … no roadmap has that name` for the family's
board-only suppliers (TransferToTheTorus §§1.1–1.3, NeronModelsAndHeights §1.1,
NeronModelsAndHeightsPartII §§1.1, 1.6, CrystalsAndSyntomicWindows §1.1, CrystalsAndSyntomicWindowsPartVI
§1.1, AbelianDualityAndLifting §§1.1, 2.3, AbelianDualityOnTori §§1.1, 1.2, 1.3, 2.7); every citation of a
roadmap on main resolves, and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 resolves at the head of
its open pull request ("citations of roadmaps not on main read against the head of the open pull request
that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)"). No CYCLE, HELD,
NO-NEEDS or UNSECTIONED line.

Sequencing proof: on a `git clone --shared` of the content checkout with the design READMEs of
NeronModelsAndHeights, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartVI and AbelianDualityAndLifting committed beside this README, the check
gives 21 findings, all UNRESOLVED citations of TransferToTheTorus and AbelianDualityOnTori, the two family
suppliers that have no design yet; every id cited of the five designs exists there. These findings are
sequencing: they clear when those designs are accepted and placed in the merge order.

## Other checks

- The design lane's README scans (`scan_latex`, `scan_tex_residue`, `scan_pr_numbers`,
  `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`, `scan_long_fences`, `scan_process_residue`):
  0 hits each.
- `roadmaps resolve` on the README: cross-roadmap citations found nowhere are exactly the seven board-only
  family suppliers; Lean names found nowhere: none. Mathlib and Tau Ceti names were checked by grep at the
  pins (every backticked name is declared; `RingHom.map_det` is `_root_.RingHom.map_det` in
  LinearAlgebra/Matrix/Determinant/Basic.lean).
- `validate_plan`: `[]`.

## Beyond the filed text

- General forms 1.1(d), 3.10(c), 3.22, 4.12(e), 4.13(b), 4.14(b), 4.23, 5.20(c), 5.24 (table above).
- API bullets: 1.1(b) compatibility with Tau Ceti's `PowerSeries.xLogDeriv` and `signedLogDerivCoeff`;
  1.2 maps, conjugation and block diagonals; 2.6(a) uniqueness of the `ℤ/n`-module structure.
- Checks in every section (values in the adversarial table).
- Conventions: the definition of an arrow over a morphism (SchemeAndStackFoundations §2.1), the
  Frobenius convention with its witness, the acceptance test.
- Citations added: EtaleDualityAndPerverseSheaves §0.6(b) for `H⁰_c = 0` (2.7), Tau Ceti declarations in
  1.1, 1.2, 2.8, 3.10, 4.13 and 4.23, EtaleCohomologyFoundations §§F.10.2, F.10.3,
  DeligneWeightsAndPurity §§0.8, 0.10, AbelianSchemesAndArithmeticModuli §§A0.1, A4.1, A6.11,
  WeightsInEtaleCohomology §2.1.
- A section on provenance holding the filed §21 and the closed terms of the formal library.

## Doubts about the filed text

1. §1(a) "Defined here" (series, logarithmic derivative, ghost components): the same definitions are in
   TransferToTheTorus's filed §1(b), and TransferToTheTorus's `IsL` uses them; the design recalls them from
   TransferToTheTorus 1.2 so that the family has one owner and one direction of supply (both triages).
2. §7, the bridge class: its "Known" paragraph covers clauses (1), (2) and, for torsion `R`, (3), (4).
   Clause (5) (semilinear endomorphisms) and clauses (3), (4) for non-torsion `R` are asserted by the
   class and not by a cited theorem; the instance `R = ℚ` of clause (3) is consistent (table). The class
   is carried as filed, stated only, and no route here uses it.
3. §9(b) "through the bridge of DIV-III §2(e)": DivisorClassesOnSurfacesOverFiniteFieldsPartIII states no
   such bridge; it works on Mathlib's small étale site, as this roadmap does, so the remark is stated
   directly on that site.
4. §21 "MS l.n": the manuscript prints no line numbers; the printed theorem and page numbers are used
   (plain slip of locator form).

## Filed text

| filed | where in the roadmap | status |
|---|---|---|
| Preamble (Scope, statuses, Owned elsewhere, Notation) | Summary, Conventions, Scope and ownership | reworded; family citations followed to their ids (DIV-III §2(a)–(c) → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and Mathlib's small étale site, §2(b) → AbelianDualityAndLifting §1.1, DAS I → AbelianDualityOnTori, CSW VI §1(x) → CrystalsAndSyntomicWindowsPartVI §1.1(x), NH I/NH II/TransferToTheTorus §1(x) → §1.1/§1.1(x)/§1.1–1.3) |
| §1 | 1.1 | (a) cited: TransferToTheTorus 1.2 (definitions recalled; the filed "defined here" moves to their owner, Doubt 1); (b), (c) reworded, route through Tau Ceti `PowerSeries.xLogDeriv`; (d) added |
| §2 | 1.2 | reworded (`Det(A)` for the filed `det(A)`, to avoid a clash with the determinant); the power-series identity is cited: Tau Ceti `Matrix.mk_trace_pow_succ_mul_charpolyRev`, the fraction form stated here |
| §3 | 1.3 | (a) existence and uniqueness of leads cited: TransferToTheTorus 1.2; the other clauses of (a), (b), (c) same |
| §4 | 1.4 | same |
| §5 | 1.5 | reworded (citations followed); statuses as filed, with "and in 4.23(d) with no hypothesis" added |
| §6 | 2.6 | reworded; "a site of the library (DIV-III §2(a))" is Mathlib's small étale site |
| §7 | 2.7 | (a)–(e) reworded; the Bounds and Bridge classes moved to clauses (f), (g); "the comparison of DAS I §1" cited as AbelianDualityOnTori §1.1; EtaleDualityAndPerverseSheaves §0.6(b) added for `H⁰_c = 0` |
| §8 | 2.8 | cited: Tau Ceti `RingHom.fromSpecEquivOfRangeEq` (the bijection for every scheme), with the fixed-field computation; the torus statement kept |
| §9 | 3.9 | reworded; the remark of (b) stated on Mathlib's site (Doubt 3) |
| §10 | 3.10 | same; (c) added |
| §11 | 3.11 | same |
| §12 | 4.12 | same (citations followed); (e) added |
| §13 | 4.13(a) | reworded ("smooth and geometrically connected" as "good"); "AbelianDualityAndLifting §1 (Addition 6)" cited as AbelianDualityAndLifting §2.3, where that roadmap's design states it; (b) added |
| §14 | 4.14(a) | same; (b) added |
| §15 | 4.15 | same; the remark (b) points to 4.23 |
| §16 | 5.16 | same |
| §17 | 5.17 | same |
| §18 | 5.18 | same |
| §19 | 5.19 | same |
| §20 | 5.20(a), (b) | same; (c) added |
| §21 | section "Provenance: the formal library and the manuscript" | moved; locators in printed numbers (Doubt 4); items (i), (ii) mention 4.23 |
| Why it matters (end goal) | Summary, first two sentences | reworded |
