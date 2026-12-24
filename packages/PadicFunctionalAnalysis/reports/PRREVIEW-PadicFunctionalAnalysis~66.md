# Review of PadicFunctionalAnalysis (pull request #8480 at 872a870)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `9f030c7`. The added §1.5 is true as written and its elimination route proves it: I checked both statements, the route, its two Checks and the degenerate cases by computation, its use by ActivationOfProjectedProductsPartIII §1.3(a), its placement and number, and duplication in the pinned libraries and the roadmaps. Accepted, with five small corrections and no format notes, none blocking; the main one is that pull request #7833 adds a different §1.5 to the same layer, whose descent statement is the case `c ≡ 1` of this section's second statement, so the second to merge renumbers and the two should say how they relate. Nothing is left for a human to decide.

## C01 — Pull request #7833 also adds a §1.5 to Layer 1, so the second to merge renumbers its addition and its citations

Pull request #7833 (ArithmeticTensorProductFormulaPartIII) adds `### 1.5 Descent of max-norm distances` at the same place, after §1.4 and before the layer's Examples, and the two heads conflict in this README. The second to merge renumbers its addition and its citations. By the order the description gives, #7833 merges first, so this section becomes §1.6. The six citations of "PadicFunctionalAnalysis §1.5" in ActivationOfProjectedProductsPartIII must follow it (README lines 137, 142, 202, 614 and 625, and line 692 under its supplier contracts). Left at §1.5, they would cite the descent section, which states no attainment in `K^ι`.

## C02 — The statement over `F` restates, with weights and for affine subspaces, the descent that #7833 adds to this layer

The sentence "For `c ≡ 1` and a linear subspace, the statement over `F` says that the max-norm distance … does not drop" (lines 459–461) is the statement of #7833's §1.5. That section takes a ring map `ι : K → F`, which is the same as `F ⊇ K` with the induced absolute value, and asks for `b ∈ K^m` whose residual is no larger than that of any `a ∈ F^m`. This section's second statement, applied to the affine subspace `T + span(U_i)` with `c ≡ 1`, gives such a `b` as a point that attains the minimum. Once both pull requests merge, the roadmap states the descent twice in adjacent sections. No consumer in this pull request uses the statement over `F`: ActivationOfProjectedProductsPartIII §1.3(a) uses only attainment in `K^ι`.

Either repair would be small. The section that merges second could add one sentence saying that its statement over `F` contains the other section's statement, and cite that section by its id. Or this section could drop its statement over `F` and cite the descent section for it.

## C03 — The downstream consumers list does not name the roadmap that uses §1.5

A reader of this roadmap cannot tell that §1.5 has a consumer. ActivationOfProjectedProductsPartIII cites §1.5 in its §1.3(a) and lists it under its supplier contracts (its README line 692), but `## Downstream consumers` (line 1666 onward) has no entry for it. A supplier addition may add one there, for example: "ActivationOfProjectedProductsPartIII consumes §1.5 in its §1.3 (pivot steps)."

## C04 — "For `c ≡ 1` and a linear subspace" names the wrong subspace

On a linear subspace the infimum of `‖·‖_c` is `0`, attained at the origin, so applied to it the statement says nothing. The distance from a `K`-rational vector `T` to a span `W` is the infimum over the affine subspace `T + W` (lines 459–461). The sentence would read correctly as "For `c ≡ 1` and the affine subspace `T + W`, with `T` a `K`-rational vector and `W` the span of `K`-rational vectors, the statement over `F` says that …".

## C05 — Untouched text: some "In the pinned library" lines are out of date at the pin

This is for a separate pull request.

- **§1.3.** The target of §1.3 (from line 405 on) is proved at the pin as `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow` (`TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean`). It takes a complete ultrametric normed field whose nonzero norms lie in `b^ℤ`, and a finite-dimensional ultrametric normed space over it, and gives a basis that is orthogonal (`t = 1`). The item would keep its statement and name the declaration in its "In the pinned library" sentence.
- **§0.2 and §4.5.** `TauCeti.unitBallIdeal_le_jacobson_bot` (lines 243 and 1758) is `TauCeti.unitBallIdeal_le_jacobson` at the pin. `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul` (line 979) do not exist at the pin. The pinned results are `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt`, in `TauCeti/NumberTheory/Padics/Exp/Disc.lean`.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §1.5 over `K`, empty `ι` | `K^ι = {0}` | the only nonempty affine subspace is `{0}` | its infimum is the value at `0`, attained | holds | none |
| §1.5 over `K`, dimension 0 | `A = {v}` | the infimum is `‖v‖_c` | attained at `v`; over `F` the only point is `v` too | holds | none |
| §1.5, first Check (convention of the weights) | ℚ with the trivial absolute value, `c = (1,2)`, line `x₀+x₁=1` | norms: `(1,0)` gives 1, `(0,1)` gives 2, `(a,1−a)` gives 2 | the inverse-weight variant `max\|x_i\|/c_i` gives 1, 1/2, 1, with its minimum at `(0,1)` | the Check is true and separates the two conventions | none |
| §1.5 over `F`, weighted case | ℚ ⊂ ℚ₃, `c = (1, 3^(−1/2))`, line `x₀+3x₁=1` | over ℚ₃: `\|x₁\|≤1` gives 1; `\|x₁\|=3` gives ≥ 1.73; `\|x₁\|≥9` gives ≥ 3; infimum 1 | route with `y=(1,0)`, `z=(−2,1)`, `k=1` sends every point to `(1,0)`, of norm 1 | equal; attained at a ℚ-point | none |
| Route: choice of the pivot `k` | same line, pivot `k=0`, which does not maximise | map `x ↦ x − (x₀/3)(3,−1)` gives `(0,1/3)`, of norm `3^(1/2) ≈ 1.73` | minimum is 1 | the maximising pivot is needed, and the route makes that choice | none |
| Route inequality | general | `c_i\|x_i−λ(y_i−z_i)\| ≤ max(c_i\|x_i\|, \|λ\|c_i\|y_i−z_i\|)` | `\|λ\|c_k\|y_k−z_k\| = c_k\|x_k\| ≤ ‖x‖_c`, so the max is `‖x‖_c` | holds as written | none |
| §1.5, second Check | ℝ ⊇ ℚ with the usual absolute value, `c = (1,√2)`, line `x₀+x₁=1` | minimum where `x₀ = √2(1−x₀)`: `x₀ = 2−√2 ≈ 0.585786`, value `2−√2` | unique, irrational; the infimum over ℚ is also `2−√2` and is not attained | the Check is true, and the nonarchimedean hypothesis is needed for `K` as well | none |
| §1.5 over `F`, trivial absolute values | `F ⊇ K`, both trivial | norms lie in `{0} ∪ {c_i}`; an `F`-point with support `S` | the system restricted to `S` is solvable over `K`, because rank does not depend on the field, so a `K`-point has support in `S` | equal | none |
| The sentence on `c ≡ 1` (C04) | linear `W` against `T+W`, ℚ ⊂ ℚ₃, `T=(1,0)`, `W=span(3,1)` | on `W`: infimum 0 at the origin | on `T+W`: residual `(1−3a,−a)`, infimum 1 at `a=0` | the sentence means `T+W` | C04 |
| Over `F` against #7833's §1.5 (C02) | `c ≡ 1`, `A = T+span(U_i)` | the minimiser `T−Σb_iU_i` has norm ≤ every `F`-residual, which is #7833's §1.5 | conversely, #7833's §1.5 with `F = K` gives only `b = a`, so no attainment | this section implies the other, strictly | C02 |
| Consumer: ActivationOfProjectedProductsPartIII §1.3, Check "a pivot step that exchanges" | `p=(0, 2·log 2)`, `c=(1,1/4)`, line `x₀+x₁=1` | nonarchimedean: if `\|x₀\|<1` the norm is `max(\|x₀\|,1/4) ≥ 1/4`; if `\|x₀\|≥1` it is ≥ 1 | minimum 1/4 at `(0,1)`, depth `2·log 2`, as the consumer's Check says | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | Mathlib `AbsoluteValue` | yes: `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean` | yes: multiplicativity, used for `\|λ(x)\|·\|y_k−z_k\| = \|x_k\|` | cites no roadmap |
| §1.5 | Mathlib `IsNonarchimedean` | yes: `Mathlib/Algebra/Order/Ring/Basic.lean` | yes: the ultrametric inequality of the route | — |
| ActivationOfProjectedProductsPartIII §1.3 (the consumer, for context) | PadicFunctionalAnalysis §1.5 | yes, at this head | yes: attainment over `K` with `c_j = exp(−p_j)` | its supplier contract (line 692) restates §1.5 with the same hypotheses |

- Downstream use: ActivationOfProjectedProductsPartIII §1.3(a), 4 clauses: `K` a field with a nonarchimedean `|·|` → §1.5's hypothesis (the consumer's standing hypothesis of §1.3); `ι` finite → §1.5's finite `ι`; weights `c_j = exp(−p_j) > 0` → `c ∈ (0,∞)^ι`, with depth `= −log‖x‖_c`; the vectors leading at `i` form a nonempty affine subspace → it contains column `i` of `B` because `AB = 1`, and §1.5 gives the point of least norm, which is nonzero because 0 does not lead.
- Placement and record: §1.5 stands after §1.4, the last unit of Layer 1, and before the layer's Examples, as a `###` heading like §1.4. The diff has 30 insertions and 0 deletions: no layer or item is removed or retitled, no list line is added, and there is no record line and no gap. The section needs only Mathlib, so the Layer 1 Dependencies paragraph stays true.
- Duplication: the pinned Tau Ceti has attainment of distances only over spherically complete fields (`Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, `Analysis/Normed/Module/Bases/Orthogonal.lean`) or locally compact fields (`Submodule.exists_infDist_eq_dist_of_finiteDimensional`, `Analysis/Normed/Module/FiniteDimension/InfDist.lean`). §1.5 assumes neither. In the literature, [CM] Lemma 1.2.29 (p. 70 printed, arXiv v1) gives the spherically complete case over `K`, and Propositions 1.3.13 and 1.3.16(2)(i) (pp. 100–102) give the infimum form over `F` for complete fields. The only other statement of the same object is #7833's §1.5 (C02).
- Overlap check: read CompactOperators, LocallyAnalyticDistributions, PadicMeasuresIwasawaAlgebras, RestrictedPowerSeries, MetricUltraproductsOfNormedRings and DirichletPadicLFunctions; nothing shared with §1.5. ArithmeticTensorProductFormulaPartIII (#7833) adds the descent to this same roadmap, so PadicFunctionalAnalysis owns it either way (C01, C02). No id this README cites is dropped by an open pull request.
- Automatic checks: the worker's checks all passed; their only note is the bare `import Mathlib`, which is never a finding. The dependency check: `depcheck: 118 roadmaps, 528 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The section check: `sections: 0 finding(s) against 9f030c76cf5e`. No unit's fingerprint changes. `metadata.toml` is unchanged and has `core = true`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PadicFunctionalAnalysis/Suggested.lean` exits 0, with 11 `declaration uses sorry` warnings and nothing else. The file is unchanged by this pull request. §1.5 is not a headline, which matches the README's statement that the file carries the headlines of Layers 4 and 5, so no one-tactic probe was owed.
- Library declarations opened (11): `AbsoluteValue`, `AbsoluteValue.trivial`, `IsNonarchimedean`, `TauCeti.unitBallIdeal_le_jacobson` (all with `#check`); `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow`, `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, `Submodule.exists_infDist_eq_dist_of_finiteDimensional`, and four in `NumberTheory/Padics/Exp/Disc.lean` (read in source).
- Pull-request text: the description's supplier-addition sentence holds for this folder (one new section at the end of a layer, nothing else changed). The seeded sample falls in the changed text only at §1.5, which carries no source locator.
- Filed text: none found.

Source independence: changed passages only; 3 passages (the statement, the route and the Checks of §1.5) compared with 1 source ([CM] Lemma 1.2.29 and Propositions 1.3.13, 1.3.16), nothing shared beyond "distance", "orthogonal" and "extension"; largest share [Col], 17 bracketed citations, more than any other key; the diff adds no layer, so the contents were not compared.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the attainment step of the pivot steps in ActivationOfProjectedProductsPartIII §1.3. This line rests on the README's motivation and references.

Scope: mainstream mathematics — Amice, Bull. SMF 92 (1964), and Serre, Publ. IHÉS 12 (1962), read on Numdam; Mahler, J. reine angew. Math. 199 (1958), read on GDZ; for §1.5's complete and spherically complete cases, Chen–Moriwaki, Springer LNM 2258 (2020; publisher listing), Lemma 1.2.29 and Propositions 1.3.13 and 1.3.16; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The OpenAI library file the consumer cites for its pivot steps (AX/Pivot.lean) was not found at the path I tried. It serves only as a comparison: §1.5 is proved by its own route, which I checked.
- [Sch] and [BGR] are settled as uncertified. §1.5 cites neither.
- `TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean` has no built object file at this pin, so I read its two theorems in source and did not elaborate them.

## Source issues

- none

## For the human reviewers

- none
