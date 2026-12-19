# Review of BGGCategoryO (pull request #7170 at 20b605b)
**Verdict:** needs changes

**Summary.** Changes are needed, for two statements. The classification of projective functors in §3.3 picks the wrong representative of a class (`μ` maximal in its `W_λ°`-orbit, where Bernstein–Gelfand and the roadmap's own §3.1 Check need `μ` minimal), so `F_{μ,λ} M(λ) ≅ P(μ)` is false on every singular block; and the BGG–Lepowsky resolution of §7.4 omits the hypothesis that `L(λ)` is finite-dimensional, which §2.6 has, and fails at `λ = −ρ`. All eleven findings of the previous review are repaired. There are three small corrections and one format note. Left for humans: Humphreys, the most-cited source, and Soergel 1990, Kumar, Kac–Kazhdan and Cline–Parshall–Scott could not be read here.

## R01 (P1) — In the classification of §3.3 the representative must have `μ` minimal in `W_λ° · μ`, not maximal; as written `F_{μ,λ} M(λ) ≅ P(μ)` is false on singular blocks

An implementer who takes the classification bullet of §3.3 (lines 553–559) as stated will try to construct a projective functor that does not exist. The text says "each class has a representative with `λ` dominant and `μ` maximal in `W_λ° · μ`", and then `F_{μ,λ} M(λ) ≅ P(μ)`. Take `sl₂` and `λ = −1`, which is dominant with `W_λ° = {1, s}`. The class of `(0, −1)` is `{(0, −1), (−2, −1)}`, and its representative with `μ` maximal is `(0, −1)`, so the text asks for an indecomposable projective functor `F` with `F M(−1) ≅ P(0) = M(0)`. There is none: `F M(−1)` is a direct summand of `pr_0(E ⊗ M(−1))`, which is projective with Verma factors `M(−1 + ν)`, `ν = ±1` in equal numbers, hence a sum of copies of `P(−2)`. The functor of this class is translation out of the wall, and §3.1's own Check gives its value `T_μ^λ M(−1) = P(−2)`: the minimal `μ`.

Bernstein–Gelfand's proper notation (§3.3, p. 261; BernsteinGelfand lines 612–615, the relation symbol read from the page image because the extraction drops it) requires `χ` dominant and `ψ < wψ` for every `w ∈ W_χ`, that is `ψ` minimal in its orbit. On the principal block `W_0° = 1` and nothing changes.

Repair: replace "`μ` maximal in `W_λ° · μ`" by "`μ` minimal in `W_λ° · μ`". The `sl₂` instance above would make a Check that tells the two apart.

## R02 (P2) — The BGG–Lepowsky resolution of §7.4 lacks the hypothesis that `L(λ)` is finite-dimensional

§7.4 (line 912) states the resolution "for `λ` dominant integral". In this roadmap's Conventions, dominant means `⟨λ + ρ, α^∨⟩ ∉ ℤ_{<0}`, which admits singular weights; §2.6 therefore adds "with `L(λ)` finite-dimensional", and §7.4 does not. Take `sl₂`, `𝔭 = 𝔟`, `λ = −1 = −ρ`: `λ` is dominant and integral, `^I W = W`, `m = 1`, and the asserted sequence is `0 → M(−1) → M(−1) → L(−1) → 0`, which is not exact because `M(−1) = L(−1)`. For `𝔭 = 𝔤` the term `C_0 = M_I(−1)` is not even defined, since `−1 ∉ Λ_I^+`. The Check "`𝔭 = 𝔟`: the resolution is that of §2.6" holds only under §2.6's hypothesis.

Repair: write "for `λ` dominant integral with `L(λ)` finite-dimensional (`⟨λ, α^∨⟩ ∈ ℕ` for every simple `α`)", as in §2.6.

## C01 — The module docstring says the Gabber–Kac theorem is not statable, but the form §1.1 proves is statable at the pins

The docstring of `Suggested.lean` (line 47) gives as reason that "the pins have no contragredient Lie algebra `𝔤̃(A)/𝔯`". §1.1 proves `𝔯 = 0` inside `𝔤(A)`, which needs no such carrier: the pinned Tau Ceti has the map `TauCeti.KacMoody.cartanElement R : H →ₗ[K] PresentedLieAlgebra R` (`Algebra/Lie/KacMoody/Basic.lean`), and the following elaborates with the file's Kac–Moody binders.

```lean
theorem gabberKac_probe (J : LieIdeal K (PresentedLieAlgebra R))
    (hJ : ∀ h : H, cartanElement R h ∈ J → cartanElement R h = 0) : J = ⊥ := sorry
```

Either state it, or change the reason (for instance, that in this roadmap it is a short corollary of KacMoody §1.3 and not a headline).

## C02 — `A_λ` names two different algebras

§2.4 (line 449) sets `A_λ = End_O(P)^op` and writes `Hom_O(P, −) : O_λ ≃ mod-A_λ`; §6.2 (line 790) sets `A_λ = End_O(P_λ)`, as BGS do with right modules. The two are isomorphic through the duality of §2.2, so no statement fails, but a reader matching §2.4's quasi-hereditary algebra with §6.2's Koszul grading has to notice the switch. Use one convention, or say in §6.2 that its `A_λ` is the opposite of §2.4's and that the duality identifies them. With `A_λ = End_O(P)^op`, `Hom_O(P, M)` is a left `A_λ`-module, so "mod-`A_λ`" in §2.4 would also want a word on which side is meant.

## C03 — The route of §4.1 refers to "(i)" and "(ii)", which label nothing

The route paragraph of §4.1 (lines 612–613) says "(i) is classical invariant theory … (ii) by deformation", but the two bullets above it carry no such labels and neither splits into two parts named so. Presumably (i) is the description of the image of `Z(𝔤) → C` as `C^{W_λ}` and (ii) the statement on the kernel; say which.

## N01 — A docstring points at the wrong section

The docstring of `IsKacKazhdanStep` (line 184) says "README §1.3"; the README introduces the step in §1.4.

## Questions for the author

- §4.3 cites "Soergel Theorem 12 and the Bemerkung after it" for `V ∘ Θ_s ≅ C ⊗_{C^s} V`, and §4.4 cites "Soergel Theorems 10 and 11" for the equivalences of blocks, with Theorem 10 for the description of `End P` by coinvariants of `W_[λ]`. Is that the paper's numbering? Soergel 1990 could not be read here (the publisher refused the request), so the assignment of the three numbers is unchecked.
- §0.2 cites "Humphreys Theorem 3.3" for the fact that every simple object of `O` has endomorphism ring `k`; §2.2 cites the same theorem for `Ext^1_O(M(μ), M(λ)^∨) = 0`. Is the first locator intended (the statement on highest weight modules is in Humphreys §1.2–1.3)? Humphreys could not be read here.

## Earlier findings

- R01 (two-sided reduction in §4.3): repaired. "`Hom^•(B, B′) ⊗_R K ≅ Hom_C(B ⊗_R K, B′ ⊗_R K)`", with the `sl₂` Check giving dimensions `2` against `1`.
- R02 (translation of projectives): repaired. "`T_μ^λ P(w · μ) ≅ P(w · λ)` when `w · μ` lies in the upper closure of the facet of `w · λ`", with the `sl₂` Check.
- R03 (morphism theorem): repaired. "on the category of `𝔤`-modules annihilated by `J_χ`", with the Casimir Check.
- R04 (extension closure): repaired. "lies in `O` exactly when `𝔥` acts semisimply on it" (§0.1); "under extensions in `O`, so that it is a Serre subcategory" (§7.1).
- R05 (grading rule): repaired. "`K(M⟨n⟩) = K(M)[n]⟨n⟩`", shift convention fixed in §6.2, grading witness added.
- R06 (Gabber–Kac ownership): repaired. "Route: KacMoody §1.3, base changed to `K` by §0.2"; the sentence about supplying an earlier roadmap is gone.
- R07 (restated supplier material): repaired. §§0.1, 0.3, 2.2, 7.1 cite LocallyAnalyticRepresentationsOfLocalGroups §§4.2, 4.4; §5.1 cites SpringerResolutionAndCharacteristicCycles §11.3 ("it is cited from there").
- R08 (needs lines): repaired. §5.2 no longer needs §5.1 (its Check alone uses it); the last bullet of §2.4 is removed.
- R09 (statable headline): repaired. `CategoryO`, `enoughProjectives_categoryO`, `projective_vermaModule_of_isDominant` are stated.
- R10 (Serre-relator weights): repaired, the route that contained the formula being replaced.
- R11 (DGAInfinity pointer): repaired. "constructed in BGS Theorem 2.12.6 (DGAInfinity §11.2b)".
- C01, C02, C03: repaired (`Module.rank`; "Theorem 1.1"; the description lists both suppliers). C04: partly: the two articles are now cited, Backelin still "as reported in Humphreys §13.15" without a theorem number. N01, N02: repaired.

## Verified sound

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.1 extensions; reductive form | `sl₂`, `K[t]/t²` induced; `gl₂`, `ζ = tr` | `h ↦ λ+t` not semisimple, not in `O`; kernel `U(𝔟)v ∩ M′` finite-dimensional by Noetherianity; `ζ` constant on cones | holds | none |
| §0.2 transfer | finitely generated `k₀ ⊆ K`; `sl₂` `End L(λ)` | `k₀` embeds in `ℂ`; `End L(λ) = k` (weight space `λ` is a line) | holds | question (locator) |
| §1.1 `𝔯 = 0` | `A = (2)`; `diag(2,2)` | `[e₁,[f₁,f₂]] = −a₁₂f₂ = 0`, `[e₂,[f₁,f₂]] = a₂₁f₁ = 0`; `(x,y)ν⁻¹(α) ∈ 𝔯 ∩ H = 0` | holds | C01 |
| §1.3 determinants | `sl₂`, `η = nα`; `A₁^(1)`, `η = δ` | `n!∏_{j<n}(λ(h)−j) = n!∏_{k≤n}(⟨λ+ρ,α^∨⟩−k)`; factor `(λ+ρ,δ)`, exponent `1·𝒫(0) = 1` | holds | none |
| §1.4 BGG, Kac–Kazhdan (Lean) | `sl₂` `λ = 0, −1, ½`; `sl₃` `λ = 0`; `A₁^(1)` critical; `I = ∅` | `M(0)`: `L(0), L(−2)`; `M(−1)`, `M(½)` simple; six factors once; steps `λ − nkδ` (`0 = 0`); no roots | holds | none |
| §1.5 simplicity, `W_[λ]` | `sl₃`, `λ = ½ϖ₁`; `sl₂` `λ = −2, 0` | pairings `½, 0, ½`; `W_[λ] = {1, s₂}`; `M(−2)` simple, `M(0)` projective not simple | holds | none |
| §2.4 highest weight structure | `sl₂` principal | Hom dimensions `1, 2, 1, 1`, total `5`; gldim `2 = 2ℓ(w₀)` | holds | C02 |
| §2.5 tilting | `sl₂`: `T(−2)`, `T(0)`, `T(−1)` | `T(−2) = M(−2)`; `T(0) = P(−2)` (factors `M(0)`, `M(−2)`, self-dual); `T(−1) = M(−1)` | holds | none |
| §2.6 BGG resolution | `sl₂`, `λ = n`; `λ = −ρ` | `0→M(−n−2)→M(n)→L(n)→0`; `−ρ` excluded by "finite-dimensional" | holds | none |
| §3.1 translation | `sl₂`, `−2 ↔ −1`; adjunction count | `T P(−2) = M(−1)²`; `T_μ^λ M(−1) = P(−2)`; survivor `y` is the one with `y·μ` in the upper closure | holds | none |
| §3.3 classification | `sl₂`, `λ = −1`, class `{(0,−1), (−2,−1)}` | "maximal" gives `P(0) = M(0)`; `pr_0(E ⊗ M(−1)) = P(−2)^n`; BG requires `ψ < wψ` | false | R01 |
| §3.3 morphisms, `K₀` | `sl₂`; BG Theorems 3.4, 3.5 | Casimir `≠ 0` on `P(−2)`, `0` on Vermas; `θ_s` matrix all `1`, square `2×` | holds | none |
| §3.4 twisting | `sl₂`, `λ = 0`, `λ = −2` | `e f^{−k}v = −k(λ+k+1) f^{−k−1}v`: `T_s M(0) = M(−2)`; at `λ = −2` it is `M(0)^∨`, excluded by `s·λ < λ` | holds | none |
| §4.1 Endomorphismensatz | `sl₂` `λ = 0`; `λ = −ρ` | `End P(−2) = K[x]/x²`, dim `2 = |W/W_λ|`; `C^W = K = End M(−ρ)` | holds | C03 |
| §4.3 comparison | `sl₂`, `x = y = s` | one-sided `R/R^s_+R`, dim `2`; two-sided dim `1`; `End_C(D_s)` dim `2` | holds | none |
| §4.4 block equivalences | `sl₃`, `λ+ρ = ½ϖ₁−ϖ₂` and `½ϖ₁` | pairings `½, −1, −½`: `W_[λ] = {1, s₂}`, regular; `½, 0, ½`: `W_λ° = W_[λ]` | holds | question (numbering) |
| §5.1 KL, regular and singular | `sl₂`; `S₄`; wall `−2 → −1` | `P_{1,s}(1) = 1`; `P_{1,z} = 1+q` for `3412`, `4231`; survivor `x` maps `Φ_λ⁺` to positive roots: minimal | holds | none |
| §5.1 against Springer §11.3 | `w·(−2ρ) = ww₀·0` | `m_{w,v} = [M(ww₀·0):L(vw₀·0)] = P_{w₀w,w₀v}(1)`, same indices; `P_{w₀yw₀, w₀zw₀} = P_{y,z}` | agrees | none |
| §5.2 graded Homs | `sl₂`; uniqueness of `MᵀM` | dims `1,1,1,2`, total `5`; unitriangular factor unique (lower ∩ upper unitriangular `= I`) | holds | none |
| §6.1 Koszul rings | BGS lines 45–49, 171–172, 204–205, 889 | Definition 1.1.2, Theorems 1.2.5, 1.2.6, 2.12.6 as cited; DGAInfinity §11.2b states 2.12.6 | holds | none |
| §6.2 Koszulity | BGS lines 31–34, 102–103, 187, 1566, 1627 | Theorem 1.1.1; Remark (2) self-duality; `(M⟨n⟩)_j = M_{j−n}`; 3.9.1, 3.10.2 | holds | C02 |
| §6.3 duality | BGS lines 84, 90–95, 1682–1686; `sl₂` | `L^𝔮_x = L(x⁻¹w₀·0)`: `x⁻¹w₀·0 ∈ Λ_I⁺` iff `x` longest; `[n]⟨n⟩`; arrow ↦ `Ext¹(L_y⟨−1⟩, L_x)` | holds | none |
| §7.1 `O^𝔭` | `𝔭 = 𝔤`; Mazorchuk line 1112; main §4.2 | Serre subcategory; same definition as LocallyAnalyticRepresentationsOfLocalGroups §4.2 | holds | none |
| §7.2 parabolic Vermas | `𝔭 = 𝔤`, `𝔭 = 𝔟` | `M_I(λ) = L(λ)`, Weyl's formula; `M_∅ = M`; character sum over `W_I` gives the alternating KL sum | holds | none |
| §7.3 projectives, Zuckerman | head of `Γ^𝔭 P(λ)`; Mazorchuk lines 1114–1118 | quotient of `P(λ)` in `O^𝔭` has head `L(λ)`: zero unless `λ ∈ Λ_I⁺`; left adjoint = maximal quotient | holds | none |
| §7.4 BGG–Lepowsky | `sl₃`, `I = {α₁}`, `λ = 0`; `sl₂`, `𝔭 = 𝔟`, `λ = −ρ` | `^IW = {1, s₂, s₂s₁}`, `m = 2`; at `−ρ`: `0→M(−1)→M(−1)→L(−1)→0` not exact | fails at `−ρ` | R02 |
| §7.5 parabolic Koszul duality | BGS line 1627; Mazorchuk lines 2629–2637 | `A_Q`, `A^Q` Koszul; Theorem 10.16 (a), (b) as cited | holds | none |
| Lean: all 18 declarations | `#check @` each; one-tactic probes | types match README statements; `simp`, `rfl`, `infer_instance` close none of the ten theorems | holds | none |

- Source locators checked against the text: BGS 12 (Definition 1.1.2; Theorems 1.1.1, 1.1.3, 1.2.5, 1.2.6, 2.12.6, 3.7.1, 3.9.1, 3.10.2, 3.11.1; Remark (2); the shift convention), Bernstein–Gelfand 5 (Lemma 3.2, Theorems 3.3, 3.4, 3.5, §1.5), Mazorchuk 2 (§4.6, Theorem 10.16), Elias–Williamson 1 (Theorem 1.1).
- Library declarations opened at the pins: `TauCeti.IsCategoryO` and its closure lemmas (`Algebra/Lie/CategoryO/Basic.lean`), `TauCeti.vermaCentralCharacter_eq_iff` (requires `IsAlgClosed`, as §2.1 says), `TauCeti.CartanRealization` (independent roots and coroots), `CartanRealization.InvariantForm`, `posRootCone`, `KacMoody.rootSpace`, `KacMoody.cartanElement`, `jordanHolderMultiplicity`, Mathlib `RootPairing.Base.IsPos`; no antidominance, strong linkage, Kac–Kazhdan or Shapovalov statement at the pins.
- Cross-roadmap citations resolved (table below): 24 rows, suppliers read on main and SoergelBimodules at its open head; every listed id of every needs line is read by the citation tools (104 citations, none dropped).
- Dependency check output: `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the ten `sorry` warnings; no `set_option`, no sorried data.
- Downstream use: BGG theorem, 6 clauses: `𝔤` split Killing → Mathlib `IsKilling`, `IsTriangularizable`; base → `RootPairing.Base`; `M(λ)` → Tau Ceti `VermaModule`; `L(μ)` → `irreducibleQuotient`; subquotient → `IsLieSubquotient`; `μ ↑ λ` → `StronglyLinked` with `weylVector`.
- Downstream use: Kac–Kazhdan theorem, 7 clauses: `A` → `SymmetrizableDatum`; realization → `CartanRealization`; `𝔤(A)` → `KacMoody.PresentedLieAlgebra`; form → `InvariantForm`, `hB`, `dualForm`; `ρ` → `hrho`; positive roots → `IsPositiveRoot`; `M(λ)`, `L(μ)` → `KacMoody.VermaModule`, `IrreducibleModule`.
- Downstream use: Kazhdan–Lusztig conjecture, 6 clauses: `λ` antidominant regular integral → Conventions; `(W,S)` → ReflectionInvariantTheory §3.1; `[M:L]` → §0.3; `P_{x,w}` → KazhdanLusztigCombinatorics §1.3; principal block → SpringerResolutionAndCharacteristicCycles §11.3; other blocks → §§3.1, 4.4. Not statable: no Kazhdan–Lusztig polynomials at the pins.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | KacMoody §§3.1, 3.3 | main | yes | Kac's `O`, finite-type comparison |
| §0.1 | LocallyAnalyticRepresentationsOfLocalGroups §4.2 | main | yes | (i): Noetherian, Artinian, closure; any field of characteristic zero |
| §0.2 | KacMoody §3.4 | main | yes | contravariant form |
| §0.3 | KacMoody §§3.3, 4.1–4.2 | main | yes | completed characters |
| §0.3 | LocallyAnalyticRepresentationsOfLocalGroups §4.2 | main | yes | finite Jordan–Hölder series |
| §1.1 | KacMoody §§1.1–1.3 | main | yes | §1.3: nondegenerate `𝔤_α × 𝔤_{−α}`, `[x,y] = (x,y)ν⁻¹(α)` on the Serre presentation |
| §1.3 | KacMoody §§1.2–1.4, 3.4, 4.2–4.3 | main | yes | |
| §1.4 | KazhdanLusztigCombinatorics §1.1 | main | yes | Bruhat order |
| §1.5 | ReflectionInvariantTheory §§3.1–3.2 | main | yes | |
| §2.2 | KacMoody §3.4 | main | yes | |
| §2.2 | LocallyAnalyticRepresentationsOfLocalGroups §4.4 | main | yes | exact, contravariant, involutive, fixes simples |
| §2.4 | StratifiedAlgebras S2.2, S2.3, S8.1 | main | yes | S8.1 over `ℂ`, inputs as §2.4 lists them |
| §2.5 | StratifiedAlgebras S3.1 | main | yes | |
| §4.1 | ReflectionInvariantTheory §3.5 | main | yes | characteristic zero |
| §4.2 | StratifiedAlgebras S2.2 | main | yes | |
| §4.3 | SoergelBimodules §§1.2–1.4 | open head | yes | `R = Sym(X)`, roots in `X`; support filtration, Hom formula (free right `R`-module), classification |
| §4.3 | SoergelBimodules §4.5 | open head | yes | finite-type Cartan realization over every field of characteristic `0` |
| §4.4 | ReflectionInvariantTheory §3.1 | main | yes | |
| §5.1 | KazhdanLusztigCombinatorics §§1.3–1.4 | main | yes | |
| §5.1 | SpringerResolutionAndCharacteristicCycles §11.3 | main | yes | `m_{w,v} = P_{w₀w,w₀v}(1)`, characteristic zero |
| §5.2 | KazhdanLusztigCombinatorics §1.3; SoergelBimodules §§1.4, 4.2, 4.5 | main / open head | yes | §4.5 covers the transposed matrix |
| §6.1 | DGAInfinity §§11.2, 11.2b, 11.4 | main | yes | §11.2b: BGS Theorem 2.12.6 |
| §6.2 | KazhdanLusztigCombinatorics §1.4; SoergelBimodules §§1.3–1.4, 4.5 | main / open head | yes | |
| §7.1 | LocallyAnalyticRepresentationsOfLocalGroups §4.2 | main | yes | same definition of `O^𝔭` |
| §7.3 | StratifiedAlgebras S2.2 | main | yes | |

Overlap check: read SoergelBimodules, KacMoody, LieHighestWeight, CohomologyOfGroupSchemesAndCurrentAlgebras, TensorProductAlgebrasAndKnotHomology (scope as recorded in the previous round), and LocallyAnalyticRepresentationsOfLocalGroups, SpringerResolutionAndCharacteristicCycles. Soergel bimodules and Soergel's conjecture: SoergelBimodules, which names this roadmap as consumer. Kac–Moody Verma modules, Kac's `O`, the invariant form: KacMoody; §1.1 now only derives `𝔯 = 0` from it. Finiteness, closure and duality of `O`, `O^𝔭`: LocallyAnalyticRepresentationsOfLocalGroups §§4.2, 4.4, cited. Principal-block multiplicities: SpringerResolutionAndCharacteristicCycles §11.3, cited. Nothing else shared; ownership was checked against the open pull requests listed with files.

Source independence: 20 passages compared with 4 sources (BGS, Bernstein–Gelfand, Mazorchuk, Elias–Williamson), none shared beyond forced formulas and definitions; largest share Humphreys, about 76 of 136 locators in the layers; contents compared with Humphreys through the chapter numbers of the README's own locators, the text being unreadable: Layer 2 draws on chapters 1, 3, 4, 6, 11, Layer 3 on 7, 10, 12, Layer 5 on 8 after Layer 4 on 13: independent.

Research link: Layer 5 extends the Kazhdan–Lusztig multiplicity theorem to all blocks by Soergel's functor (Soergel 1990) and grades the principal block through Elias–Williamson (2014, Theorem 1.1); Layer 6 is the Koszul duality of Beilinson–Ginzburg–Soergel (1996, Theorems 1.1.1, 1.1.3). Rests on the sources read (BGS, Elias–Williamson).

Scope: mainstream mathematics — BGS, J. Amer. Math. Soc. 9 (1996) (read: first page of the text); Bernstein–Gelfand, Compositio Math. 41 (1980) (read: running head, Numdam); Elias–Williamson, Ann. of Math. 180 (2014) (arXiv text read); Humphreys, AMS GSM 94 (2008), not opened. The author `kim-em` is an author of no cited source.

## Not verifiable

- Humphreys, GSM 94: no legal copy readable here; every Humphreys locator of the sample (§§0.1, 0.2, 1.4, 2.5, 2.6, 3.1, 4.4, 5.1, 7.1–7.3) is unchecked, the statements being verified by computation only.
- Soergel 1990 (J. Amer. Math. Soc. 3): the publisher refused the request (HTTP 403); the locators of Layer 4 and of §§5.2, 6.2 are unchecked.
- Kumar 2002 (Birkhäuser), Kac–Kazhdan 1979 (Adv. Math.), Cline–Parshall–Scott 1988 (Crelle): paywalled; cited by locator only.
- Backelin 1999 and Ryom-Hansen 2004 (§7.5): not opened; the statement was checked against Mazorchuk Theorem 10.16 and BGS Theorem 3.10.2.

## Source issues

- none

## For the human reviewers

- Not tested: Humphreys, the source with the largest share (about 76 of 136 locators), could not be read here, so wording and arrangement were compared with it through its section numbers only; Soergel 1990, Kumar, Kac–Kazhdan and Cline–Parshall–Scott were not read either.
- Licence: the description says the author read "the 2008 preprint version" of Humphreys' book; the status of that copy was not settled here.
