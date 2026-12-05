# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at d325e48)

**Verdict:** needs changes

**Summary.** Changes are needed, all of them small. Three sentences assert false mathematics: the opening overview calls `C(G, q, s)` a fusion category exactly when `G` is semisimple for every root of unity, which fails at `q = ±1` in characteristic `0`; 0.3's "finite if and only if semisimple" fails when the alcove is empty; and 0.2's claim that `W_ℓ` fixes `X^W` pointwise is false. The fourth finding is ownership: the `q = 1` statements about good filtrations and tilting modules of the algebraic group are already owned on main by LanglandsParameterStacks §4.1 and SheafTheoreticSmithTheory §§3.3–3.4, which the README never cites. There are four small corrections and three format notes, and three points are left for the human reviewers.

## Previous findings

The previous review (of `9daa891`) had no finding, no small correction and no format note; nothing to re-check. This head rewrites the roadmap around arbitrary root data and `q = ±1`, so every passage was read afresh.

## R01 (P2) — The overview's claims "non-semisimple" and "fusion exactly when `G` is semisimple" fail at `q = ±1` in characteristic `0`, which the same overview includes

A reader of the opening paragraph takes away a headline that the layers contradict. It fixes "`q` a root of unity", says the type-1 modules "form a braided, pivotal, non-semisimple category `Rep_q(G)`", and ends "It is a fusion category exactly when `G` is semisimple" (lines 7–13). The third paragraph then includes `q = ±1` explicitly. For `G = SL₂`, `q = 1`, `char k = 0`: 3.2 makes `Rep_1(SL₂)` semisimple, and 9.2 says "nothing is negligible except `0` and `C(G, q) = Rep_q(G)`", which has the infinitely many simple objects `Δ(n)`, `n ≥ 0` (10.1). So `SL₂` is semisimple and `C(SL₂, 1)` is not fusion. "Non-semisimple" also fails for a torus at every `q` (`Rep_q(T)` is `X`-graded vector spaces). The layers prove the fusion statement only under the hypotheses of 9.3–9.4 (characteristic `0` with Sawin's bound, or `q = ±1` with `p ≥ h_c`).

Smallest change: in the first paragraph say "let `q` be a root of unity with `ℓ` finite" (the `ℓ` of the Conventions), drop or qualify "non-semisimple" ("not semisimple in general"), and attach to the fusion sentence the hypotheses under which 9.4 proves it.

## R02 (P2) — 0.3: "`C_ℓ` is finite if and only if `G` is semisimple" is false when `C_ℓ` is empty

In 0.3 (line 231) the equivalence is stated for every `ℓ`. Take `GL₃` at `ℓ = 2`: the README's own Check gives `C_ℓ = {λ₁ ≥ λ₂ ≥ λ₃, λ₁ − λ₃ ≤ ℓ − 3}`, "empty for `ℓ < n`", so `C_ℓ = ∅` is finite while `GL₃` is not semisimple. The direction "finite ⇒ semisimple" needs `C_ℓ ≠ ∅`; then `C_ℓ + X^W = C_ℓ` gives it. 9.4 uses the statement only under Sawin's bound, where `0 ∈ C_ℓ`, so nothing downstream breaks.

Smallest change: "If `C_ℓ` is nonempty, it is finite if and only if `G` is semisimple", and the empty alcove as a negative-control Check.

## R03 (P2) — 0.2: `W_ℓ` does not fix `X^W` pointwise

The last bullet of 0.2 (line 219) says `W_ℓ` "fixes `X^W` pointwise". For the dot action, `sᵢ·0 = sᵢ(ρ) − ρ = −αᵢ ≠ 0`, and `0 ∈ X^W`. For the undotted affine action, a generator `s_(β,n)` sends `χ ∈ X^W` to `χ + nℓ_β β`. What 0.3 and 0.4 actually use is that the action commutes with translation by `X^W`: `w·(λ + χ) = w·λ + χ` for `χ ∈ X^W`, because `⟨χ, β^∨⟩ = 0`.

Smallest change: replace "fixes `X^W` pointwise" by "commutes with translation by `X^W`: `w·(λ + χ) = w·λ + χ`".

## R04 (P2) — At `q = 1` the roadmap restates, without citation, what LanglandsParameterStacks §4.1 and SheafTheoreticSmithTheory §§3.3–3.4 own on main, and 7.3's route uses Kempf vanishing with no named owner

Two roadmaps on main, both earlier in the merge order, already own the classical side. LanglandsParameterStacks §4.1, for `G` split reductive over a field, plans `H^i(G, ∇_λ) = 0` and the `Ext` vanishing between Weyl and induced modules (its citation: Jantzen II.4.5, II.4.13), Donkin's criterion (II.4.16) and "tensor stability of good filtrations". SheafTheoreticSmithTheory §3.3 defines the category of rational tilting representations and classifies `T(λ)`, and its §3.4 states that tensor products of tilting modules of a split connected reductive group are tilting. This README states the same objects at `q = 1` as its own: 1.5 ("At `q = 1` these are Jantzen 1987, Part II, 4.13 … 4.16 … and 4.17"), 8.2 ("`Tilt_1(G)` is the category of finite-dimensional tilting modules for the algebraic group `G` … closure under `⊗` is the theorem of Wang and Donkin"), and Scope's "Owned here: … Weyl, dual Weyl and tilting modules". Neither roadmap is named anywhere in the README. Separately, 7.3 says its proofs go "through Kempf vanishing and translation functors, which ReductiveGroups' induced modules support"; ReductiveGroups, on main and at its open revision, has no Kempf vanishing, while LanglandsParameterStacks §4.1 takes it from SchubertGeometry S5.5–S5.6.

The quantum statements at every `q` are this roadmap's own and should stay. Smallest change: in Scope, under "Owned elsewhere", name LanglandsParameterStacks §4.1 (good filtrations, Donkin's criterion, the tensor theorem for `G`) and SheafTheoreticSmithTheory §§3.3–3.4 (rational tilting modules of `G`), with one clause saying that the targets here are the `U_q` statements at every `q` and agree with those at `q = 1` through 1.1; cite them at the `q = 1` bullets of 1.5 and 8.2; and add the owner of Kempf vanishing to 7.3's *Needs:* line.

## C01 — 4.1: "Pick `ωᵢ ≤ λ`" does not give a dominant `λ − ωᵢ`

The route (line 586) then uses `Δ(λ − ωᵢ)`. For `SL₃`, `λ = 2ω₁`: `2ω₁ − ω₂ = α₁`, so `ω₂ ≤ λ` in the order just defined, but `λ − ω₂ = α₁` is not dominant. The source's step (Andersen–Stroppel–Tubbenhauer, supplementary notes, proof of Claim 3.10.2) takes a fundamental weight with `λ − ω` dominant. Write "pick `i` with `⟨λ, hᵢ⟩ > 0`".

## C02 — 10.1 and 10.2 state root-of-unity facts for every finite `ℓ`, but their routes do not reach the mixed case

10.1's first two bullets begin "For `ℓ` finite" and so include `q² ≠ 1` a root of unity in characteristic `p`; the routes given are 9.5 (characteristic `0`) and the `q = ±1` rule, and Scope lists the mixed case as covered only by Layers 1, 2, 4–6, 8, 9.1–9.2, 10.2 and 10.3. Likewise 10.2's bullet "After semisimplification it is an equivalence with TemperleyLieb Layer 7's root-of-unity quotient" stands under "for every field `k`", while TemperleyLieb 7.5 on main is stated over an algebraically closed field of characteristic `0`. The statements are true in the mixed case (every `T(n)`, `n ≥ ℓ − 1`, is a summand of `T(ℓ−1) ⊗ Δ(1)^⊗(n−ℓ+1)` and `d_(ℓ−1) = [ℓ]_q = 0`), so either add that one-line route to 10.1 or restrict the two bullets to the cases the routes cover.

## C03 — The description repeats the fusion claim of R01 and is out of date about its suppliers

"… and their semisimplification `C(G, q, s)`, a fusion category exactly when `G` is semisimple" needs the same hypotheses as in R01. "This roadmap depends on … (KacMoodyPartII)" describes an earlier state: KacMoodyPartII is on main. The "It builds on" sentence omits three suppliers the README's contracts list: ArtinAlgebras §0.2, ReflectionInvariantTheory 4.4 and ReductiveGroups §§9B, 9C, 10B and Layer 6 (on main, besides the §10A.2 extension it does name). Text that would be right: "It builds on QuantumEnvelopingAlgebras, KacMoody Part II, PivotalSpherical, TemperleyLieb Layers 3 and 7, QuantumGroups Layer 8, ReductiveGroups (§§9B, 9C, 10B, Layer 6, and §10A.2 of its open extension), ArtinAlgebras §0.2 and ReflectionInvariantTheory 4.4."

## C04 — Four rank-one statements of `Suggested.lean` compute small values that the README carries as Checks

The `SL₂` alcove, the `PGL₂` alcove and `d_(nω) = [n+1]_v` (the three statements before the rank-one fusion rule) restate the Checks of 0.3 and the first bullet of 10.1 for one root system; as targets they ask an implementer for an unfolding of the Layer 0 definitions. None closes with a single tactic, and they are useful as tests of `alcove` and `qWeylDimension`. If they are kept as sanity checks of those definitions, say so in their docstrings; the rank-one fusion rule is 10.1's target and is fine as it stands.

## N01 — A pull-request number in the ReductiveGroups contract

"§10A.2 (ReductiveGroups extension, PR 3917)" (line 1260): cite the roadmap and section only.

## N02 — "PivotalSpherical Layers 3 and 4" do not match that README's headings

On main its Layer 3 is "dual bases of morphisms" and it has no Layer 4 heading; the layer numbers used in 9.4 and in the contract appear there only as labels in its list of Tau Ceti declarations. The declarations are cited by name already, so the layer numbers could go, or point at that list.

## N03 — Two references are never cited

Bakalov–Kirillov and Etingof–Gelaki–Nikshych–Ostrik stand in References but nowhere in the text.

## Questions for the author

- 7.3 names "Kempf vanishing and translation functors" as the route to strong linkage, linkage and `Δ = L = ∇` on the closed lowest alcove. Which of the three bullets uses translation functors? I could not read Jantzen 1987, and no roadmap I searched owns translation functors for `G`; if one bullet needs them they are an input of this target with no owner.
- 8.2 cites Jantzen 1987, Part II, 4.19 with the exception of characteristic `2` in types `E₇`, `E₈`; LanglandsParameterStacks §4.1 cites II.4.21 for the tensor theorem (later edition). Is 4.19 the first-edition number? The first edition was not readable.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Overview, fusion ⇔ semisimple | `SL₂`, `q = 1`, char `0`; torus | 9.2: `C = Rep_1(SL₂)`, simples `Δ(n)`, `n ≥ 0`, infinite; `Rep_q(T)` semisimple | false as stated: R01 |
| 0.2 `W_ℓ = W ⋉ M_ℓ` | `m ∣ ℓ`, `m ∤ ℓ`; `χ = 0 ∈ X^W` | `ℓ_β β = ℓβ` or `ℓβ/d_β`; Sawin Lemma 1 agrees; `sᵢ·0 = −αᵢ` | lattice right; "fixes pointwise" false: R03 |
| 0.3 alcove (sample) | `B₂` `ℓ=7`; `SL₂`; `PGL₂`; `GL₃` `ℓ=2`; `G₂` `ℓ=6` | `θ_s^∨ = 2α₁^∨+α₂^∨`, `2a+b ≤ 3`, 6 weights; `n ≤ ℓ−2`; `2a ≤ ℓ−2`; `∅`; `3 < 2` false, `mh^∨ = 12 > 6` | formulas right; finite-iff false at `∅`: R02 |
| Sawin's bound ⇔ `0 ∈ C_ℓ` | `m ∣ h`: `B_n, C_n, F₄, G₂` | `h = 2n, 2n, 12, 6`; `m(h^∨−1) < ℓ`, `m ∣ ℓ` ⇔ `ℓ ≥ mh^∨`; Sawin Thm 2: `l' ≥ Dȟ` or `l' > h` | holds |
| Conventions, `L` | `B₃`, `D₄`, `PGL₂`, integer level | `(ω₃,ω₃) = 3/2` → 2; `(ω₃,ω₄) = 1/2` → 2; `(α,α) = 2` → 1; `F₄`: `2(4+9) = 26`, `B₆`: `2(2+11) = 26` | holds |
| 0.4 dimension formula, Check | `SL₃`, `q = i`, `λ = (4,−2)`; `q = −1` | `−[5][4]/[2] = −[5](v²+v⁻²) → −1·(−2) = 2 ≠ d_0 = 1`; `[n]_(−1) = (−1)^(n−1)n` | holds |
| 1.5 highest-weight structure (sample) | `SL₂`, `p = 3`, `q = 1`, `Δ(3)` | `Hom(Δ(3), ∇(1)) = 0 = (Δ(3):Δ(1))`; Sawin Lemmas 5, 6; AST Cor 2.3, Prop 2.4, Assumption 2.1, supp. Prop 3.5 | holds; owner at `q=1`: R04 |
| 1.6 sign comparison (sample) | rank one; char 2 | QEA 5.3: `[m]_(−ζ) = (−1)^(m−1)[m]_ζ`, `Ψ(1_λ) = 1_λ`; in char 2, `−q = q` | holds |
| 1.7 change of datum | `PGL₂ → SL₂`; `GL₂` | `L = 1 ∣ 2`, `s = s'²`; `(a,b) = (a−b)ω + (a+b)ζ`, index 2 in `ℤω ⊕ ℤζ` | holds |
| 2.1 `Θ` (sample) | rank one; `q = ±1` | `c₁ = q − q⁻¹`; `c_n = 0` for `n ≥ 1` at `±1`, so `Θ = 1 ⊗ 1` | holds; Lusztig, Jantzen 1996 not read |
| 2.3 twist (sample) | `SL₂` `λ = ω`; `GL₂` determinant | `s^(2·3/2) = s³`; `θ_0/θ_ω² = s⁻⁶ = (−s⁻³)²`; `(λ,λ) = 2`, `(λ,2ρ) = 0` → `q²`; pinned twist is `φ ≫ u⁻¹` | holds; Rowell §3 agrees |
| 3.1 simplicity (sample) | `SL₂`, `λ = 2ω`, `μ = 0` | `9/2 − 1/2 = 4 = (4ω, 2ω)`; KacMoodyPartII 1.2 states simplicity over every `(k, q)` | holds |
| 4.1 reduction | `SL₃`, `λ = 2ω₁`, `i = 2` | `2ω₁ − ω₂ = α₁`, not dominant | route slip: C01 |
| 4.3 type `A` (sample) | `SL₃` `Δ(ω₁)⊗Δ(ω₁)`; `PGL₂` `λ = α` | weights `2ω₁, ω₂, ω₁−ω₂` (wall); `6 + 3 = 9`; `2α, α, 0` dominant | holds |
| 5.1 `Θ` and `ψ` | rank one | `ψ(−(v−v⁻¹)) = v−v⁻¹`: README's `Θ` is the bar of Lusztig's | holds |
| 5.2 form comparison (sample) | rank one, `ν = α, 2α` | `p(E,F)/(F,F) = v⁻¹`; `(F²,F²) = (1+v²)/(1−v⁻²)²`, ratio `v⁻⁴`; exponents `−1, −4` | holds |
| 6.2 filtration (sample) | `sl₂`, `λ = μ = 1` | `S = {2}`: ranks `3`, then quotient `V_A(0)` rank `1`; `N = 1, 1`; `3 + 1 = 4` | holds; Lusztig Ch. 27 not read |
| 7.1 linkage | Sawin Props 1–2, Lemma 4, Thm 1, Cor 6 | `W† = W ⋉ (l/2)Q^∨`, cut down by `X/ℤΦ` to `W_l`; matches the three route bullets | holds |
| 7.3 `q = ±1`, char `p` | owners of Kempf vanishing | ReductiveGroups: none; LanglandsParameterStacks §4.1 via SchubertGeometry S5.5–S5.6 | R04; Jantzen not read |
| 8.1 classification (sample) | `SL₂`, `ℓ = 2`, `T(2)` | `T(2) = Δ(1)⊗Δ(1)`, dim 4, `ch = ch Δ(2) + ch Δ(0)`; Sawin Prop 4 | holds |
| 8.2 closure (sample) | `SL₂`, `p = 3`, `q = 1` | `Δ(1)⊗Δ(1) = T(2) ⊕ T(0)`, `3 + 1 = 4`; same value in SheafTheoreticSmithTheory §3.4's Check | holds; second owner: R04 |
| 8.3 characteristic `0` (sample) | `SL₂`, `ℓ = 3`, `T(3)` | `s_(α,1)`: `n+1 ↦ 6−(n+1)`, `3 ↦ 1`; `(T(3):Δ(1)) ≠ 0`, linked | holds |
| 9.1 general theorem (sample) | free modules over `k[ε]/ε²`; EO Thm 2.6 | `tr(ε) = ε ≠ 0`: excluded by the nilpotent-trace hypothesis; hypotheses (1), (2) match | holds |
| 9.2 definition (sample) | `q = 1`: char `0`; char `p ≥ h` | `C = Rep(G)`; EO §6: `Ver_p(G)`, fusion iff semisimple, `p ≥ hᵢ` | holds |
| 9.3 at `q = ±1` | AS Thm 2.1, Cor 2.2; Ostrik §4.3.2 | alternating sum over `w·λ ∈ X⁺`; "Coxeter number smaller than `p`" | holds |
| 9.5 Kac–Walton, `exists_fusionCategory_alcove` | `A₁`: `q = i`; `ℓ = 3`, `a = b = 1` | `ℓ=2`: alcove `{0}`, `KW(0,0,0) = 1 − 0 = 1`; `ℓ=3`: `c=0 → 1`, `c=1 → 0` | holds |
| 10.1 rank one (sample) | `ℓ = 3`; `q = −1`; mixed case | `Δ(1)⊗Δ(1) = T(0) ⊕ T(2)`, `d₂ = [3] = 0`; `[2]_(−1) = −2`; no route in the mixed case | holds; C02 |
| 10.2 cup and cap | `E`, `F`, zigzags, loop, braiding | `F·cup = q − q = 0`, `E·cup = 0`; zigzags `v₀ ↦ v₀`, `v₁ ↦ v₁`; loop `−q − q⁻¹`; `s + s⁻¹δ = −s⁻³` | holds |
| `zero_mem_alcove_iff_sawinBound`, `alcove_eq_of_integerLevel` | `ℓ = 0, 1`; `ℓ = m(k+h^∨)` | both sides false at `0, 1`; `m⟨x+ρ,θ^∨⟩ < m(k+h^∨)` ⇔ `⟨x,θ^∨⟩ ≤ k` | holds |
| `kacWalton_rankOne` | `a, b' ≤ ℓ−2` | `2ℓ − 4 − a − b' ≥ 0`: natural subtraction never truncates | holds |

- Source locators checked against the text: 35 (Sawin 13, Andersen–Stroppel–Tubbenhauer 6, Andersen 2017 5, Andersen–Stroppel 4, Etingof–Ostrik 3, McGerty 2, Rowell 1, Ostrik 1); none wrong.
- Library declarations: 42 cited names located at the pins; opened `RootPairing.Base.dualCoxeterNumber`, `RootPairing.Base.highestRoot`, `RootPairing.kostantMultiplicity`, `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.fusionCoeff`, `TauCeti.balancedOfBraidedPivotal`, `TauCeti.quantumOrder`, `TauCeti.quantumOrder_add_inv_eq_orderOf_sq`, `TauCeti.laurentQuantumInteger`. No match for a statement of `Suggested.lean` in the pinned libraries.
- Cross-roadmap citations resolved: 31 (QuantumEnvelopingAlgebras 0.1, 1.0, 3.3, 5.1, 5.3, 6.1, 7.1; KacMoodyPartII Conventions, 0.2, 1.2, 1.3, 1.5, contracts (C), (S), (P), (G1), (G2), (W); TemperleyLieb 3.5, 7.5, Scope on main and §§8.3, 8.4, 8.10 at #3796; ReductiveGroups §§9B, 9C, 10B, Layer 6 on main and §10A.2 at #3917; PivotalSpherical; QuantumGroups 8.5; ArtinAlgebras §0.2; ReflectionInvariantTheory 4.4).
- Dependency check output: `depcheck: 49 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance`, `decide`) on a copy: none of the 16 closes. Elaborated types of all 41 declarations compared with the README: the theorems keep every section binder; the definitions drop only binders their bodies do not use; nothing changed.
- Downstream use: `exists_fusionCategory_alcove` (9.3–9.5 with 2.3; the README's headline), 8 clauses: field alg. closed of char `0` → Mathlib; Sawin's bound → Conventions, `SawinBound`; `s^L = q` → Conventions, `formDenominator`; the category → 9.2 (8.2, 1.1, QuantumEnvelopingAlgebras 3.2); `SimpleClasses ≃ C_ℓ ∩ X` → 9.3–9.4, `alcoveIn`; `quantumDim = d_λ(q)` → 0.4, 2.3; twist → 2.3, `TauCeti.balancedOfBraidedPivotal`; fusion coefficients → 9.5, 3.3, `kacWalton`.
- Downstream use: `Karoubi (Mat_ TL(k, −[2]_q)) ≌ Tilt_q(SL₂)` (10.2; consumed by TemperleyLieb Layer 8 at #3796 and NonsymmetricTannakaReconstruction at #3786), 5 clauses: `TL(k, δ)` → TemperleyLieb Layer 3; `Karoubi`, `Mat_` → Mathlib; `Tilt_q(SL₂)` → 8, 1.1, needing `U_k` of QuantumEnvelopingAlgebras 3.2, which is not at the pins; functor on cup and cap → 10.2; full, faithful, essentially surjective → 10.2 route, 8.1, 4.2. Not statable at the pins, as the module docstring says.
- Automatic checks: one failed (a pull-request number in the README), confirmed and raised as N01.

Overlap check: read TemperleyLieb (main and #3796), ReductiveGroups (main and #3917), KacMoodyPartII, QuantumEnvelopingAlgebras, PivotalSpherical; searched PresentationsOfMonoidalCategories (#3307) and NonsymmetricTannakaReconstruction (#3786), and, by object, LanglandsParameterStacks and SheafTheoreticSmithTheory on main. Shared: the `Tilt_q(SL₂)`–Temperley–Lieb equivalence, owner here (TemperleyLieb's Scope and #3786 cite 10.2); type-1 `U_1`-modules as `G`-modules, owner ReductiveGroups §10A.2 (cited); `ψ`, `𝐁`, generic complete reducibility, owner KacMoodyPartII (cited); good filtrations and tilting modules of the algebraic group `G`, owners LanglandsParameterStacks §4.1 and SheafTheoreticSmithTheory §§3.3–3.4 (not cited: R04).

Source independence: 41 passages compared with 8 sources (the 35 locators and 6 further passages: the Conventions on `ℓ`, 0.2, 4.1's route, 7.1's route, 9.1's hypotheses, the docstring of `SawinBound`), none shared beyond formulas and hypothesis lists; largest share Sawin 2006, 29 of about 90 citations; contents compared with Sawin 2006 (its §§1–6 against Layers 0–10): independent, since Layers 1, 3–6 and 10 have no counterpart there and its §§2–5 are split across Layers 0, 7, 8 and 9. Lusztig 1993 and Jantzen 1987 could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with the quantum Racah formula of Sawin (2006), and at `q = 1` the Verlinde categories `Ver_p(G)` of Georgiev–Mathieu (1994) used by Ostrik (2020) and Etingof–Ostrik (2018). Rests on the README's references and on Sawin, Ostrik and Etingof–Ostrik as read.

## Not verifiable

- Lusztig 1993 (no legal open copy): the locators of 1.1, 1.2, 2.1, 5.1, 5.2, 5.3, 5.5, 6.1 and 6.2, among them the sampled 2.1, 5.2 and 6.2.
- Jantzen 1987 (first edition, no legal open copy): the Conventions at `q² = 1`, 1.3, 1.5, 7.3 and the sampled 8.2 (II.4.16, II.4.19 and its exception).
- Jantzen 1996, Chapter 8 (2.1, integrality of `Θ`): paywalled.
- Ringel 1991 and Andersen 1992 (sampled 8.1, and 9.3), Barrett–Westbury 1999 (sampled 9.1): not readable; 8.1 was checked against Sawin Proposition 4 and 9.1 against Etingof–Ostrik §§2.2–2.3.
- Andersen–Polo–Wen 1991, Paradowski 1994, Kaneda 1998, Georgiev–Mathieu 1992 and 1994, Andersen–Paradowski 1995, Lusztig 1990 and 1991, Saito 1994: not read; Paradowski and Kaneda are located through Andersen–Stroppel–Tubbenhauer's supplementary notes, Georgiev–Mathieu through Ostrik §4.3.2.

## Source issues

- **Error** in Sawin 2006 (arXiv:math/0308281) at Proposition 3, p. 14: the source says every integral-form module whose generic fibre is a sum of Weyl modules specializes to a Weyl-filtered module; it should be restricted to lattices in which the span of a top-weight vector is saturated, since the dual Weyl lattice of `SL₂` at `λ = ℓ` specializes to `∇(ℓ)`; affects the proof.
- **Misprint** in Andersen 2017 (arXiv:1709.00248) at Proposition 4.13, §4.8: the source says the second case of `T(m) ⊗ V` is `m = ℓ − 2`; it should be `m = p − 2`; affects nothing.
- **Misprint** in Ostrik 2020 (arXiv:1503.01492) at §4.3.2: the source says the semisimplified tilting category of `SL₂` is equivalent to the Grothendieck ring of `Ver_p`; it should be equivalent to `Ver_p`; affects nothing.

## For the human reviewers

- Merge order: this README cites TemperleyLieb §§8.3, 8.4, 8.10 and Layer 8 (defined only at #3796) in Checks and Scope, while #3796's Layer 8 needs this roadmap's 10.2–10.3. The description's dependency block lists #3796 as merging first.
- This README's 1.1, 7.3 and 10.3 need ReductiveGroups §10A.2, which only the open revision #3917 defines; the description names #3917 in prose, its dependency block does not.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category, because `C(G, q, s)` cannot be built at the pins (`Suggested.lean`, lines 284–296); whether an existential headline is wanted is a policy choice.
- Not tested: Lusztig 1993 (13 citations) and Jantzen 1987 (9 citations) could not be read; wording and arrangement were not compared with them.
