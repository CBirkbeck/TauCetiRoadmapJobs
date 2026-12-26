# Review of PadicFunctionalAnalysis (pull request #8480 at 872a870)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `9f030c7`. The added §1.5 (attainment of the weighted max-norm on affine subspaces, over `K` and over an extension `F`) is true as stated and its elimination route proves both statements; I recomputed the route, both Checks, the degenerate cases, the use by ActivationOfProjectedProductsPartIII §1.3(a), the placement and number, and searched the pinned libraries and the roadmaps for the same object. Accepted, with five small corrections and no format note, none blocking; the main one is that pull request #7833 adds another §1.5 to the same layer whose statement is the case `c ≡ 1` of this section's statement over `F`. Nothing is left for a human to decide.

## C01 — Pull request #7833 adds a different §1.5 to Layer 1: the second to merge renumbers its addition and its citations

Pull request #7833 (ArithmeticTensorProductFormulaPartIII) adds `### 1.5 Descent of max-norm distances` at the same place, after §1.4 and before the layer's Examples, and the two heads conflict in this README. The second to merge renumbers its addition and its citations. The description already says this and gives the order (#7833 first), so this section becomes §1.6 and the six citations of "PadicFunctionalAnalysis §1.5" in ActivationOfProjectedProductsPartIII (README lines 137, 142, 202, 614, 625 and 690–692) follow it at the rebase; left at §1.5 they would cite the descent section, which states no attainment in `K^ι`.

## C02 — The statement over `F` contains the descent statement that #7833 adds to this layer

Once both pull requests merge, two adjacent sections state the descent. The sentence "For `c ≡ 1` and a linear subspace, the statement over `F` says that the max-norm distance … does not drop" (lines 459–461) is, word for word in content, the target of #7833's §1.5 (a ring map `K → F` of fields is an extension with the induced absolute value; its `b ∈ K^m` is a minimiser on `T + span(U_i)`). The implication is strict in one direction only: with `F = K` the descent section gives `b = a` and no attainment. No consumer in this pull request uses the statement over `F`; ActivationOfProjectedProductsPartIII §1.3(a) uses attainment over `K` alone.

The section that merges second could add one sentence saying how the two relate (this section's statement over `F` implies the descent section's, cited by its id), or this section could keep attainment over `K` and cite the descent section for the comparison with `F`.

## C03 — The sentence on `c ≡ 1` names a linear subspace where the translate is meant

On a linear subspace the infimum of `‖·‖_c` is `0`, attained at the origin, so the statement applied to it says nothing. The distance from a `K`-rational vector `T` to a span `W` is the infimum over the affine subspace `T + W` (lines 459–461). The sentence would be exact as "For `c ≡ 1` and the affine subspace `T + W`, with `T` a `K`-rational vector and `W` the span of `K`-rational vectors, the statement over `F` says that …".

## C04 — The downstream consumers list does not name the roadmap that uses §1.5

A reader of this roadmap cannot tell that §1.5 has a consumer: ActivationOfProjectedProductsPartIII cites it in its §1.3(a) and under its supplier contracts, while `## Downstream consumers` (from line 1666) has no entry for it. A supplier addition may add one there, for example "ActivationOfProjectedProductsPartIII consumes §1.5 in its §1.3 (pivot steps)."

## C05 — Untouched text: some "In the pinned library" names of §§0.2, 1.3 and 4.5 do not match the pin

For a separate pull request; this change does not affect these lines.

- §0.2 (line 243, and the supplier contracts): `TauCeti.unitBallIdeal_le_jacobson_bot` is `TauCeti.unitBallIdeal_le_jacobson` at the pin (`TauCeti/Analysis/Normed/Ring/UnitBall.lean`).
- §4.5 (line 979): `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul` are unknown constants at the pin. The pinned statements are `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt` (`TauCeti/NumberTheory/Padics/Exp/Disc.lean`).
- §1.3 (from line 405): the target is proved at the pin as `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow` (`TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean`: a complete ultrametric normed field whose nonzero norms are `b^k`, a finite-dimensional ultrametric normed space, an orthogonal basis). The item keeps its statement and would name the declaration.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §1.5 over `K`, `ι = ∅` | `K^ι = {0}` | the only nonempty affine subspace is `{0}`, infimum `0` | attained at `0` | holds | none |
| §1.5, dimension 0 | `A = {v}` | infimum `‖v‖_c` | attained at `v`; the only `F`-point is `v` | holds (the induction's base) | none |
| Route inequality | general `x`, `d = y − z`, `λ = x_k/d_k` | `c_i\|x_i − λd_i\| ≤ max(c_i\|x_i\|, \|λ\|c_i\|d_i\|) ≤ max(‖x‖_c, \|λ\|c_k\|d_k\|)` | `\|λ\|c_k\|d_k\| = c_k\|x_k\| ≤ ‖x‖_c` | holds; uses multiplicativity and the choice of `k` | none |
| Route: the image | `A ∩ {x_k = 0}` | contains the image of `y`; direction loses `d` since `d_k ≠ 0` | dimension drops by 1; `(A ∩ {x_k=0})_F = A_F ∩ {x_k=0}` | induction valid over `K` and over `F` | none |
| Route: a non-maximising pivot | ℚ ⊂ ℚ₃, `c = (1, 3^(−1/2))`, line `x₀+3x₁=1`, `d = (3,−1)` | pivot `k=0` (`c₀\|d₀\| = 1/3 < 3^(−1/2)`): `(1,0) ↦ (0,1/3)`, norm `3^(1/2)` | pivot `k=1`: every point `↦ (1,0)`, norm 1 = the infimum over ℚ₃ | the maximising choice is needed and is made | none |
| First Check | ℚ trivial, `c=(1,2)`, `x₀+x₁=1` | `(1,0)`: 1; `(0,1)`: 2; `(a,1−a)`: `max(1,2)=2` | the inverse-weight norm would give 1, 1/2, 1 | true; fixes the weight convention | none |
| Second Check | ℝ ⊇ ℚ, usual absolute value, `c=(1,√2)` | `x₀ = √2(1−x₀)` gives `x₀ = √2/(1+√2) = 2−√2 ≈ 0.585786` | `\|x₀\|` increases and `√2\|1−x₀\|` decreases on `[0,1]`: unique minimiser, irrational | true | none |
| §1.5 over `F`, trivial absolute values | `K ⊂ F` both trivial | norm of a point is `max{c_i : i ∈ supp}` | an `F`-solution supported in `S` gives a `K`-solution supported in `S` (rank is field-independent) | equal | none |
| Sentence on `c ≡ 1` (C03) | ℚ ⊂ ℚ₃, `T=(1,0)`, `W=span(3,1)` | on `W`: infimum 0 at the origin | on `T+W`: `(1−3a,−a)`, infimum 1 at `a=0` (`a=1/3` gives 3) | `T+W` is meant | C03 |
| Against #7833's §1.5 (C02) | `c ≡ 1`, `A = T + span(U_i)` | a minimiser `T − Σb_iU_i ∈ K^X` has norm ≤ every `F`-residual | the descent with `F = K` returns `b = a` only | this section implies the other, not conversely | C02 |
| Consumer §1.3(a) of ActivationOfProjectedProductsPartIII | weights `c_j = exp(−p_j)`, vectors leading at `i` | nonempty affine subspace (contains column `i` of `B`), not through 0 | §1.5 gives a point of least norm, nonzero, depth `−log‖x‖_c` | the citation is covered | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | Mathlib `AbsoluteValue` | yes, `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean` | yes: multiplicativity | no roadmap is cited |
| §1.5 | Mathlib `IsNonarchimedean` | yes, `Mathlib/Algebra/Order/Ring/Basic.lean` | yes: `f (a+b) ≤ f a ⊔ f b` | — |

- Earlier review: it had no finding. Its five small corrections stand at this unchanged head; the description now states the renumbering of C01.
- Downstream use: ActivationOfProjectedProductsPartIII §1.3(a), 4 clauses: `K` a field with a nonarchimedean absolute value → §1.5's hypothesis; finite `ι` → the same; weights `exp(−p_j) > 0` → `c ∈ (0,∞)^ι`; nonempty affine subspace of leading vectors → §1.5's attainment over `K`.
- Placement and record: §1.5 follows §1.4, the last unit of Layer 1, before the layer's Examples, as a `###` heading with the next free id; 30 insertions, 0 deletions; no list line, no record line, no gap; `main` still ends Layer 1 at §1.4. The section needs Mathlib only, so the layer's Dependencies paragraph stays true. No layer or item is removed or retitled.
- Duplication: at the pin, distance attainment exists only for spherically complete fields (`Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, `TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean`) and in `TauCeti/Analysis/Normed/Module/FiniteDimension/InfDist.lean` (`Submodule.exists_infDist_eq_dist_of_finiteDimensional`); §1.5 assumes neither completeness nor a value-group condition. [CM] Lemma 1.2.29 (CM line 2991) is the spherically complete case. A search of all roadmaps for max-norm statements finds only #7833's §1.5 (C02); ArithmeticTensorProductFormula §2.4 uses max-norms for an operator norm, a different statement.
- Overlap check: read CompactOperators, LocallyAnalyticDistributions, PadicMeasuresIwasawaAlgebras, RestrictedPowerSeries; nothing shared with §1.5. ArithmeticTensorProductFormulaPartIII (#7833) adds its descent section to this same roadmap, which owns the object either way (C01, C02).
- Automatic checks: all passed (one note, the bare `import Mathlib`, never a finding). Dependency check: `depcheck: 148 roadmaps, 759 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f030c76cf5e`. No fingerprint changes. `metadata.toml` unchanged, `core = true`. No file outside the pull request's own four folders changes.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PadicFunctionalAnalysis/Suggested.lean`: 11 `declaration uses sorry` warnings, nothing else; the file is unchanged by the pull request, and §1.5 is not a headline (the file states those of Layers 4 and 5).
- Library declarations opened: 9 (`AbsoluteValue`, `IsNonarchimedean`, `TauCeti.unitBallIdeal_le_jacobson`, the two `exists_infDist_eq_dist` theorems, `exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow`, three of `Exp/Disc.lean`; four `Padic.*` names probed with `#check`: unknown). Pull-request text: its supplier-addition sentence holds for this folder. The seeded sample meets the change only at §1.5, which has no source locator.
- Filed text: none found.

Source independence: changed passages only; 3 passages (statement, route, Checks of §1.5) compared with 1 source ([CM] Lemma 1.2.29 and Remark 1.2.28), none shared; largest share of the README's locators [Col]; the diff adds no layer, so the contents were not compared.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the attainment step of the pivot steps in ActivationOfProjectedProductsPartIII §1.3. This line rests on the README's motivation and references.

Scope: mainstream mathematics — Amice, Bull. SMF 92 (1964), and Serre, Publ. IHÉS 12 (1962), read on Numdam; Mahler, J. reine angew. Math. 199 (1958), read on GDZ; for §1.5's complete and spherically complete cases, Chen–Moriwaki, Springer LNM 2258 (2020; publisher listing), Lemma 1.2.29 and Propositions 1.3.13 and 1.3.16; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Sch] and [BGR] are settled as uncertified; §1.5 cites neither.
- The formal development the consumer compares its pivot steps with was not opened; §1.5 is proved by its own route, checked above.

## Source issues

- none

## For the human reviewers

- none
