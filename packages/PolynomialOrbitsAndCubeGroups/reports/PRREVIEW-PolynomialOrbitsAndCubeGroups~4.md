# Review of PolynomialOrbitsAndCubeGroups (pull request #3271 at efbccde)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The three findings of the previous round are repaired and the repairs were recomputed: the two Layer 0 statements carry `[Finite ι]`, the route of 5.2 now takes `≫ N` lags in `[1, N)` along the normalised square (which is Green–Tao's (7.6)), and the reduced family of 7.2 leaves out the member `1`. There are two small corrections and one format note, all in the new route text of 5.2 or carried over, none blocking; the provenance of the roadmap in Apache-2.0 code is left to the human reviewers.

## C01 — In step 3 of the route of 5.2 the constant `c` is not absolute

"at least `cδ²N` lags `h ∈ [1, N)` (`c > 0` absolute)" (line 497) is applied to a vertical-frequency component `F` of step 2, not to the original function. Its average is large only by `δ` divided by the number of components, and its sup norm is bounded by a constant of the compact family, not by `1`. Green–Tao's Corollary 4.2 gives `δ'²N/8` lags for a sequence bounded by `1` with average `≥ δ'`; here `δ'` is `δ` over (number of components × sup bound). So the count of lags and the lower bound are `c(δ, K) N` and `c(δ, K)`, and the same in "`N − h ≥ cδ²N`" and "`cδ²N / |U^□|`" of step 4. Nothing downstream changes (the theorem is ineffective); writing "`c > 0` depending on `δ` and `K`" makes the sentences true.

## C02 — "The translates `F(g(1)^h ·)` themselves do not" form a compact family: they need not

The parenthesis of step 3 (line 502) states this without restriction. For abelian `G` with a filtration of degree `s ≥ 2` (for instance `G = ℝ`, `G_2 = ℝ`, `G_3 = ⊥`, which this step covers) left translations of `G ⧸ Γ` are isometries and the translates of `F` do form a compact family. "need not, left translation on `G ⧸ Γ` not being equicontinuous in general" is true.

## N01 — Bergelson (1987) is still cited in 7.2 without a locator

The description says so; a theorem or section number would complete the citation.

## Previous findings

- R01 — repaired: `theorem cubeConfiguration_mem_hkCube [Finite ι] (F : GroupFiltration ℕ G) …` and `theorem iterDeriv_cubeConfiguration_mem_hkCubeLevel [Finite ι] …`; the binder is in both elaborated types.
- R02 — repaired: "the finite lag inequality with `H = N`, at least `cδ²N` lags `h ∈ [1, N)`"; 0.4 adds the normalised square `n ↦ (c⁻¹ g(n + h) γ⁻¹, g(n))`; step 1 puts `g(1)` in a compact set (C01, C02 on wording).
- R03 — repaired: "`{k ↦ p(n)⁻¹ p(n + k) q(k)⁻¹ | p ∈ P ∖ {1}, n ∈ I} ⊆ S`; the member `1` is left out".
- C01 — repaired: the description's Layer 0 line reads "their filtration by `HK ∩ G_k^{cube}`, shifted cube groups, …", and its unverified list names Bergelson (1987) and the theorem letters of Leibman (2005).
- C02 — repaired: 5.3 cites Theorem C ((ii) ⇔ (iii)), 5.4 Theorems B and C of the `ℤ^d` paper, 6.4 Theorem B, each with what Leibman's statement gives beyond or short of the roadmap's.
- C03 — repaired: "with `ε_N, γ_N ∈ poly(ℤ, G_•)`" and "`β ↦ ε_N(⌊L_N β⌋)` converges locally uniformly on `ℝ`".
- C04 — repaired: "Its *Haar measure* is by definition `c • μ_{H•σΓ}` … the unique `cHc⁻¹`-invariant Borel probability on that set".
- N01 — partly repaired: Host–Kra (2005) and Leibman (1998) are gone from the References; Bergelson (1987) has no locator (N01 above).
- N02 — repaired: "finitely many nontrivial horizontal characters and a constant `A`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.5 `cubeConfiguration_mem_hkCube`, `iterDeriv_cubeConfiguration_mem_hkCubeLevel` (Lean) | `ι = ℕ`, `G = ℤ` degree 1, `b ≡ 1`; finite `ι` | infinite: `c_i = 1` for all `i`, not finite support, now excluded; finite: product of `face D (a_j^{c_D})`, `j ≥ |D|` | true with `[Finite ι]` | none |
| 0.4 normalised square | conjugation of `(g(1)^{−h} g(n+h), g(n))` by `(γ, 1)`; membership in `G^□_i` | `γ·γ⁻¹c⁻¹ g(n+h) γ⁻¹ = c⁻¹ g(n+h) γ⁻¹`; `γxγ⁻¹y⁻¹ = ⁅γ,x⁆·xy⁻¹ ∈ G_{i+1}` | true; equals GT-PO (7.6) after `g_2(n+h) g(1)^n {g(1)^h} = g(n+h)[g(1)^h]⁻¹` | none |
| 5.2 route, step 1 | `g(n) → g(n)γ^{−n}` | `g(n)Γ` unchanged; `η∘g` changes by `−nη(γ) ∈ ℤ`; `g(0) = 1` kept | true | none |
| 5.2 route, step 3 | lag inequality at `H = N`, `|S| ≥ δN`, `|b| ≤ 1`; previous counterexample `θ_N = N^{-3/2}` | `δ²N⁴ ≤ (2N−1)(N² + 2N∑|C(h)|)`, so `∑_{h<N}|C(h)| ≥ δ²N²/4 − N/2`; `|C(h)| ≤ N − h` forces `N − h ≥ cN`; lags up to `N` see `hθ_N` at scale `N` | sound; constant depends on `δ`, `K` | C01, C02 |
| 5.2 route, compact family | `c ↦ F(c ·)` on compact `G ⧸ Γ`; `F ⊗ conj F` under `Δ(G_s)` and `G_s × 1` | sup-norm continuous in `c`; `e(ξ)e(−ξ) = 1`; character `ξ ≠ 0` on `G_s × 1`, integral `0` | true | none |
| 2.3 translates | stabiliser of `cσΓ` in `cHc⁻¹`; two presentations of one set | `cHc⁻¹ ∩ cσΓσ⁻¹c⁻¹ = c(H ∩ σΓσ⁻¹)c⁻¹`; component of the preimage through `g` is `Kg`, so `K` is determined | true | none |
| 6.2 smooth factor | step functions `ε_N(⌊L_N β⌋)` | defined on `ℝ`; locally uniform limit can be continuous (`ε_N(n) = n/L_N`: error `≤ 1/L_N`) | well-posed | none |
| 6.4 with 2.3 | `n/3` on `ℝ/ℤ`; Leibman Theorem B | `H = 1`, `d = 3`, three points; one `H`, points visited cyclically | consistent | none |
| 7.2 reduction | `ℤ`: `P = {0, k}`, `q = k`, `I = {0}`; `p ~ q`, `p ≁ q` | reduced `{0}`, weight `∅ < {1}`; `p(n)⁻¹p(n+k)q(k)⁻¹ ∈ S_{d−1}` iff `p ~ q`; value `1` at `k = 0` | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `ce3fe71`.

- Source locators checked against the text: 9 (GT-PO Corollary 4.2, line 906; (7.3), line 1683; (7.6), line 1694; Leibman 2005 one-parameter preprint, Theorem B and Theorem C; Leibman 2005 `ℤ^d` preprint, Theorems B and C; Leibman 1994, Corollary 2.5 (iii) and 3.1).
- Library declarations opened: none new; no changed passage names a new one.
- Cross-roadmap citations resolved: ProbabilisticAndMetricNumberTheory §2.5 `finite_lag_inequality` on main (stated for every `H`, so `H = N` is allowed); §2.5a `vinogradov_lemma` and `weyl_sum_linear_inverse` at its open revision, which the description names.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`. No change outside the folder. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else. Elaborated types of the two changed theorems read: `[Finite ι]` present.
- One-tactic probes on the two changed theorems (`simp`, `rfl`, `simp` with the definitions unfolded, `exact Subgroup.one_mem _`): none closes.
- Description and title read against this head: nothing contradicted, nothing unstated.
- Overlap check: read NilmanifoldsAndNilsequences, NilsequenceEquidistribution, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms, Equidistribution, ProbabilisticAndMetricNumberTheory, ClassicalErgodicTheory (as in the previous review; the change adds no object); abstract cube groups, horizontal and vertical characters: NilmanifoldsAndNilsequences (cited here); the Leibman square with its normalised form, cube nilmanifolds, level characters, PET induction: this roadmap; nothing else shared.
- Source independence: changed passages only: 6 passages compared with 4 sources, none shared; largest share GT-AR, 9 of 28 locators (22 at `ce3fe71`, six added, none to GT-AR); the change adds, removes or reorders no layer, so the contents were not compared again (independent of GT-AR at `ce3fe71`).
- Research link: Layers 5–6 are the qualitative forms of Green–Tao's quantitative Leibman theorem (2012, Theorem 2.9) and counting lemma (2010, Theorem 1.11), used in the inverse theorem for Gowers norms; Layer 7 is Leibman's nilpotent polynomial recurrence theorem (1994). Rests on GT-PO, GT-AR, Leibman's text and the README's downstream section.

## Not verifiable

- Bergelson 1987 (7.2) and Bergelson–Leibman 1996 (7.3, attribution of the commutative case): not opened; the first resolves to a publisher page only.
- Leibman 2005, both papers: read in the author's preprints (dated January 30, 2004); the printed theorem letters were not compared, as the description says.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's Provenance section and the description say most of Layers 0–7 were formalised in code partly derived from openai/math at `adc7f124` (Apache-2.0); `Suggested.lean` was not compared with that repository.
- **Licence.** Leibman's 1994 and 2005 papers were read from the author's own page at Ohio State; the 2005 texts there are preprints.
- **Not tested.** Bergelson 1987 was not readable; the wording of 7.2 was compared with Leibman 1994 only.
