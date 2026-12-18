# Review of OrbitMeasuresOnAdelicGroups (pull request #7167 at 01b395a)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/OrbitMeasuresOnAdelicGroups/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 47 changed lines since `7920d6c`. The new normalisation of 3.4a *tamagawa-multiplicative-group* is right. With `d^×x` giving `𝒪_v^×` mass 1, I recomputed the volume `|d_F|^{1/2}κ_F`, the limit in the route, the conversion `τ_{G_m} = |d_F|^{−1/2}κ_F^{−1}d^×x`, and the `ℚ` and `ℚ(i)` Checks, and all of them hold; `τ(G_m) = 1` is unchanged. One finding (P2): the rewritten docstring of `Suggested.lean` says the pins lack this `d^×x`, but it is the pinned `TauCeti.GlobalNumberFields.ideleHaar`, and the volume form of headline (1) elaborates against it, so a statable headline is missing from the file. There is one small correction (in untouched text) and one format note; one fact is left for the human reviewers, about the conflicting pull request that also rewrites this README.

## R01 (P2) — Headline (1) in its volume form can be stated at the pins, against the very measure that the rewritten docstring says the pins lack

The acceptance test leaves out a headline it could state today, and an implementer is told to build a measure the library already has. The bullet the change rewrote (module docstring of `Suggested.lean`, the bullet on `G_m`) says: "It lacks the measure `d^×x` (the restricted product of the normalised local multiplicative Haar measures)". At the pinned Tau Ceti, `TauCeti.GlobalNumberFields.ideleHaar` (`TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean`) is the product of these two measures:

- `infiniteIdeleHaar`, which is `realUnitsMultHaar` (`dx/|x|`) at the real places and `complexUnitsMultHaar` (`2dxdy/|z|_ℂ`) at the complex places;
- the Haar measure that gives `Ô^×` mass 1.

`ideleHaar_eq_map_prod_restrictedHaar` identifies its finite part with the restricted product of local measures with `d^×x_v(𝒪_v^×) = 1`. This is exactly the `d^×x` of AnalyticNumberTheoryPartII §5.3j at this head, and the pull request's description says the same. The statement below elaborates against the pinned libraries with no new definition. The only diagnostic is the `sorry` warning, after `lake build TauCeti.NumberTheory.NumberField.Global.Ideles.Haar`. It is independent of `D`, because principal ideles have norm one (`principalSubgroup_le_ker_ideleNorm`). For `F = ℚ` and `D = ℝ_{>0} × ℤ̂^×`, its left side is `d^×x([1, e] × ℤ̂^×) = 1 = √1·κ_ℚ`. For `ℚ(i)` it is `(π/2)·log e = π/2 = 2·(π/4)`, which matches the Check of 3.4a.

```lean
open NumberField MeasureTheory TauCeti.GlobalNumberFields in
theorem normOne_ideleClass_volume (K : Type*) [Field K] [NumberField K]
    (D : Set (IdeleGroup (𝓞 K) K))
    (hD : IsFundamentalDomain (IdeleGroup.principalSubgroup (𝓞 K) K) D (ideleHaar K)) :
    ideleHaar K (D ∩ {x | 1 ≤ ((ideleNorm x : NNReal) : ℝ) ∧
        ((ideleNorm x : NNReal) : ℝ) ≤ Real.exp 1}) =
      ENNReal.ofReal (Real.sqrt |(discr K : ℝ)| * dedekindZeta_residue K) := by
  sorry
```

The smallest repair has two parts. First, add this theorem, or an equivalent form the author prefers, with the imports `TauCeti.NumberTheory.NumberField.Global.Ideles.Haar` and `TauCeti.NumberTheory.NumberField.Global.Ideles.Norm.Basic`. Second, reword the bullet: `d^×x` is `TauCeti.GlobalNumberFields.ideleHaar`; the pins lack the measure `μ^1` it induces on the norm-one ideles and the Tamagawa measure of `G_m`. So `τ(G_m) = 1` itself is not stated, and its equivalent is stated through a fundamental domain.

## C01 — Untouched text: `Suggested.lean`, the second paragraph of the module docstring, says the pins have no normalised Haar measure on the adeles or on the ideles

The sentence "Neither has a normalised Haar measure on the adeles or on the ideles (a restricted product of local Haar measures)" is false at the pin, for two reasons:

- the pinned Tau Ceti has `TauCeti.GlobalNumberFields.adeleHaar` (`TauCeti/NumberTheory/NumberField/Global/Adeles/NormalizedHaar.lean`), whose finite factor is the restricted product by `finiteAdeleHaar_eq_restrictedAddHaar`;
- it also has `ideleHaar` (R01).

This change did not write the paragraph. A separate pull request would name the two measures there and keep the rest of the list (`|ω|_v`, gauge forms, convergence factors, the Tamagawa measure and number).

## N01 — The step `∏_v N(𝔇_v) = |d_F|` that the change adds to the route of 3.4a *tamagawa-multiplicative-group* has no provider in its `*Needs:*` line

The step is in the route (README line 326). The `*Needs:*` line could name Mathlib `NumberField.absNorm_differentIdeal`, or say that AnalyticNumberTheoryPartII §5.3j, already cited, gives the product `|d_F|^{−1/2}d^×x`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 3.4a: `μ^1(F^×\𝔸^1) = √‖d_F‖·κ_F = 2^{r_1}(2π)^{r_2}hR/w` | `ℚ`; `ℚ(i)`; `ℚ(√2)` | `ℚ`: 1 vs 1·1. `ℚ(i)`: 2π·1/4 = π/2 vs 2·π/4. `ℚ(√2)`: 4R/2 = 2R vs √8·R/√2 = 2R, R = log(1+√2) | holds | none |
| Route: `z(f_v,1,1)L_v(1)^{−1} = ∫f_v dx_v`, which is `N(𝔇_v)^{1/2}` times the self-dual integral | `f_v = 1_{𝒪_v}`, v above 2 in `ℚ(i)` | (1−½)^{−1}·½·… = 1 vs dx_v(𝒪_v) = 1; self-dual mass 4^{−1/2} = ½, times 2 = 1 | holds | none |
| Route: `(s−1)Z(f,s) → √‖d_F‖·κ_F·f̂(0)` | `ℚ(i)`, `e^{−2πzz̄} ⊗ ∏1_{𝒪_v}` | z_∞(1) = 2π(2π)^{−1}Γ(1) = 1, so the limit is κ = π/4; 2·(π/4)·(1·½) = π/4; Poisson side (π/2)·½ = π/4 | agree | none |
| `S` without the places of the different | v above 2 in `ℚ(i)` | z(1_{𝒪_v},1,s) = Σ2^{−ks}·1 = (1−2^{−s})^{−1}; under Tate's measure it was ½ of that | consistent | none |
| `λ_v·dx/‖x‖_v = d^×x_v`, `τ_{G_m} = ‖d_F‖^{−1/2}κ^{−1}d^×x`, `τ(G_m) = 1` | q_v = 2; `ℚ(i)` | 2·½ = 1 = d^×x_v(𝒪_v^×); ½·(4/π)·(π/2) = 1 | holds | none |
| Check `ℚ(i)`: `dt/t` instead of `dN/N` gives π | t at the complex place, N = t² | dN/N = 2dt/t, so the measure doubles: π/2 → π; README says π | holds | none |
| Gloss: Tate's measure = `‖d_F‖^{−1/2}d^×x`, `𝒪_v^×` mass `N(𝔇_v)^{−1/2}` | `ℚ(i)`, against ANT-II §5.3j at head | ramified place 4^{−1/2} = ½ = ‖d‖^{−1/2}; Tate volume (π/2)·½ = π/4 = κ | holds | none |
| [FormalProof] gloss, `j = 1` | totally complex F | sum = 2^{−r_2}·μ^1-volume; RHS = 2^{−r_2}√‖d‖κ, so volume = √‖d‖κ | consistent | none |
| Docstring: "lacks the measure `d^×x`" | pin f98bd9c3 | `ideleHaar` = (dx/‖x‖, 2dxdy/‖z‖²) × (Ô^× mass 1) = §5.3j's d^×x | false | R01 |
| Probe `normOne_ideleClass_volume` | `ℚ`, D = ℝ_{>0}×ℤ̂^×; `ℚ(i)` | 1 vs √1·1; π/2 vs 2·π/4 | elaborates, true | R01 |
| Docstring: no normalised adele or idele measure | pin | `adeleHaar` and `ideleHaar` declared | false | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §2.1 | yes | yes: `a_G`, `H_G`, `G(𝔸)^1` | unchanged |
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §2.4 | yes | yes: `τ_G = ‖d_F‖^{−d/2}ρ_G^{−1}∏λ_v·ω_v`, λ_v = (1−q_v^{−1})^{−1} for G_m, lattice-normalised `a_G` | consistent with the new d^×x |
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §3.4 | yes, *Anisotropic groups have compact quotients* | yes | |
| 3.4a *tamagawa-multiplicative-group* | AdelicAlgebraicGroups §5.1 | yes, *The `GL_1` quotient is the idele class group* | yes: 𝔸^× = 𝔸^1 × ℝ_{>0}, compactness | |
| 3.4a *tamagawa-multiplicative-group* | AnalyticNumberTheoryPartII §5.3h | yes | yes: Poisson summation, self-dual measure, 𝔸/F of volume 1 | |
| 3.4a *tamagawa-multiplicative-group* | AnalyticNumberTheoryPartII §5.3j (this head) | yes | yes: 𝒪_v^× mass 1, dx/‖x‖, 2dxdy/‖z‖_ℂ; self-dual variant ‖d_F‖^{−1/2}d^×x; zeta integrals holomorphic on Re s > 0 | changed in this pull request, consistently |
| 3.4a *tamagawa-number-unipotent-radical* | ReductiveGroups Layer 6A (item 1), on main | yes: §6A.1, by main's map of items 1–4 to §§6A.1–6A.4 | yes: filtration with vector-group quotients; `U(k) → (U/U₁)(k)` onto in characteristic zero, used for `R = F, F_v` | untouched; supplier unchanged by this pull request |
| 3.4a *tamagawa-central-induced-quotient* | ReductiveGroupsPartII RG2.1.5 *z-extension* (`surjective_points`), on main | yes | yes: central induced-torus kernel, simply connected derived group; `G̃(K′) ↠ G(K′)` for every field `K′/K`, used for `F` and every `F_v` | untouched; supplier unchanged by this pull request |
| 3.4a *tamagawa-central-induced-quotient* | ReductiveGroupsPartII RG2.3.7 *lang-theorem* (c), on main | yes | yes: `1 → H′ → H → H″ → 1` exact, smooth terms, `H′` connected, gives `H(F_q) ↠ H″(F_q)`; applied on the special fibre, torus kernel | untouched; supplier unchanged by this pull request |
| Conventions | AnalyticNumberTheoryPartII §§5.3j, 5.3h | yes | yes | order of the two ids follows the sentence |
| Summary; Scope; supplier contract; Layer 3 Dependencies | AnalyticNumberTheoryPartII §5.3j | yes | yes: "the multiplicative measure `d^×x`" | AdelicAlgebraicGroups §0.4 at this head takes the same measure |

- Source locators checked against the text: Oesterlé I.5.14 (2), printed p. 25 (Oesterle1984 lines 533, 561–562), where the Tamagawa number of `G_m` is 1. The seeded targets 2.6 and 4.1 lie outside the change, and earlier reviews verified their locators. In 3.4a, only the Tate gloss changed (Not verifiable).
- Library declarations opened at the pins: `TauCeti.GlobalNumberFields.ideleHaar`, `ideleHaar_eq_map_prod_restrictedHaar` (Ideles/Haar.lean); `infiniteIdeleHaar` (Ideles/InfiniteHaar.lean); `realUnitsMultHaar`, `complexUnitsMultHaar` (ArchimedeanMultHaar.lean); `adeleHaar`, `finiteAdeleHaar_eq_restrictedAddHaar` (Adeles/NormalizedHaar.lean); `ideleNorm`, `principalSubgroup_le_ker_ideleNorm` (Ideles/Norm/Basic.lean); `TauCeti.dedekindZeta_eulerProduct_hasProd`; Mathlib `NumberField.IdeleGroup.principalSubgroup`, `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`, `NumberField.dedekindZeta_residue`, `NumberField.absNorm_differentIdeal`.
- Cross-roadmap citations resolved: 11 rows above. The consumers on main (HermitianFormsAndLattices, at 11 places) use only `τ(G_m) = 1`, which is unchanged.
- Automatic checks: dependency check `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`. The gate's only failure is the check against changes outside the folder (set aside, below). The repository's generators report `Goals in sync: GRH (4227 items)` and `Umbrellas in sync: GRH (133 members, 4069 items)`. There are no hidden characters and no machine paths.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `declaration uses sorry` warnings (lines 86, 103) and nothing else. The pins are unchanged since `7920d6c`, and so are the two declarations and their elaborated types. The probe of R01 elaborates with only the `sorry` warning.
- Overlap facts: #3027 also changes this README and conflicts with this head. The description's merge-order block states that whichever merges second is rebased onto the first. No id is dropped or added twice.
- Description read against the head: its clause on this roadmap (the volume is `|d_F|^{1/2}κ_F`, and `τ(G_m) = 1` is unaffected) matches. Nothing to correct.
- Previous review: the one recorded for this folder (in #3027, at `f9436a3`) had no finding, so there is nothing to account for.

Overlap check: read AdelicAlgebraicGroups (main, this head, #3027), HermitianFormsAndLattices (main) and BaseChangeAndGaloisRepresentationsForUnitaryGroups (main). Shared objects: the idele measure `d^×x` is owned by AnalyticNumberTheoryPartII §5.3j and taken from there by AdelicAlgebraicGroups §0.4 and by this roadmap; `τ(G_m) = 1` is owned here (3.4a) and consumed by HermitianFormsAndLattices; nothing else is shared.

Source independence: changed passages only; 8 changed passages (the headline sentence, the conventions bullet, the statement with its locator gloss, the route, two Checks, the Examples line, the docstring bullet) compared with 3 cached sources (Oesterle1984, Sansuc1981, Steinberg1965): no shared 8-word run. Tate could not be read. The largest share is Oesterle1984's, 14 of 31 citations of printed sources. Contents were not compared, since no layer is added, removed or reordered.

Research link: 3.4a's `τ(G_m) = 1` is the base case of the Tamagawa computations of Weil (1961) and Oesterlé (1984, I.5.14), which HermitianFormsAndLattices uses for `τ(U(V)) = 2` and Siegel's main theorem; its totally complex form is used in Alpöge's formal proof (2026). This rests on the README and Oesterle1984.

Scope: mainstream mathematics — the change adds no section, target or source (it is a renormalisation). The headlines rest on Tate's thesis (Academic Press, 1967), Oesterlé, Invent. Math. 78 (1984), Sansuc, J. reine angew. Math. 327 (1981), and Steinberg (1965). The venues are as the README gives them; Oesterlé's printed running heads were read in the cached text.

## Not verifiable

- Tate 1950, §§4.3–4.4 (the gloss "Tate's measure `|d_F|^{−1/2}d^×x`", which gives `𝒪_v^×` mass `N(𝔇_v)^{−1/2}`): the book is not among the texts held for this roadmap, and I did not look elsewhere. The gloss agrees with AnalyticNumberTheoryPartII §5.3j at this head.
- The [FormalProof] declarations named in 3.4a (`GlobalTheory.T.genLin_tamagawa_volume` and two others) were not opened. The change alters only the value that their case `j = 1` is said to amount to, and that value was recomputed above.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folder flagged two lists, the regenerated GRH item and target lists, which the repository's generators report in sync. When rerun, it also flagged the six sibling roadmap folders that this pull request revises on purpose and that are its own.

## Source issues

- none

## For the human reviewers

- #3027 also rewrites this README, and its head keeps the former normalisation (headline (1): "volume `κ_F` … for the measure induced by Tate's measure"). Whichever of the two merges second must carry the `|d_F|^{1/2}` change of 3.4a through its rebase.
