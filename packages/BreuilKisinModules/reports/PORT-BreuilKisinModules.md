# PORT-BreuilKisinModules

- Branch: `roadmap/breuil-kisin-modules`, branched from main at `a5f4b9a`.
- Head commit: `5d9d6fe74ebaf428c0ec50b5aec4140f1015f30a` (`BreuilKisinModules: roadmap (README, Suggested.lean, metadata)`).
- Files: `TauCetiRoadmap/BreuilKisinModules/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder is touched.

## Checks

- Build (`lake build TauCetiRoadmap.BreuilKisinModules.Suggested`): `Build completed successfully (18239 jobs).` Warnings: 0. There is not even a `sorry` warning, because the file declares nothing (see below).
- Gate: `gate BreuilKisinModules: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable`), full output:

      depcheck: 50 roadmaps, 247 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. All ten suppliers are on main: FiniteFlatGroupsAndIntegralPadicHodgeTheory, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, AInfCohomology, PadicPeriodRings, PadicHodgeTheory, PadicLocalLanglandsForGL2Qp and PhiGammaModulesAndIwasawaCohomology.
- `roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere. The tool did not check Lean names outside TauCetiRoadmap. I checked the Mathlib names by hand at `1b1ccf4`: `PreTilt` (`Mathlib/RingTheory/Perfection.lean:623`), `WittVector.fontaineTheta` (`Mathlib/RingTheory/Perfectoid/FontaineTheta.lean:166`), `BDeRhamPlus` and `BDeRham` (`Mathlib/RingTheory/Perfectoid/BDeRham.lean:75, 88`), `WittVector.teichmuller` (`Mathlib/RingTheory/WittVector/Teichmuller.lean:93`), `WittVector.frobenius` (`Mathlib/RingTheory/WittVector/Frobenius.lean:218`) and `Polynomial.IsEisensteinAt` (`Mathlib/RingTheory/Polynomial/Eisenstein/Basic.lean:57`).
- `#check @name` scratch file: not run, because `Suggested.lean` has no declaration. There is no elaborated type to compare with the README, and nothing changed.

## Draft pull request body

Attach to every lattice in a semistable `p`-adic representation, in every Hodge–Tate weight, at every prime and over any perfect residue field, its Breuil–Kisin module, with exact zero and pole orders of the Frobenius along `E(u)`. The roadmap then builds the Galois structure that recovers the lattice from that module. It proves two recognition criteria for the module inside `W(C♭) ⊗ T`: one over `𝔖` for every lattice of finite `E`-height, and one over `A_inf` by de Rham lattices for crystalline lattices. It brings in Breuil's filtered `(φ, N)`-modules over `S` and the monodromy formula for the `G_K`-action on `A_cris ⊗ 𝔐`, and constructs the prismatic and logarithmic self-products `A^{(2)}`, `A^{(2)}_st` of the Breuil–Kisin prism with descent of étale `φ`-modules over them. On this base it reaches three results. Liu's and Du–Liu's classification of semistable lattices by `(φ, Ĝ)`-modules, with its crystalline criterion. Liu's independence of the uniformiser over an explicit subring of `A_inf`. Du–Liu's classification of semistable lattices by prismatic F-crystals on the absolute logarithmic prismatic site of `𝒪_K`, the semistable analogue of the Bhatt–Scholze crystalline equivalence. The restriction to `G_{K_∞}` forgets the Galois action, as the Kummer lattice of a uniformiser shows; these refinements put it back. The roadmap extends the crystalline functor and Kisin's finite-height theorem of FiniteFlatGroupsAndIntegralPadicHodgeTheory and the crystalline prismatic theory of PrismaticCohomologyPartIII. It uses the log prisms of PrismaticCohomologyPartIV and the Breuil–Kisin–Fargues modules of AInfCohomology.

## Dependencies still in pull requests

None. Every supplier is on main. The downstream-consumer paragraphs name CrystallineRepresentationsAndKisinModules and SelmerBoundsForAnticyclotomicTwists. Both are on main (under `TauCetiRoadmap/ShortGRH/`), are consumers rather than suppliers, and are cited as they are on main.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form: one module docstring (title "…: target signatures") that names each headline theorem and the carrier it lacks, an empty `namespace TauCetiRoadmap.BreuilKisinModules`, the single import `import Mathlib`, no `set_option`, no sorry'd data and no padding. It is kept as is. I re-checked at the pins that no headline is statable:

- At `1b1ccf4`, Mathlib has `PreTilt`, `WittVector.fontaineTheta`, `BDeRhamPlus` and `BDeRham` with no topology instance on `WittVector` and no Galois action on any of them.
- At `2fd255d`, Tau Ceti has no period ring with a Galois action, no semistable or crystalline predicate, no δ-ring or prism, and no Breuil–Kisin, Kisin or `(φ, Ĝ)`-module.
  - Its only "semistable" files concern elliptic curves and stable curves.
  - Its Fargues–Fontaine files (`TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/`) take a topology on `WittVector p R` as a hypothesis and carry no Galois action.

Every headline needs either a semistable predicate or a Galois action on `W(C♭)` (or, for 7.3, log prisms), so none is statable with simple definitions. No stand-in is stated.

## Supplier replacements and duplication removals

None. No statement of the package is already in Mathlib, in the pinned Tau Ceti, or owned by another roadmap, so nothing is deleted and *Scope and ownership* is unchanged.

The sweep was by object over every roadmap on main and every open roadmap head (`roadmaps grep`) for:

- `(φ, Ĝ)`-modules;
- `A^{(2)}_st` and self-products of the Breuil–Kisin prism;
- log prismatic F-crystals;
- Du–Liu;
- Liu's compatibility for two uniformisers;
- `R̂`, `R_{K₀}`, `S_{K₀}` and `Â_st`;
- lattices of finite `E`-height;
- the recognition criteria.

The only other mentions are:

- A passing remark in FiniteFlatGroupsAndIntegralPadicHodgeTheory (§R07.4.21: Liu gave a proof of the finite flat classification by `(φ, Ĝ)`-modules). It states no target.
- That roadmap's scope sentence owning Kisin's classification of crystalline and semistable lattices with his route to finite `E`-height. This is §R07.4.13 (b), which 1.2 (b) already cites as the contravariant effective case and extends to every weight with exact orders.
- PrismaticCohomologyPartIV's reference list (Inoue, log prismatic F-crystals). It states no target.

All supplier sections the README cites were re-read on main at `a5f4b9a` and exist with the content assumed. This covers FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1, R07.4.1–R07.4.35 as listed, PrismaticCohomologyPartIII §§7.1–7.25 as listed, PrismaticCohomologyPartIV §§8.0a, 8.7, 8.20, 8.73–8.74, AInfCohomology §§AI.0.2, AI.2.1–AI.2.3, AI.7.1, PrismaticCohomology §§0.62, 0.73, 0.76, PrismaticCohomologyPartII §3.9, PadicPeriodRings §§1.5, 3, 4.1–4.3, PadicHodgeTheory §§0.5, 0.6, 3.4, 3.5 and PadicLocalLanglandsForGL2Qp §0.2.

The two declared gaps are still open on main:

- §R07.4.15 still writes the Frobenius of `𝔖{1}` as `x ↦ c_E Eφ(x)` (gap:bk-twist-frobenius-pole).
- PadicHodgeTheory §0.6 still begins "For finite `K/ℚ_p`" (gap:breuil-ast-general-K).

Ownership against open work: I searched all 339 open roadmap heads with the tools. I read the closest open and main roadmaps listed in `scratch/overlaps.md`: PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, CohomologyComparisons, CrystallineRepresentationsAndKisinModules on main and at its open revision, SelmerBoundsForAnticyclotomicTwists, WachLatticesOverTheCyclotomicTower and RationalAnalyticPrismatization. None owns an object this roadmap owns.

One observation for the worker: an open revision of CrystallineRepresentationsAndKisinModules does three things.

- It renames its §§5.6, 5.8, 5.9 headings from "value-field modules" to "Breuil–Kisin modules", keeping the ids.
- It identifies its `N(L)` with Kisin's module of §R07.4.16 and proves its uniqueness inside the étale `φ`-module, which is a §R07.4.12 (1)-type statement and not this roadmap's 2.1, which works inside `W(C♭) ⊗ T` with the fixedness condition (i).
- It adds the reverse inclusion `E^a N(L) ⊆ S·φ(N(L))` to its §5.8 (h).

The README's *Downstream consumers* paragraph cites CRK as it is on main, as the brief requires. Two of its phrases become dated, though not false, when that revision merges:

- "Identifying them … belongs there": the identification will then be made there.
- "adds the reverse inclusion": CRK will then state it itself.

No id this README cites is dropped (the overlaps tool agrees).

## Review remarks and other edits

The accepted review (`reports/REV-PKG-BreuilKisinModules.md`) had no finding and three remarks.

- **C01** (the constant `c₀` in 3.2): already corrected in the package text. The proof route reads `E·(1 ⊗ φ)(N x) = (E(0)/φ(λ))·N_∇((1 ⊗ φ)(x))`. Recomputed on `𝔐 = 𝔖`, `x = u ⊗ 1`: left side `−uE`, right side `(E(0)/φ(λ))·(−uλ) = −uE`, using `λ/φ(λ) = E/E(0)`. Kept.
- **C02** (1.2 (a) and `G_K`-stability): already in the package ("for crystalline `V` and `T` stable under `G_K`"). Kept.
- **N01** (the letter `c` with five meanings): applied.
  - `𝔖{1}` already used `c_E` and 5.2 used `n₀`.
  - `c = φ(E)/p` in 4.1 (a) and 4.2 *Checks* is now `η`.
  - 4.4 (d) called the same element `ν`, which 6.1 also uses for `π♭/π′♭`; it now reads `φ(E) = pη` with `η` the unit of 4.1 (a).
  - The descent datum of 4.5 is now `ψ`.
  - The Kummer cocycle `c(g)` and `c_E` keep their letters.

Fixes from my own reading as a reviewer:

1. **3.2, the operator `N_∇`.** The package wrote "`𝓜 = 𝒪 ⊗ 𝔐` with Kisin's operator `N_∇`", which reads as if `N_∇` were determined by `𝔐`. It is not.
   - `T_π(−1)` and `ℤ_p ⊕ ℤ_p(−1)` have the same Breuil–Kisin module `𝔖 ⊕ 𝔖{−1}` (1.2, *Checks*).
   - `D_st` has `N(y₁) = y₀ ≠ 0` for the first and `N = 0` for the second.
   - By 3.1 full faithfulness `𝒟_𝔐` cannot then be the same filtered `(φ, N)`-module for both.

   The text now says that `N_∇` is transported from Kisin's `𝓜(D)` through the identification of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.13, is attached to `T` and not to `𝔐` alone, and gives this pair as the witness. Nothing stated becomes false. The last Check of 3.2 was already careful to claim that only `Fil^i 𝒟_𝔐` and the `φ`-equivariant section depend on `𝔐` alone.
2. **1.2, the least orders.** "The least `a`, `b` are `max(0, −w_min)`, `max(0, w_max)`" takes a maximum over the weights, which is empty for `V = 0`. It now reads "when `V ≠ 0` (and `0, 0` for `V = 0`)", in agreement with the rank-zero Check.
3. **4.4 (d).** The sum `Σ_{i=1}^{p}(C(p,i)/p)μ^{i−1}` has the non-integral coefficient `1/p` at `i = p`, so a reader may doubt that `φ(w)` lies in `R_{K₀}`. The route now notes that this term is `μ^p/p = (p − 1)!·γ_p(μ)`, so `φ(w)` is a polynomial in `η^{−1}` and the `γ_i(μ)`. It also says that `η` is the unit of 4.1 (a).

The README was already in the required order: Summary, How to read the build, Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts, References. It needed no reordering. The opening overview is 475 words before *How to read the build*.

## Adversarial mathematics pass (values computed)

| Statement | Instance | Computed | Result / change |
|---|---|---|---|
| *Conventions*: `ξ = μ/φ^{−1}(μ)` generates `ker θ`, `ξ̃ = φ(ξ)` generates `ker θ̃` | definition | `ξ = Σ_{i<p}[ε^{1/p}]^i`, `θ(ξ) = Σ ζ_p^i = 0`; `θ̃(φ(ξ)) = θ(ξ) = 0`; `θ(φ(ξ)) = Σ_{i<p} 1 = p ≠ 0` | holds |
| *Conventions*: Kummer cocycle `c(gh) = c(g) + χ(g)c(h)` | `ε(gh) = g(ε(h))·ε(g)` | `g(ε^{c(h)}) = ε^{χ(g)c(h)}`, so `ε(gh) = ε^{c(g)+χ(g)c(h)}`; `c = 0` iff `g` fixes every `π_n` iff `g ∈ G_∞` | holds |
| *Conventions*: `𝔖{1}` has a simple pole | `x = μ^{−1} ⊗ ε` in `𝔖{1} ⊗_{ι₁} A_inf` | `φ(μ) = [ε]^p − 1 = μ·Σ_{i<p}[ε]^i = ξ̃μ`, so `φ(x) = ξ̃^{−1}x`, and `ι₁(E)` generates `ker θ̃` (§R07.4.16) | pole order exactly 1; `𝔖{−1}` zero order exactly 1 |
| *Conventions* table: `ι₀` lattice of `ℤ_p(1)` | apply `φ ⊗ 1` | `(φ ⊗ 1)(φ^{−1}(μ)^{−1}(A_inf ⊗ T)) = μ^{−1}(A_inf ⊗ T)`, the `ι₁` entry | rows consistent |
| *Conventions*: effective iff weights `≤ 0` | `ℤ_p(1)`, `ℤ_p(−1)` | weight 1: `φ(e) = c_E E^{−1}e`, not effective; weight −1: `φ(e) = c_E^{−1}Ee ∈ 𝔖e` | holds |
| 1.1: `ℤ_p(1)` has no effective module | rank-one lattices in `𝒪_ℰ ⊗ 𝔖{1}` | an effective `𝔑` would be a Breuil–Kisin module realising `ℤ_p(1)`, so `𝔑 ≅ 𝔖{1}` by full faithfulness (PrismaticCohomologyPartIII §7.23), which is not effective | holds (finite height here, not in Gao's sense) |
| 1.1 *Checks*: `u𝔖 ⊂ 𝒪_ℰ` | `φ(u) = u^{p−1}·u` | `u^{p−1}` is not a unit of `𝔖[1/E]`, since `E ∤ u^n` because `E(0) ≠ 0`; cokernel `u𝔖/u^p𝔖`, and `E^n ∉ u^{p−1}𝔖` | Check true |
| 1.2 bounds | `𝔐 = 𝔑 ⊗ 𝔖{b}`, `E^{a+b}𝔑 ⊆ φ(𝔑) ⊆ 𝔑` | `E^bφ(𝔐) = φ(𝔑) ⊆ 𝔐`; `E^a𝔐 = E^a𝔑 ⊆ E^{−b}φ(𝔑) = φ(𝔐)` | holds |
| 1.2 optimality | weight `−a` of `V` | weight `−a−b` of `V(−b)`, jump `a + b` of `D_st(V(−b))`, so `𝒪/E^{a+b}` occurs in the §R07.4.6 (1) cokernel | holds |
| 1.2 least orders | `ℤ_p(1)`; `ℤ_p(1) ⊕ ℤ_p(−1)`; `V = 0` | `ℤ_p(1)`: `a = max(0, −1) = 0`, `b = 1`; `𝔖{1}` has `𝔐 ⊆ E^{−1}𝔐 = φ(𝔐)`, zero order 0; sum: `1, 1`; `V = 0`: formula undefined | **clause added for `V = 0`** |
| 1.2 *Checks*: Kummer lattice | `T_π` | class of `π` has infinite order (valuation 1), so not split over `G_K`; `π` has compatible `p`-power roots in `K_∞`, so the class dies on `G_∞` | Check true |
| 1.3 (c), lower inclusion | dual argument on `T^∨(−h)` | `φ^{−1}(μ)^h M₀(T)^∨ ⊆ (A_inf ⊗ T)^∨` dualises to `A_inf ⊗ T ⊆ φ^{−1}(μ)^{−h}M₀(T)` | holds |
| 1.3 *Checks*: `ℤ_p(−1)`, `h = 1` | `θ(φ^{−1}(μ)) = ζ_p − 1 ≠ 0` | left inclusion is an equality; right one strict | Check true |
| 2.1 *Checks* 1: `N = u^k𝔐` | pole order `≤ b` | `E^m u^k𝔐 ⊆ u^{pk}φ(𝔐) ⊆ u^{pk}E^{−b}𝔐` gives `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐`, impossible since `E(0) ≠ 0` | Check true |
| 2.1 *Checks* 2: hypothesis (iii) | `v = [π♭]^{1/p}` (`ι₀`) | `φ(v) = [π♭] = ι₀(u)`; modulo `p`, `u^{1/p} ∉ k((u))`, so `1, v` are independent and `𝔐 ⊕ v𝔐` has rank `2d` | Check true |
| 2.1 *Checks* 3: hypothesis (ii) | `(1 + u)/(1 + u^{1/p})` mod `p` | `= (1 + u^{1/p})^{p−1} = Σ_i (−1)^i u^{i/p} + …`, coefficient of `u^{1/p}` is `−1 ≠ 0`, not in `k((u))`, so not in `𝒪_ℰ ⊇ 𝔖[1/E]`; `p = 2`: `1 + u^{1/2}` | Check true |
| 2.1 *Checks* 4: pointwise fixedness | `x ∈ W(k̄)^×`, `φ(x) = ax` | `φ^f(x) = a^f x ≠ x` since `a` is not a root of unity; `ι₀(𝔖) ∩ W(k̄) = W(k)`; `G_∞ → Gal(k̄/k)` onto since `K_∞/K` is totally ramified | Check true |
| 2.2 *Checks*: `ℤ_p(1)` | `μ^{−1} ⊗ ε`; `(μφ^{−1}(μ))^{−1} ⊗ ε` | `φ^n(μ) = μ·φ(ξ)⋯φ^n(ξ)`, valuation 1 in `B⁺_dR`; second: `n = 0` valuation 1, in `Ξ = ξ^{−1}(T ⊗ B⁺_dR)`; `n = 1`: `φ(μ)μ` valuation 2, not in `Ξ`; `φ^{−1}(μ)^{−1} = ξ/μ ∈ A_inf[1/μ]` | Check true |
| 2.2 (c) from (a) | apply `φ^{−1}` | `x ∈ M₀` iff `φ(x) ∈ M₁` iff `φ^n(x) ∈ Ξ` for all `n ≥ 1` | holds; `ℤ_p(−1)`: `φ^{−1}(μ)` is a unit of `B⁺_dR`, so `n = 0` fails |
| 3.1: `φ(Fil^i S) ⊆ p^iS`, `0 ≤ i ≤ p − 1` | `φ(E^j/j!) = p^jη^j/j!` | `j < p`: valuation `j ≥ i`; `j ≥ p`: `j − v_p(j!) ≥ j − (j−1)/(p−1) ≥ p − 1 ≥ i`; `p = 2`: `j − v_2(j!) ≥ 1` | holds |
| 3.1: `Nφ = pφN` on `S` | `u` | `N(u^p) = −pu^p = pφ(−u)` | holds |
| 3.1 *Checks*: jump at 1 | `D = K₀e` | `Fil¹ = 𝒟`, `Fil² = Fil¹S_{K₀}e`; `Fil³`: `s = (u − π)g`, `N(s) ≡ −πg(π)` mod `Fil¹`, so `g(π) = 0` and `s ∈ Fil²` | Check true (`Fil^i = Fil^{i−1}S_{K₀}e`) |
| 3.1 *Checks*: essential image | `𝒟 = S_{K₀}`, `Fil^i = 𝒟` | axioms hold trivially; `f_π(Fil^i) = K` for all `i` | not a `𝒟(D)` |
| 3.2 (c) *Checks*: `h = 2` on `𝔖{−1}` | `A = c_E^{−1}E`, `B = c_EE` | coordinate of `s(1 ⊗ e)` is `s/(c_EE)`; it lies in `E^{−2}Fil²` iff `Es ∈ Fil²` iff `s ∈ Fil¹` (division property) | Check true |
| 3.2 *Checks*: `α` not a basis | `f = Σ p^{⌊m/2⌋}E^{p^m}/(p^m)!` | `f/E` has coefficient `p^{⌊m/2⌋−m}` at `E^{p^m−1}/(p^m−1)!`, unbounded | Check true |
| 3.2 *Checks*: the branch is forced | `K = ℚ_p`, `π = p(1+p)`, `T_π(−1)` | `g(y₁) = f₀⊗(log[π♭] + c(g)t) − χ(g)^{−1}(f₁ + c(g)f₀)⊗χ(g)t = y₁`; `φ(y₁) = py₁`; `N(y₁) = y₀`; branch `log π = 0`: `y₁ ∈ Fil¹`; branch `log p = 0`: `y₁ − log(1+p)y₀ ∈ Fil¹`, `log(1+p) ≠ 0` | Check true |
| 3.2: is `N_∇` determined by `𝔐`? | `T_π(−1)` vs `ℤ_p ⊕ ℤ_p(−1)` | same `𝔐 = 𝔖 ⊕ 𝔖{−1}`; `N ≠ 0` vs `N = 0` on `D_st`; `D ↦ 𝒟(D)` is fully faithful, so `𝒟_𝔐` must differ | **clarified: `N_∇` attached to `T`** |
| 3.3 (a): well defined over `S` | `s = u` | `Σ_i γ_i(−ℓ)N^i(u) = Σ_i γ_i(ℓ)u = [ε(g)]u = g([π♭])`; Leibniz gives `g(s x) = g(s)g(x)` | holds |
| 3.3 (d): `s(y)` is `N`-invariant | `N(log[π♭]) = 1` | `N(Σ_n (−ℓ)^n/n! N^n y) = −Σ_{n≥1}(−ℓ)^{n−1}/(n−1)! N^n y + Σ_n (−ℓ)^n/n! N^{n+1} y = 0` | holds |
| 3.3 *Checks*: sign and factor `e` | `N² y = 0` | `g(y − ℓNy) = (y − ℓNy) − log[ε(g)]Ny`; with `N_abs = −N/e`: `+ e·log[ε(g)]N_abs y` | Check true; agrees with PadicHodgeTheory §0.6 (`N = −N_π/e`, `N(u_π) = −1/e`, so `−e·(−1/e) = 1`) |
| 4.1 (a): `η = φ(E)/p` unit of `O_max` | `φ(E) = E^p + pa` | `a(0) = σ(E(0))/p − E(0)^p/p ∈ W^×`; `η = a + p^{p−1}(E/p)^p` | holds |
| 4.2 *Checks*: `φ(w)` | `φ(𝔶) = (1+𝔶)^p − 1`, `𝔶 = Ew` | `φ(w) = η^{−1}(Σ_{i<p}(C(p,i)/p)𝔶^i + E^pw^p/p)` | identity true (after renaming) |
| 4.3 *Checks*: `ι_A(z) = ι_st(xw)` | `ι_A(y) = τ([π♭]) = [ε][π♭]` | `([ε] − 1)[π♭]/ι₀(E) = [π♭]μ/ι₀(E)`; `ι_st(x(1+𝔶)) = [π♭][ε]` | consistent |
| 4.3 (d): Taylor expansion | `g(E(u)) = E(u + u([ε]^{c}−1))` | `g(E)/E = 1 + Σ_{i≥1}(E^{(i)}(u)/i!)u^i([ε]^c−1)^{i−1}·([ε]^c−1)/E` | as stated |
| 4.4 (d): `φ(w)` in `R_{K₀}` | `φ(ι_st w) = φ(μ)/(pη)` | `= η^{−1}μΣ_{i=1}^p(C(p,i)/p)μ^{i−1}`; term `i = p` is `μ^p/p = (p−1)!γ_p(μ)`; `η` a unit of `𝔖⟦E^p/p⟧ ⊂ S` since `v_p((pn)!/p^n) = v_p(n!) → ∞` | holds; **`i = p` term made explicit** |
| 4.4 *Checks*: `μ ∈ R̂` | `t^n/n! = t^{{n}}p^qq!/n!` | `v_p(n!) ≤ q`, so the coefficient is integral, with valuation `≥ v_p(q!) → ∞` | Check true; `t ∉ A_inf` |
| 4.5 (b): direction | linearisation of `γ` | `W ⊗_{γ∘ι₀} M → W ⊗_{ι₀} M`, `a ⊗ m ↦ aγ(m)`; its inverse runs `W ⊗_{ι₀} M → W ⊗_{γ∘ι₀} M`, the direction of `ψ` along `e_γ` (`i₁ ↦ ι₀`, `i₂ ↦ γ∘ι₀`) | consistent |
| 5.1 *Checks*: axiom (3) | `K = ℚ_p(ζ_p)`, `π = ζ_p − 1`; `p = 2` | `K₁ = K(π^{1/p}) ⊂ K_∞`, Galois (since `μ_p ⊂ K`), ramified; `G_K` acts on `W(k) ⊗ T` through `Gal(K₁/K) ≠ 1`; `p = 2`: `K = ℚ₂`, `K₁ = ℚ₂(√−2)` | Check true |
| 5.3 (iii): sign | `D̄ = K₀e₀ ⊕ K₀e₁`, `Ne₁ = e₀` | `τ(e₁ + ℓe₀) = e₁ − te₀ + (ℓ + t)e₀ = e₁ + ℓe₀`; the opposite sign gives `+2t` | Check true; consistent with 3.3 (d) (`exp(ℓN)` inverts `exp(−ℓN)`) |
| 5.4 *Checks*: canonical splitting | `Hom_{G_∞}(ℤ_p, ℤ_p(±1))` | `χ(G_∞)` is open in `χ(G_K)`, hence infinite, so `ℤ_p(±1)^{G_∞} = 0` | Check true |
| 6.1 *Checks* 3 | `K = ℚ_p`, `π′ = p`, `π = p(1+p)`, `p` odd | `θ` would force `1 + p = [ν̄]`, a root of unity: false. `H¹(Gal(F/ℚ_p), μ_p) = 0`, since a generator acts on `μ_p` by a scalar `≠ 1`, so `p`, `1+p` stay independent in `F^×/p`. A `p`-th root of `1+p` in `ℚ_p(p^{1/p^m})` would put `1+p` in `⟨p⟩F^{×p}`. So `π₁ ∉ K′_∞` | Check true |
| 6.2 *Checks* | `ℤ_p(1)` | `μ^{−1}(A_inf ⊗ ℤ_p(1))` involves no uniformiser | identity, true |
| 6.3 *Checks* | `ℤ_p(−1)` | `g(t ⊗ ε^∨) = χ(g)t ⊗ χ(g)^{−1}ε^∨`; weight −1 gives jump 1 | Check true |

## Unresolved

- The two supplier gaps the review accepted the package conditionally on remain open on main: gap:bk-twist-frobenius-pole (§R07.4.15) and gap:breuil-ast-general-K (PadicHodgeTheory §0.6). They are stated in *Exact supplier contracts* in the form main roadmaps use ("What … must provide (gap:…)"). The gate accepts them.
- I did not re-open the source texts. Locators are as the accepted review sampled them; the pass above recomputes the mathematics.
- No suspicious instruction was found in any text read.


Pull request: #4056 (roadmap/breuil-kisin-modules at 5d9d6fe)
