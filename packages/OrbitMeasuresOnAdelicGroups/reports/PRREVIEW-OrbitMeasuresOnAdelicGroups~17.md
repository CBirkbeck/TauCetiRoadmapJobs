# Review of OrbitMeasuresOnAdelicGroups (pull request #7167 at 1821bbe)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/OrbitMeasuresOnAdelicGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 87 changed lines since `7920d6c`. Accepted: no finding remains. The previous review's finding is repaired: headline (1) is now stated in its volume form, `normOne_ideleClass_volume`, against the pinned `TauCeti.GlobalNumberFields.ideleHaar`, and I recomputed it on `ℚ` and `ℚ(i)` together with the renormalised statement, route and Checks of 3.4a *tamagawa-multiplicative-group*; all hold, and `τ(G_m) = 1` is unchanged. There is one small correction (the description does not mention the new declaration) and one format note, neither blocking; one fact is left for the human reviewers, about the other open pull request that rewrites this README.

## C01 — The description does not say that `Suggested.lean` of this roadmap gains a theorem

The description's only clause on this roadmap is "the norm-one idele classes have volume `|d_F|^{1/2} κ_F = 2^{r_1}(2π)^{r_2} h R / w` (OrbitMeasuresOnAdelicGroups §3.4a, where `τ(G_m) = 1` is unaffected)". At this head the folder also adds the declaration `normOne_ideleClass_volume` (with two `TauCeti.NumberTheory.NumberField.Global.Ideles.*` imports) and rewrites the module docstring, which used to call headline (1) not statable. A reader of the description would not expect a new target signature in a pull request titled as a fix of a normalisation.

A sentence such as this would be right: "`Suggested.lean` of OrbitMeasuresOnAdelicGroups now states the volume of the norm-one idele classes against `TauCeti.GlobalNumberFields.ideleHaar`, as `normOne_ideleClass_volume`; `τ(G_m) = 1` itself stays unstated, since the pins have no Tamagawa measure."

## N01 — 3.4a does not name its Lean statement

Section 4.1 says which of its clauses are stated in `Suggested.lean` and under which names; 3.4a *tamagawa-multiplicative-group* has no such sentence for `normOne_ideleClass_volume`, so the README never mentions the name. One sentence after the statement would match 4.1: the volume is stated in `Suggested.lean` as `normOne_ideleClass_volume`, through a fundamental domain of `F^×` in the ideles and the slab `1 ≤ |x| ≤ e`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| `normOne_ideleClass_volume`: `ideleHaar(D ∩ {1 ≤ ‖x‖ ≤ e}) = √‖d_K‖·κ_K` | `ℚ`, D = ℝ_{>0} × ℤ̂^×; `ℚ(i)`, D = (ℂ^×/μ_4) × ∏𝒪_v^× | `ℚ`: ∫_1^e dx/x · 1 = 1 vs √1·1. `ℚ(i)`: 2·2π·log√e/4 = π/2 vs 2·(π/4) | holds | none |
| Same: independence of `D`, non-vacuity | slab invariant under `K^×`; `K^×` countable, discrete | `principalSubgroup_le_ker_ideleNorm`; fundamental domains exist, so the hypothesis is satisfiable | well posed | none |
| Same: idele norm matches `dN/N` splitting | real place; complex place | `ideleNorm` uses `‖x‖^{mult}`: N = ‖x‖, dx/‖x‖ = dN/N; N = ‖z‖², 2dxdy/‖z‖² = dθ·dN/N | consistent | none |
| 3.4a: `μ^1(F^×\𝔸^1) = ‖d_F‖^{1/2}κ_F = 2^{r_1}(2π)^{r_2}hR/w` | `ℚ`; `ℚ(i)`; `ℚ(√2)` | 1 vs 1; π/2 vs 2π/4; 2R vs √8·R/√2 = 2R; Mathlib's `dedekindZeta_residue` has `w·√‖d‖` in the denominator | holds | none |
| Route: factor at `s = 1` is `∫f_v dx_v` (unit-mass), product `‖d_F‖^{1/2}f̂(0)` | `ℚ(i)`, `f_v = 1_{𝒪_v}` above 2 | unit-mass integral 1; self-dual 4^{−1/2} = ½; ratio 2 = N(𝔇_v)^{1/2}; ∏ = ‖d‖^{1/2} = 2 | holds | none |
| Route: `S` no longer needs the places of the different | v above 2 in `ℚ(i)` | `z(1_{𝒪_v},1,s) = Σ_k 2^{−ks}·1 = (1−2^{−s})^{−1}` for unit mass | holds | none |
| `λ_v‖dx/x‖_v = d^×x_v`; `τ_{G_m} = ‖d_F‖^{−1/2}κ^{−1}d^×x`; `τ(G_m) = 1` | q_v = 2; `ℚ(i)` | (1−½)^{−1}·½ = 1 = d^×x_v(𝒪_v^×); ½·(4/π)·(π/2) = 1 | holds | none |
| Check `ℚ(i)`: `dt/t` gives π; without `κ^{−1}` gives π/4 | N = t² | dN/N = 2dt/t, so π/2 → π; ½·(π/2) = π/4 | holds | none |
| Gloss: Tate's measure is `‖d_F‖^{−1/2}d^×x`, volume `κ_F` | `ℚ(i)`, against AnalyticNumberTheoryPartII §5.3j | units mass 4^{−1/2} = ½; ½·(π/2) = π/4 = κ | consistent | none |
| [FormalProof] gloss, `j = 1` | totally complex `F` | Lebesgue `dxdy` is 2^{−r_2} of `2dxdy`: sum = 2^{−r_2}·volume; RHS κ·2^{−r_2}‖d‖^{1/2}; volume = ‖d‖^{1/2}κ | consistent | none |
| Docstring: `d^×x` is `ideleHaar`; pins lack the induced measure on norm-one classes | pin | `ideleHaar` = (`dx/‖x‖`, `2dxdy/‖z‖²`) × Haar with `Ô^×` mass 1; the pin's `ideleClassHaar` is probability-normalised on the norm-one group, a different measure | true | none |
| Docstring: Tau Ceti has `adeleHaar` and `ideleHaar` | pin | both declared | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §2.1 | yes | yes: `a_G`, `H_G`, `G(𝔸)^1` | |
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §2.4 | yes | yes: `τ_G` with `‖d_F‖^{−d/2}ρ_G^{−1}∏λ_v‖ω‖_v`, lattice-normalised `a_G` | |
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §3.4 | yes | yes: compactness for anisotropic groups | |
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §5.1 | yes | yes: `𝔸^× = 𝔸^1 × ℝ_{>0}` | |
| 3.4a *tamagawa-multiplicative-group* | AnalyticNumberTheoryPartII §5.3h | yes | yes: Poisson summation, self-dual measure | |
| 3.4a *tamagawa-multiplicative-group* | AnalyticNumberTheoryPartII §5.3j (this head) | yes | yes: `𝒪_v^×` mass 1, `dx/‖x‖`, `2dxdy/‖z‖_ℂ`, the variant `‖d_F‖^{−1/2}d^×x`, zeta integrals holomorphic on `Re s > 0` | changed in this pull request, consistently |
| 3.4a *tamagawa-number-unipotent-radical* | ReductiveGroups Layer 6A (item 1) | yes (§6A.1, on main) | yes: for a connected unipotent `U` in characteristic zero, the filtration with vector-group quotients and `U(k) → (U/U₁)(k)` onto; used at `k = F, F_v` | citing line untouched by the change |
| 3.4a *tamagawa-central-induced-quotient* | ReductiveGroupsPartII RG2.3.7 (*lang-theorem* (c)) | yes (on main) | yes: `H(F_q) ↠ H″(F_q)` for an exact sequence with smooth terms and connected kernel; used on the special fibre with kernel the torus `𝒯_1 ⊗ k_v` | citing line untouched by the change |
| Conventions | AnalyticNumberTheoryPartII §§5.3j, 5.3h | yes | yes | |
| Summary; Scope; supplier contract; Layer 3 Dependencies | AnalyticNumberTheoryPartII §5.3j | yes | yes: the multiplicative measure `d^×x` | AdelicAlgebraicGroups §0.4 at this head takes the same measure |

- Previous findings: R01 repaired (the theorem is added with its two imports; the bullet now reads "The measure `d^×x` is `TauCeti.GlobalNumberFields.ideleHaar`. The pins lack the measure it induces on the norm-one ideles…"). C01 repaired ("Tau Ceti has the normalised Haar measures `TauCeti.GlobalNumberFields.adeleHaar` … and `TauCeti.GlobalNumberFields.ideleHaar`"). N01 repaired (the `*Needs:*` line names `NumberField.absNorm_differentIdeal`).
- Source locators checked against the text: Oesterlé I.5.14 (2), printed p. 25 (Oesterle1984 lines 533, 561–562). Of the seeded targets, 2.6 and 4.1 lie outside the change; in 3.4a only the Tate gloss changed (Not verifiable).
- Library declarations opened at the pins: Tau Ceti `GlobalNumberFields.ideleHaar`, `ideleHaar_eq_map_prod_restrictedHaar`, `ideleHaar_box_one_exp_one` (Ideles/Haar.lean), `infiniteIdeleHaar` (Ideles/InfiniteHaar.lean), `realMultHaar`, `complexMultHaar`, `realUnitsMultHaar`, `complexUnitsMultHaar` (ArchimedeanMultHaar.lean), `ideleNorm`, `coe_ideleNorm`, `principalSubgroup_le_ker_ideleNorm` (Ideles/Norm/Basic.lean), `completionNormalizedAbsValue`, `ideleClassHaar` (Ideles/Norm/Haar.lean); Mathlib `NumberField.dedekindZeta_residue`, `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`, `NumberField.absNorm_differentIdeal`.
- Duplication: no declaration of the pinned libraries relates `ideleHaar` to `dedekindZeta_residue`; no other roadmap, on main or open, declares or states the volume. The consumers (HermitianFormsAndLattices, four places) use only `τ(G_m) = 1`.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `declaration uses sorry` warnings (lines 95, 110, 127) and nothing else. The elaborated type of `normOne_ideleClass_volume` carries all its binders and matches its docstring. The one-tactic probe (`simp`) leaves the goal unsolved: not padding.
- Dependency check: `depcheck: 48 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No layer, item or id of the README at the merge base is removed or retitled.
- Overlap facts: #3027 also changes this README and `Suggested.lean` and conflicts with this head; the description's merge-order block states that whichever merges second is rebased onto the first. No id is dropped or added twice.
- Downstream use: `τ(G_m) = 1` (HermitianFormsAndLattices), 4 clauses: number field → Mathlib; `d^×x` → AnalyticNumberTheoryPartII §5.3j; `τ_{G_m}`, `a_{G_m}` → AdelicAlgebraicGroups §§2.1, 2.4; the volume → 3.4a and `normOne_ideleClass_volume`.

Overlap check: read AdelicAlgebraicGroups (main and this head), HermitianFormsAndLattices (main) and FiniteReductiveGroups (main). Shared objects: the idele measure `d^×x` is owned by AnalyticNumberTheoryPartII §5.3j and taken from there by AdelicAlgebraicGroups §0.4 and by this roadmap; `τ(G_m) = 1` is owned here (3.4a) and consumed by HermitianFormsAndLattices; nothing else is shared.

Source independence: changed passages only; 9 changed passages (the headline sentence, the conventions bullet, the statement with its locator gloss, the route, two Checks, the Examples line, the docstring bullets, the new theorem's docstring) compared with 1 cached source at the locator they cite (Oesterle1984, I.5.14): none shared. Tate could not be read. No locator was added, so the largest share stays Oesterle1984's (14 of 31 citations of printed sources, as counted in the previous round); contents not compared, since no layer is added, removed or reordered.

Research link: 3.4a's `τ(G_m) = 1` is the base case of the Tamagawa computations of Weil (1961) and Oesterlé (1984, I.5.14), which HermitianFormsAndLattices uses for `τ(U(V)) = 2` and Siegel's main theorem; its totally complex form is used in Alpöge's formal proof (2026). This rests on the README and Oesterle1984.

Scope: mainstream mathematics — the change adds no section, target or source (it is a renormalisation). The headlines rest on Tate's thesis (Academic Press, 1967), Oesterlé, Invent. Math. 78 (1984), Sansuc, J. reine angew. Math. 327 (1981), and Steinberg (1965). The venues are as the README gives them; Oesterlé's printed running heads were read in the cached text.

## Not verifiable

- Tate 1950, §§4.3–4.4 (the gloss that Tate's measure is `|d_F|^{−1/2}d^×x`, giving `𝒪_v^×` mass `N(𝔇_v)^{−1/2}`, with volume `κ_F`): the book is not among the texts held for this roadmap, and I did not look elsewhere. The gloss agrees with AnalyticNumberTheoryPartII §5.3j at this head and with the recomputation above.
- The [FormalProof] declarations named in 3.4a were not opened; the change alters only the value their case `j = 1` is said to amount to, which was recomputed above.

## Source issues

- none

## For the human reviewers

- #3027 also rewrites this README and `Suggested.lean`, and its head keeps the former normalisation (volume `κ_F` for Tate's measure). Whichever of the two merges second must carry the `|d_F|^{1/2}` change of 3.4a and the new theorem through its rebase.
