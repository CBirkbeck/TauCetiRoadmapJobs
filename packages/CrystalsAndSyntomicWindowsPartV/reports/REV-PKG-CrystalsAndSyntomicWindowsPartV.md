<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48393#issuecomment-8144878332 -->
Review (claude) of a94a505

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources (12 statements of OAI26lib, Proposition 48 of Stix12 with its proof, 3 places of OAI26TCD), none shared (the library is Lean code restated as prose; the proof of §R07.1.45 goes by invariant derivations, Stix's by differentials); largest share OAI26lib, all but 8 of the README's source locators; contents compared with the file list of its FrobeniusPolynomials folder: independent at the level of layers and sections (4 sections against some 15 files); the clauses (a)–(e) of §1.1 follow the files Corank, Height, VecBound, SmallFactor, CDegree, of which the Dependencies force (e) after (a)–(d) and (d) after (b).

**Research link:** the trace identity is a step of the formal proof, in the OpenAI Math Release collection (2026), of the Birch–Swinnerton-Dyer formula over global function fields given finiteness of one primary part of Ш, and rests on the structure of height-one group schemes (Demazure 1972; Stix 2012); README Summary and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed; statements read in its files), which carries all four headlines. Field: arithmetic geometry. No cited author matches the pull request's author. Lowest rung is on Tau Ceti's matrices and Witt vectors.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The height-one headline is statable at the pins for abelian varieties, and the reason the docstring gives for omitting it (no degree of an isogeny in either library) is false

   A reader of `Suggested.lean` is told three times that the libraries lack the degree of an isogeny: in the
   first "not statable" bullet ("Tau Ceti has isogenies of abelian varieties, `IsIsogeny`, and no degree"), in
   the second ("neither library has … the degree of an isogeny") and in the fourth ("the degree of an isogeny
   of commutative group schemes over a field and the coordinate ring of its kernel are absent at the pins").
   The "Acceptance test" bullet of the README's Conventions repeats it. An implementer would therefore build a
   degree that the library has, and the acceptance test omits a headline it could state.

   At the pinned Tau Ceti, `TauCeti/AlgebraicGeometry/GroupScheme/Degree.lean` defines
   `TauCeti.GroupScheme.degree` (the rank of the kernel of a homomorphism of group schemes, as a function on
   the base) and `TauCeti.GroupScheme.IsogenyOfDegree`, with `degree_pos`, `degree_comp` and
   `finrank_hom_hom_left`; `GroupScheme/Kernel.lean` has the kernel with its points
   (`kernelPointsMulEquiv`); `GroupScheme/Isogeny/Basic.lean` has `TauCeti.GroupScheme.IsIsogeny`;
   `AbelianVariety/TangentSpace.lean` has `AbelianVariety.TangentSpace` and the tangent map
   `AbelianVariety.tangentSpaceMap` at the identity; `Frobenius/Basic.lean` and `Frobenius/Relative.lean` have
   the absolute and relative scheme Frobenius (`Scheme.frobenius`, `relativeFrobeniusGrpHom`). The roadmap's own
   supplier agrees: AbelianDualityAndLifting §2.3 defines the degree over a field as the rank of `f` at the
   origin (Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`) and cites `TauCeti.GroupScheme.degree_pos` and
   `TauCeti.GroupScheme.degree_comp` for two clauses of (Isog).

   I wrote the headline of §1.1 (b) for abelian varieties as a separate statement; it elaborates against the pins
   with `sorry` as the only warning (imports `Mathlib.AlgebraicGeometry.Morphisms.FlatRank`,
   `TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace`,
   `TauCeti.AlgebraicGeometry.AbelianVariety.Isogeny.Basic`, `TauCeti.AlgebraicGeometry.Frobenius.Basic`):

   ```lean
   theorem heightOne_probe {K : Type u} [Field K] (p : ℕ) [Fact p.Prime] [CharP K p]
       {A B : AbelianVariety K} (f : A ⟶ B) (hf : AbelianVariety.IsIsogeny f)
       (hker : ∀ (T : Scheme.{u}) (hT : (p : Γ(T, ⊤)) = 0) (t : T ⟶ Spec (.of K))
         (x : T ⟶ A.toScheme), x ≫ A.toOver.hom = t →
         x ≫ AbelianVariety.Hom.toSchemeHom f = t ≫ B.zeroSection →
         T.frobenius p hT ≫ x = T.frobenius p hT ≫ t ≫ A.zeroSection) :
       (AbelianVariety.Hom.toSchemeHom f).finrank B.zeroPoint =
         p ^ Module.finrank K (LinearMap.ker (AbelianVariety.tangentSpaceMap f)) := by
     sorry
   ```

   This is the case §1.1 (d) uses. What the pins lack for the README's generality (any commutative groups
   over `k`) is only a tangent map at the identity for a homomorphism of group schemes that are not abelian
   varieties. The smallest change: state the headline in `Suggested.lean` for abelian varieties (the author
   should check the kernel hypothesis above against the wording of §1.1 (b); I quantified over schemes `T`
   where the README quantifies over rings), say in the docstring that the form for arbitrary commutative
   groups lacks only that tangent map, and correct the three docstring sentences and the README's "Acceptance
   test" bullet so that the carriers named as missing are the ones that are: universal vector extensions with
   coordinates, models, packages and comparisons for the first headline, the Frobenius polynomial `P_G` and
   the three inputs for the second. The degree is not among them. The other three headlines remain not
   statable for those reasons, which I confirmed (no crystal theory, model or `P_G` at either pin).

**Summary.** The mathematics of the package holds up: every statement, Check and worked value I recomputed
is correct, the two supplier additions are true and correctly placed, the file elaborates with `sorry` as
its only warning, and the filed text is carried without departure. One finding blocks: the module docstring
and the README say that neither library has a degree of an isogeny, which is false at the pin, and with it
the fourth headline (height one) is statable for abelian varieties and is absent from `Suggested.lean`.
There are three small corrections and two format notes, none blocking.

## C01 — §0.3 does not carry the degree headline: §1.1 (a) uses the library's local case

The Summary says that "two theorems of commutative algebra carry the first two headlines", and the module
docstring that the degree and trace headlines "rest" on the two stated theorems. For §0.4 this is so
(§2.2 (f) applies it). For §0.3 it is not: §1.1 (a) cites Tau Ceti's
`Matrix.pow_finrank_residueKer_dvd_det`, and the Dependencies of Layer 1 list no use of §0.3; the README
says so itself in §1.1 (a) and in Scope and ownership. A reader of the Summary would look for the step
that needs the non-local form and find none. Say instead that §0.3 is the general form of the bound whose
local principal case, already in the library, §1.1 (a) uses.

## C02 — In §1.1 (a) and the first headline, "if `k` has characteristic `p`" is automatic

A reduction at `p` sends `p` to `0` (`p` divides `p`), so its target field has characteristic `p`; the
second claim of §1.1 (a) and the Summary's "`k` a field of characteristic `p`, `π : R → k` a reduction at
`p`" carry a hypothesis that the others imply. It misleads only in suggesting that a reduction at `p` onto
a field of another characteristic exists. One clause ("then `k` has characteristic `p`") would settle it.

## C03 — Scope and ownership describes what TransferToTheTorus "treats", and no text of that roadmap can be read

The second paragraph of Scope and ownership says that TransferToTheTorus treats trace sums of abelian
schemes over the points of the torus. That roadmap is on no branch of the roadmap repository, in no open
roadmap pull request and not in the merge order; on the board it has a filed target and a triage, no
design. Say that it is a planned roadmap whose subject, by its filed target, is those trace sums, and keep
the sentence that this roadmap takes nothing from it. (The filed citation of its §1(c) is handled
correctly: the finite sum is written out in §2.2 (e).)

## N01 — The `*Needs:*` lines name the six family roadmaps without section ids, and the two added sections by layer and description

The ids stand in each layer's `### Dependencies`, clause by clause, and the section check passes. When the
family's roadmaps and the two additions can be resolved, the signed ids (`CrystalsAndSyntomicWindows
§§2.3 (e), 2.3 (h)`, `AbelianSchemesAndArithmeticModuli §A6.44`,
`FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45`) belong on the `*Needs:*` lines, split by clause
where the clauses of §1.1 and §2.2 need different things.

## N02 — The References entry for OAI26lib lists fewer files than the manifest's locator

The manifest names KernelAlgebra, TanOver, API and MixedTate/AV/LieMap; the README's entry does not. One
list would do for both.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 and its Lean form | `[[2,1],[2,3]]` over `ℤ`, `𝔪 = 2ℤ`; `N = 0`; `diag(1, p)`, `diag(p, p)` over `ℤ_p`; a field, `𝔪 = 0` | reduction `[[0,1],[0,1]]` of rank 1, `det = 6 − 2 = 4 ∈ 2ℤ`; `det = 1 ∈ 𝔪^0 = R`; `p ∈ 𝔪`, `p ∉ 𝔪²`, `p² ∈ 𝔪²`; singular gives `0 ∈ (0)`; route: `det M · det Z ∈ 𝔪^(N−r)` and `det Z` a unit of the local ring `R/𝔪^(N−r)` | true, exponent sharp; `Fintype.card n − rank` has no junk value since rank ≤ card | none |
| §0.4 and its Lean form | `P = Q = 1`, `F = 0`; `deg Q ≥ 1`, `F = 0`; `R = ℤ_p`, `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X`; `R = W(κ)²`, `s(x, y) = (F y, x)` | empty Sylvester determinant `1`; `Res(Q, 0) = 0^(deg Q) = 0`, not tested; `Res(Q,F) = p`, `Res(P,F) = 1 + p`, `p ∤ 1 + p`; `1/p ∉ ℤ`; fixed points `x = F(y), y = x`, i.e. `(x, x)` with `F x = x`; kernel of `ι` is `0` since `p^k ≠ 0` in `R` | true; each hypothesis used; natural degrees of `F` agree in `ℚ`, `ℤ_p`, `R` (characteristic 0) | none |
| §A6.44 (added unit) | `P = X + p`, `Q = X`, `F = T + p²`; `P = X`, `Q = X − 1`, `F = T − 1 + p`, also `p = 2`; `P = X − p`, `Q = X`, `F = T + p²`; proof steps | `|p² − p|_p = p⁻¹ > p⁻² = |p²|_p`; `|p − 1|_p = 1 > p⁻¹`; `|p² + p|_p = p⁻¹ > p⁻²`; `∏(F(b_i) + y)` is monic of degree `deg Q` in `y`, so vanishes for at most `deg Q` values `y = p^N`; after cancelling `d`, the hypothesis for `(P₁, Q₁)` holds where `Res(Q, F) ≠ 0` and extends by the same perturbation | true; the one-sided hypothesis fails for each wrong `P` tried | none |
| §R07.1.45 (added unit) | `α_p`, `μ_p` (`u = X − 1`), trivial group, `k[X]/(X^(p²))`, Frobenius kernel of unitriangular `3 × 3` | `(r, order) = (1, p), (1, p), (0, 1)`; `(1, p²)` with `X^p ≠ 0`; `(3, p³)`, `Δ(z) = z⊗1 + 1⊗z + x⊗y` not cocommutative; step (iv): `(id ⊗ d)∘Δ` is a derivation because `(id ⊗ ι)∘Δ = id`, and `∂(X^a)/∂X = aX^(a−1) ≠ 0` for `1 ≤ a < p` | true, also for non-commutative `N`; height one needed | none |
| §1.1 (a) | `ℤ_(2) → 𝔽_2`, `ℤ → 𝔽_2`, `n = 3, 8`, `d = 2`; `R = k` | `4 = 3·(4/3)`; `3 ∤ 4` in `ℤ`; `8 ∤ 4`; for `R = k`, `p = 0` and the claim reads `det M = 0` when the kernel is nonzero | true; locality needed for the second claim; characteristic `p` automatic | C02 |
| §1.1 (b) (headline) | `id`; `Fr` on an elliptic curve; `[p]` ordinary and supersingular; `[2]` over `ℚ` | `1 = p^0`; `p = p^1`; `deg [p] = p² ≠ p^1` with `e^p = e ≠ 0` or `u^p ≠ 0` in `k[u]/(u^(p²))`; `4 ≠ p^0` | true; both hypotheses needed; statable at the pins | R01 |
| §1.1 (c) | ordinary `E/𝔽_p`, `f = [p]`, `[p²]`; `id`; supersingular `[p]` | `#ker = p ≤ p^1` (`f_vec = p = 0`); `p² > p` with the kernel not killed by `p`; `1 ≤ 1`; `1 ≤ p` | true, bound attained | none |
| §1.1 (d) | ordinary `E`, `f = [p]`; `f = Ver` | `q` with kernel `ker Fr`, `deg q = p ≤ p^1`, `r = Ver`; `q` with kernel `ker Ver`, `p` points killed by `p`, `r` an isomorphism | both alternatives occur; `deg q = 1` excluded in each case | none |
| §1.1 (e), (f) (headline) | `[n]`, `g = dim A`; `g = 0`; Verschiebung; kernel comparison | `det(n·1_(2g)) = n^(2g) = deg [n]`; empty determinant `1`; `det(P·E) = unit·p^g`, `deg Ver = p^g`; `dim coker Θ = dim ker Θ` (equal dimensions `2g`), `coker Θ → coker Tan f` onto | true; divisibility is an equality on `[n]` | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `X − 1` | `det = 1 = i·(−i)`; `det[[−1,−1],[1,−1]] = 2 = (i − 1)(−i − 1)` | no sign | none |
| Frobenius normalisation, §2.2 (b), (f) (headline) | `y² = x³ + x + 1` over `𝔽_5`; `g = 0` | counts over `x = 0..4`: `2, 0, 2, 2, 2`, `#E = 9`, `a = −3`; `P_E = X² + (3/5)X + 1/5`, `b_E = X² + 3X + 5`; `π̂ = −3 − π`; `b_G(0) = q^(2g)·q^(−g) = q^g`; empty case `χ = 1` | consistent; `v` is the dual of Frobenius | none |
| §2.2 (c) | `B·D`, `D·B` by (C2); the curve above | `c(o,x)(v∘a)·c(x,o)(a⁻¹) = c(x,x)(v)`, `c(x,o)(a⁻¹)·c(o,x)(v∘a) = c(o,o)(a⁻¹va)`; exponents as in `Matrix.charpoly_mul_comm'`; `π² = −3π − 5 ≠ 5` | true | none |
| §2.2 (d) | `V = [[1,T],[T²,0]]` at 500 random integer triples; `Ψ²`; (C4) at `x = t_a`, `y = t_(a^p)` | forward minus reverse trace equals `(y−x)(z−x)(z−y)` in all 500; `Ψ²(y) = e_a(V)e_(a^p)(V)σ²(y)`; `σ_W∘e_a = e_(a^p)`, `Frob∘ev_a = ev_(a^p)`, so `c(t_(a^p), t_a)(Ver) = e_a(V_m)` | order as in the formal library's `orbitProd`; directions agree with Part IV (C4) | none |
| §2.2 (e), (g) (headline) | constant family of the curve, `k = 𝔽_5`, `𝔽_25` | `5·4·(−3/5) = −12 = 4·(−3)`; `#E(𝔽_25) = 27` by direct count, `25·24·(−1/25) = −24`; without `p^d`: `−12/5`; `det O = p^(dg)·∏ e(det P)` and the `u/σ(u)` factor telescopes to `1` | identity and normalisation hold | none |
| Lean context | both declarations | every hypothesis is a binder of the declaration itself; no `variable` block; elaborated types compared with §0.3 and §0.4 | match | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli Layer A6 (§A6.44, added) | unit of this package; A6.43 is the layer's last unit on main, A6.44 free and unmentioned | yes | N01 |
| 1.1 | CrystalsAndSyntomicWindows (§§2.3 (b), (e)–(i), 3.4, 3.4 (a), 3.4 (b)) | yes, in its package text on the board | yes | `L_f` is `f_vec`; headline (1) of §3.4 is (AS) |
| 1.1 | CrystalsAndSyntomicWindowsPartIII (§3.3 (d)) | yes, accepted design | yes | both tangent facts |
| 1.1 | CrystalsAndSyntomicWindowsPartIV (§3.4 (g)) | yes, accepted design | yes | (C1)–(C3) |
| 1.1 | AbelianDualityAndLifting (§§1.1 (g), 2.3) | yes, accepted design | yes | the six clauses of (Isog) are there; the degree is Mathlib's rank at the origin (R01) |
| 1.1 | AbelianDualityAndLiftingPartII (§§1.1 (b), 1.2 (c), 3.5 (e)) | yes, accepted design | yes | model fields as in the Conventions |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, main | yes | kernel finite locally free of rank the degree; torsor under the kernel |
| 1.1 | SchemeAndStackFoundations §§3.8 and 4.1 | yes, main | yes | `invariant_differentials`; `etale_iff_formallyEtale` |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1 (§R07.1.45, added) | unit of this package; R07.1.44 is the layer's last unit on main | yes | N01 |
| 2.2 | CrystalsAndSyntomicWindows (§§1.1 (c), (e), (f), 2.3 (b)) | yes | yes | `ev_u` there is `e_a` here, `a_W` is `σ_W` |
| 2.2 | CrystalsAndSyntomicWindowsPartIV (§§3.4 (e), (g)) | yes | yes | naturality `φ(P_(s,σ)) = P_(φ∘s,σ′)`; (L3) invertibility; (C4) |
| 2.2 | AbelianDualityAndLifting (§2.3) | yes | yes | (surjectivity criterion), (rank) |
| 2.2 | AbelianDualityAndLiftingPartII (§§1.1 (a), 1.2 (e), 3.5 (e)) | yes | yes | (iv) dagger-finiteness; (UV) for a principal ideal domain; (Mod), field clause |
| 2.2 | NeronModelsAndHeightsPartII (§1.1 (a)–(c)) | yes, accepted design | yes | fitted polynomial, trace, theorem (i)–(vi), hypothesis for good groups |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.9 | yes, main | yes | second lemma, `det G(M) = ∏ G(a_i)` |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes, main | yes | no perfectness needed there |
| A6.44 | AbelianSchemesAndArithmeticModuli §A6.9 | yes, main | yes | the two-sided lemma it stands beside |
| R07.1.45 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | yes, main | yes | `F_G` for commutative groups |
| R07.1.45 | SchemeAndStackFoundations §0.29 | yes, main | yes | relative Frobenius with no group or finiteness hypothesis |

## Verified sound

- Elaboration: `lake env lean packages/CrystalsAndSyntomicWindowsPartV/Suggested.lean` from the content
  checkout: two warnings, both `declaration uses 'sorry'`; no `set_option`, no sorried data, three Mathlib
  imports, no roadmap or package import.
- Padding probe on both sorried theorems with `simp`, `rfl`, `infer_instance`, `exact?`, `aesop` and
  `exact Matrix.det_mem_prod_col_ideals _ _ (by simp)`: none closes either. No padding.
- Headline theorems: four in the Summary. Three are not statable at the pins for the carriers the docstring
  names (confirmed absent); the fourth is R01. The two stated theorems are §0.3 and §0.4.
- Library declarations opened at the pins (all exist under the names the README gives). Tau Ceti:
  `Matrix.pow_finrank_residueKer_dvd_det` (LinearAlgebra/Matrix/ResidueKernel.lean), `Matrix.rank_map`
  (LinearAlgebra/Matrix/Rank.lean), `Matrix.det_mem_prod_col_ideals`
  (LinearAlgebra/Matrix/Determinant/IdealDivisibility.lean), `Matrix.det_aeval_eq_resultant`
  (LinearAlgebra/Matrix/Charpoly/Resultant.lean), `TauCeti.formallyEtale_iff_bijective_mapBaseChange`
  (RingTheory/Kaehler/FormallyEtale.lean), `TauCeti.WittVector.padicConstants`,
  `padicConstants_injective`, `frobenius_eq_self_iff`, `exists_padic_charpoly`
  (RingTheory/WittVector/PadicConstants.lean), `TauCeti.Dagger.weakCompletion`
  (RingTheory/Dagger/WeakCompletion/Basic.lean), `TauCeti.DeltaRing.IsFrobeniusLift`
  (RingTheory/DeltaRing/Basic.lean), `TauCeti.derivationLinearEquivTangentKer`
  (Algebra/AlgebraicGroup/Tangent/Basic.lean),
  `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` (NumberTheory/Padics/ResultantRecognition.lean;
  two-sided, monic tests, as the unit says). Mathlib: `Matrix.exists_rank_normal_form`,
  `Matrix.charpoly_mul_comm'`, `Matrix.charpoly_mul_comm`, `Matrix.charpoly_map`, `Matrix.trace_mul_comm`,
  `Matrix.trace_eq_neg_charpoly_coeff` (nonempty index), `Polynomial.resultant_eq_prod_eval`,
  `Polynomial.resultant_map_map`, `Polynomial.resultant_mul_left`, `Polynomial.aeval_algHom_apply`,
  `exists_prime_orderOf_dvd_card`, `WittVector.frobeniusEquiv`, `WittVector.instIsDomain`, `PadicAlgCl`.
- Duplication by object: no rank form of the determinant bound over a non-local ring or non-principal
  ideal in Tau Ceti (`det_mem_pow_card`, `pow_card_dvd_det` are entrywise) or Mathlib; no one-sided
  resultant recognition and no structure theorem for height-one group schemes in any roadmap on main or
  open (searched by object); neither added id is taken or mentioned in its supplier, and no other package
  or pull request adds it.
- The two additions: each belongs to its supplier and layer, is stated in the supplier's generality, takes
  the form of the layer's last unit, carries a needs line and no record line; §R07.1.45 cites sources only
  at locators this README gives; §A6.44 derives its statement in its route.
- Sources, the sampled targets: §0.3 (Corank.lean, `corank`: the local case with `ϖ = p`, as the README
  says), §0.4 (Recover.lean, `frobenius_recovery`: domain, injective `i`, `s`, `j`, a natural number, as
  the README says; `recovery` is the one-sided lemma), §1.1 (`cast_dvd_power`, `degree_height` with `k`
  finite and the inequality, `vec_bound`, `smallFactor`, `fieldRep`, `field_div`, `detDiv`), §2.2
  (`det_matrix`, `criterion`, `VCondition`, `fibreTrace`, `orbitProd`, `realize_one`, `orbit_succ`,
  `orbit_shift`, `fixed_orbit`, `realize`, the class `CrystalTrace`, `instCrystalTrace` with its six class
  arguments, `CrystalTrace.functionBSD` in the assembly file). Stix12, Proposition 48: on the page whose
  running head prints 43, titled as cited, with lifts of a basis of `𝔪/𝔪²`; its §8.5 gives Demazure,
  Chapter II.5, as reference. OAI26TCD: Definitions 13.5 and 13.10, (13.2), Lemma 13.12 and §13.4.1 are
  where cited.
- Dependency check: `depcheck: 165 roadmaps, 1042 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Section check: `sections: 0 finding(s) against 313d6b98f063 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
  UNSECTIONED (a roadmap new to main) block)`.
- No machine path, pull-request number or `set_option` in the package's files; `metadata.toml` has
  `topic = "math.AG"` and `core = true`; every cited work is in the manifest.
- Organisation: three layers by what the trace identity needs (algebra, degree against determinant,
  traces); no layer is named after a source, and the README does not say it follows one.
- Downstream use: the crystalline trace identity §2.2 (e) (filed headline; FunctionFieldLeadingTermsPartIII
  and PartIV), 9 clauses: crystal theory → CrystalsAndSyntomicWindowsPartIV §3.4 (g); group over `𝔾` with
  universal vector extension → AbelianDualityAndLiftingPartII §1.2 (c); model over `rGW` → same §3.5 (e)
  with CrystalsAndSyntomicWindows §1.1 (c); `k`, `W(k)`, its fraction field → Mathlib; `tr(A_x)` →
  NeronModelsAndHeightsPartII §1.1 (a); fibres → AbelianDualityAndLiftingPartII §1.1 (c); `e_a` →
  CrystalsAndSyntomicWindows §1.1 (e); `O(V_m, d, a)` → §2.2 (d) with Part IV §3.4 (e); the six inputs →
  Conventions (Inputs) with their owners. Not statable in Lean: confirmed.
- Downstream use: degree divides determinant §1.1 (e), 6 clauses: local reduction → AbelianDualityAndLiftingPartII
  §1.1 (b); model → §3.5 (e); comparison → Part IV §3.4 (g); isogeny and degree → AbelianDualityAndLifting
  §2.3; `ρ_m` → §1.1 (e); inputs → Conventions. Not statable in Lean: confirmed (models, comparisons).
- Downstream use: height one §1.1 (b), 4 clauses: isogeny and degree → AbelianDualityAndLifting §2.3 and
  Tau Ceti; kernel killed by Frobenius → points, Tau Ceti `Scheme.frobenius`; `Tan f` →
  AbelianDualityAndLifting §1.1 (g), Tau Ceti `AbelianVariety.tangentSpaceMap` for abelian varieties; the
  order → §R07.1.45. Statable for abelian varieties: R01.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianVarietiesOverFiniteFields,
  BreuilKisinModules, DivisorClassesOnSurfacesOverFiniteFields and its Part II; nothing shared (the
  Frobenius endomorphism's polynomial is AbelianVarietiesOverFiniteFields §1.2's and `P_G` is
  NeronModelsAndHeightsPartII §1.1's, both cited; the height-one structure goes to
  FiniteFlatGroupsAndIntegralPadicHodgeTheory as §R07.1.45).
- Source independence: 16 passages compared with 3 sources (12 statements of OAI26lib, Proposition 48 of
  Stix12 with its proof, 3 places of OAI26TCD), none shared (the library is Lean code restated as prose;
  the proof of §R07.1.45 goes by invariant derivations, Stix's by differentials); largest share OAI26lib,
  all but 8 of the README's source locators; contents compared with the file list of its
  FrobeniusPolynomials folder: independent at the level of layers and sections (4 sections against some 15
  files); the clauses (a)–(e) of §1.1 follow the files Corank, Height, VecBound, SmallFactor, CDegree, of
  which the Dependencies force (e) after (a)–(d) and (d) after (b).
- Research link: the trace identity is a step of the formal proof, in the OpenAI Math Release collection
  (2026), of the Birch–Swinnerton-Dyer formula over global function fields given finiteness of one primary
  part of Ш, and rests on the structure of height-one group schemes
  (Demazure 1972; Stix 2012); README Summary and OAI26lib.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed; statements read in its files), which carries all four headlines. Field: arithmetic geometry. No cited author matches the pull request's author. Lowest rung is on Tau Ceti's matrices and Witt vectors.
- Filed text: 17 sections compared; departures: none. (Board issue 45405: scope and statuses, owned
  elsewhere, notation, the crystal, §1(a)–(e), additions (1) and (2), §2(a)–(e), the recovery lemma, the
  comparison, the end goal. §1(a), first claim, and §2(a) are carried as citations of Tau Ceti; the
  additions take the ids A6.44 and R07.1.45 at the ends of their layers; the citation of TransferToTheTorus
  §1(c) is carried by writing the finite sum out, that roadmap not being available as a supplier.)

## Not verifiable

- The six family suppliers were read as the accepted designs in the board checkout
  (CrystalsAndSyntomicWindows also as its package text), not at the heads of their
  package pull requests: the list of packages under review names no head for them.
- TransferToTheTorus §1(c): no design or README exists; whether its trace sum is the sum §2.2 (e) writes
  out could not be compared.
- Dem72 (paywalled, settled as uncertified): Chapter II, §5 not opened; checked only that Stix12 gives it
  as the reference of its §8.5.
- OAI26TCD printed page numbers: the places were found; of the printed numbers only that of Lemma 13.12
  (the file's page 70) was compared.
- The formal library was read as text; nothing of it was built.
- Automatic checks set aside as false positives: the eight citation leads (six family roadmaps that are
  board packages, and the two added ids A6.44 and R07.1.45).

## Source issues

- none

## For the human reviewers

- **Licence.** `eq_map_of_resultant_tests_of_fixed` in `packages/CrystalsAndSyntomicWindowsPartV/Suggested.lean`
  has the hypothesis order of `frobenius_recovery` (github.com/openai/math,
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD/FrobeniusPolynomials/Recover.lean, Apache-2.0); names, binders and hypotheses differ.
- **Licence.** Stix12 is unpublished course notes on its author's page; it is cited for one proposition,
  beside Demazure 1972, whose text was not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a94a505b525932f0856aef07a87cc89072cd83ba", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
