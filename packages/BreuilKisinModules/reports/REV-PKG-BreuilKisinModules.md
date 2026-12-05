<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25490#issuecomment-7440778937 -->
Review (claude) of e95041a

Verdict: accepted
Conditional on the announced gaps: `bk-twist-frobenius-pole`, `breuil-ast-general-K`

**Source independence:** 20 passages compared with 8 sources, none shared beyond forced definitions; largest share DuLiu2026, about 62 of 176 locators; contents compared with DuLiu2026: independent.

**Research link:** Layers 5–7 are the classification theorems of Liu (2010), Du–Liu (2026) and the uniformiser compatibility of Liu (2018); Layer 1 extends Kisin (2006) and Bhatt–Morrow–Scholze (2018) to all weights; Layer 7 is the semistable analogue of Bhatt–Scholze (2023). Rests on the README's References and the texts read.

**Summary.** The package is accepted: no statement was found false, overclaimed or unowned, every sampled
locator holds at the text, every supplier section cited exists on main with the content assumed of it, the
dependency check is clean and `Suggested.lean` elaborates without any message. There are two small
corrections (an undefined constant whose value differs from the supplier's constant of the same name, and a
domain left implicit in 1.2 (a)) and one format note; none blocks. The acceptance is conditional on the two
declared supplier gaps.

## C01 — The constant `c₀` in the proof route of 3.2 is not defined, and the supplier section cited beside it uses the same letter for `p` times that value

A reader who meets `E·(1 ⊗ φ)(N x) = (c₀p/φ(λ))·N_∇((1 ⊗ φ)(x))` in the proof route of 3.2 (a) (line 475)
looks for `c₀` and finds it nowhere in the README; the nearest definition is in
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.6, which the same section cites for `N_∇` and which sets
`c₀ = E(0)`. With that value the identity is false by a factor `p`. On `𝔐 = 𝔖`, `x = s ⊗ 1`: the left side
is `E·N(s)`; the right side is `(c₀p/φ(λ))·(−uλs′) = c₀p·(λ/φ(λ))·N(s) = (c₀p/E(0))·E·N(s)`, so the two agree
exactly when `c₀p = E(0)`. That is Liu's constant (Liu 2008, §3.1, `c₀ = E(0)/p`; `Liu2008` line 389, and
(3.2.2) at line 463), under which the identity is right.

The smallest change: write the factor as `E(0)/φ(λ)`, or add "with `c₀ = E(0)/p` (Liu's constant; §R07.4.6
writes `c₀` for `E(0)`)". Tested on `s = u`: `E·N(u) = −uE` and `(E(0)/φ(λ))·(−uλ) = −uE`.

## C02 — Part (a) of 1.2 applies a functor defined on `G_K`-stable lattices to a lattice assumed only `G_∞`-stable

1.2 takes `T ⊂ V` stable under `G_∞` (line 176) and then says, in (a), that for crystalline `V` the module
`𝔐(T)` is the module of the functor of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 (line 182).
That functor is defined on `ℤ_p`-lattices in crystalline `G_K`-representations, that is on `G_K`-stable `T`
(§R07.4.16, first sentence), so for a lattice that is only `G_∞`-stable the right side of (a) is not
defined. Nothing false is asserted, and the route ("PrismaticCohomologyPartIII §7.25 (3) with uniqueness of
1.1") is the `G_K`-stable case. Add "and `T` is `G_K`-stable" to (a).

## N01 — The letter `c` carries five meanings

`c` is the unit in the Frobenius of `𝔖{1}` and the Kummer cocycle `c(g)` (*Conventions*), `φ(E)/p` (4.1 (a),
4.2 *Checks*), a descent datum (4.5) and an exponent bound (5.2, step (i)); in 3.2 *Checks* and 4.2 *Checks*
two of them stand a page apart. Renaming the unit of `𝔖{1}` (the gap sentence already calls it `c_E`) and the
bound of 5.2 would remove the collisions.

## Verified sound

**Elaboration.** `lake env lean` on `packages/BreuilKisinModules/Suggested.lean` from the content
repository: exit 0, no output (no `sorry` warning either, since the file declares nothing). The file is one
module docstring and an empty namespace; `import Mathlib` is its only import; no `set_option`, no sorry'd
data. With no declaration there is nothing for the one-tactic probe or for `#check @name`; both were
considered and are empty.

**Headline theorems.** From the Summary: (1) 1.2, finite `E`-height in every weight with exact orders;
(2) 2.1 and 2.2, the two recognition criteria; (3) 5.4 and 5.5, the `(φ, Ĝ)`-classification and the
crystalline criterion; (4) 7.3 and 6.2, the log prismatic classification and independence of the
uniformiser. Each is named in the module docstring as not statable, with what it lacks. I checked the
reasons at the pins: Mathlib (`1b1ccf4`) has `PreTilt` (`Mathlib/RingTheory/Perfection.lean`),
`WittVector.fontaineTheta` (`Mathlib/RingTheory/Perfectoid/FontaineTheta.lean`), `BDeRhamPlus` and `BDeRham`
(`Mathlib/RingTheory/Perfectoid/BDeRham.lean`, defined as an `AdicCompletion` and a `Localization` with a
derived `CommRing` structure and nothing else: no topology, no group action), `WittVector.teichmuller`,
`WittVector.frobenius`, `Polynomial.IsEisensteinAt`; Tau Ceti (`2fd255d`) has
`TauCeti/RingTheory/Perfectoid/FontaineTheta.lean` and neighbours (kernel of `θ`), and no declaration
whose name contains Kisin, Breuil, a prism in the sense of Bhatt–Scholze, `A_cris`, `B_st` or a semistable
representation. So no semistable predicate, no Galois action on `W(C♭)` and no prism exists at the pins;
every headline needs at least one of them, and none is statable with simple definitions. No stand-in is
stated. Nothing is padding.

**Backticked names.** The README attributes no Lean name to this roadmap. The seven library names in
*Exact supplier contracts* were opened at the pin (files above;
`Mathlib/RingTheory/WittVector/Teichmuller.lean`, `Mathlib/RingTheory/WittVector/Frobenius.lean`,
`Mathlib/RingTheory/Polynomial/Eisenstein/Basic.lean`). The two pin hashes agree with the manifest of the
content repository.

**Dependency check.** Output: `depcheck: 52 roadmaps, 238 edges, 0 problem(s)`. All ten suppliers are on
main and earlier in the merge order than this roadmap (position 145): PadicPeriodRings (24),
PhiGammaModulesAndIwasawaCohomology (34), PadicLocalLanglandsForGL2Qp (35),
FiniteFlatGroupsAndIntegralPadicHodgeTheory (73), AInfCohomology (89), PrismaticCohomology (90), Part II
(91), Part III (92), PadicHodgeTheory (133), PrismaticCohomologyPartIV (144). No cited roadmap is on the
list of roadmaps never to be cited as suppliers.

**Supplier citations resolved on main (48 sections, all found, content compared).**
FiniteFlatGroupsAndIntegralPadicHodgeTheory: *Conventions* (`HT(χ_cyc) = +1`), §R07.3.1, §R07.4.1 (`𝔖`, `𝒪_ℰ`,
`𝔖^ur`, `𝒪`, `λ`, `S`, `Fil¹S`, `φ₁`, `N(u) = −u` in its *Checks*), §R07.4.2, §R07.4.5, §R07.4.6 ((1) is the
cokernel formula `⊕(𝒪/E^i)^{h_i}`), §R07.4.10, §R07.4.11 (with (2.1.10)), §R07.4.12 ((1), (2)), §R07.4.13 ((b)
for weights in `[0, h]`, contravariant), §R07.4.15, §R07.4.16 (`ι₀`, `ι₁`, "not exact", the *Check*
`𝔖{1} ⊗_{ι₁} A_inf = μ^{−1}(…)` and the `ι₀` lattice `φ^{−1}(μ)^{−1}(…)`), §R07.4.18 (i), §R07.4.19, §R07.4.21,
§R07.4.26, §R07.4.31 (finite `F/ℚ_p`, `Â_st` with `N(X) = 1 + X`), §R07.4.34, §R07.4.35.
PrismaticCohomologyPartIII: §§7.1, 7.4, 7.5, 7.6, 7.8 ((1), (5)), 7.12 ((3) `𝔖^{(1)}`, (4), (5)), 7.13, 7.14
((2)–(3)), 7.21 (and its *Check* on a ramified character of finite order), 7.22, 7.23 ((2)–(3)), 7.24 ((4)),
7.25 ((1)–(3), `V_𝔖` as the dual). PrismaticCohomologyPartIV: §8.7, §8.20 (the strict variant; the
Breuil–Kisin log prism covers the final object), §8.73, §8.74. AInfCohomology: §AI.0.2
(`⋂_r (μ/φ^{−r}(μ)) = (μ)`), §AI.2.1, §AI.2.2, §AI.2.3, §AI.7.1. PrismaticCohomology: §0.62 (a factor of a
distinguished element), §0.73, §0.76; Part II §3.9. PadicPeriodRings: §1.5, §3, §§4.1–4.3. PadicHodgeTheory:
§0.5 (`N(u_π) = −1/e`), §0.6 (finite `K/ℚ_p`; `N = −N_π/e`; `N_π(X) = 1 + X`), §§3.4, 3.5.
PadicLocalLanglandsForGL2Qp: §0.2 (jump `−1` for weight `+1`, which gives the jumps in `[0, h]` of Layer 3).
The consumer citations (CrystallineRepresentationsAndKisinModules §§5.6, 5.8 (c), (h), (i), 5.9, 7.6 and its
jump convention; SelmerBoundsForAnticyclotomicTwists §3.3a) were read at the head of their open pull
request and say what the README reports.

**Declared gaps.** Both slugs are in the plan's `gaps` and in the README's supplier contracts with the same
sentence. `gap:bk-twist-frobenius-pole`: §R07.4.15 on main defines `Eφ_{𝔖{1}} : 𝔖{1} → 𝔖{1}` and then writes
the Frobenius in a basis as `x ↦ c_E Eφ(x)`; its own construction and §R07.4.16 *Checks* give
`c_E E^{−1}φ(x)`, which I recomputed (below). Precise and minimal. `gap:breuil-ast-general-K`: §0.6 on main
begins "For finite `K/ℚ_p`"; the request is one object with its structure, over the `K` of *Conventions*.
Precise and minimal. Neither is a finding.

**Sources: the sample.** All fifteen sampled targets were checked at the text.

| Target | Locators read (working references) | Result |
|---|---|---|
| 1.1 | `BhattScholze2023` Thm 7.2 (line 1122); `Kisin2006` Prop. 2.1.12 (1042); `Gao2023` Def. 1.1.15 (216) | hold; Gao's definition asks for an effective module, as the README says |
| 1.2 | `Kisin2006` Prop. 2.1.5 (951), Lemma 2.1.15 (1095), Lemma 1.2.2 (265, the cokernel formula); `Liu2010` Thm 2.1.1 (137) | hold |
| 1.3 | `BMS2018` Lemma 4.26 (2010), Remark 4.5 (i) (1600), Prop. 4.32 (2120); `Liu2010` Lemma 3.1.2 (282), Prop. 3.1.3 (291); `Kisin2006` Lemma 2.1.10 (1020) | hold |
| 2.1 | `BMS2018` Thm 4.4 (1591); `Kisin2006` as above; `BhattScholze2023` Thm 7.2 | hold; the statement is the README's own, proved from them |
| 3.1 | `Liu2008` §2.2 (209–279), Thm 2.2.1 (275); `Liu2018` §2.3 (258–296), Lemma 3.1.1 proof (356–401); `Breuil1998` Prop. 4.1.1.2 (1179) | hold; `Breuil1997` not readable |
| 3.2 | `Liu2008` Prop. 3.2.1 (445), Lemma 3.2.2 (477), Cor. 3.2.3 (484), (3.1.1) (381, 505); `Liu2018` Thm 2.3.2 (1) (317); `DuLiu2026` §3.1 (2)–(3) (947–957), proof of Thm 3.2.1 (1003–1007) | hold |
| 3.3 | `Liu2008` Lemma 5.1.1 (1057), Lemma 5.2.1 (1158), Cor. 5.2.2 (1188), Lemma 3.4.3 (644), Remark 3.4.4 (2) (675); `Liu2018` (2.3.1) (299), Thm 2.3.2 (2)–(3), (3.1.2) (370); `Liu2010` (3.2.1) (475); `DuLiu2026` §3.1 (5)–(6) (964–986) | hold, including the opposite sign of Du–Liu's `N_S = u·d/du` (933) |
| 4.1 | `DuLiu2026` Def. 2.2.1 (257), Lemmas 2.2.2–2.2.3 (275, 284), Remark 2.2.4 (324), Prop. 2.2.8 (475), Cor. 2.2.9 (516), Lemma 2.2.10 (520), Prop. 2.2.13 (712), Lemma 2.3.2 (831) | hold |
| 4.4 | `Liu2010` §2.2 (147–218), Lemma 2.2.1, Remark 2.2.2; `DuLiu2026` Lemma 3.3.1 (4) (1099, 1115–1128) | hold; `Liu2007` Lemma 7.1.2 only through `Liu2010` |
| 4.6 | `DuLiu2026` Def. 5.0.6 (1779), Prop. 5.0.8 (1796), Example 5.0.9 (1810), Lemma 5.0.10 (1821), Prop. 5.0.16 (1932) | hold |
| 5.1 | `DuLiu2026` Def. 3.3.2 (1129) and §3.3; `Liu2010` Def. 2.2.3 (222), Lemma 3.1.1 (257), Example 4.2.1 (652) | hold |
| 5.2 | `DuLiu2026` Thm 3.2.1 (998), Prop. 3.2.2 (1053), Lemma 3.2.3 (1055), proof in §4.3 (1620–1648) | hold |
| 5.5 | `DuLiu2026` Cor. 3.3.4 (1153) | holds; the sufficiency argument is the README's own (verified below) |
| 7.2 | `DuLiu2026` Prop. 5.0.16, Lemma 5.0.12 (1865), Cor. 4.1.9 (1337) | hold |
| 7.3 | `DuLiu2026` Thm 5.0.18 (1979), Thm 1.1.3 (176), Lemma 4.3.3 (1692) | hold; the source states weights between `0` and `h` contravariantly |

Also read outside the sample: `Liu2010` Thm 2.3.1, Thm 4.2.2, Lemma 3.2.2, §4.1 (the choice of `τ` for
`p = 2`, 634–642), §3.1 (the citations of the 2007 lemmas, 388–430); `Liu2018` Thm 1.0.1, Thm 2.2.1, Remark
2.2.2, Cor. 3.1.2, Lemma 3.1.3, Prop. 4.2.1; `DuLiu2026` §2.3 (778–830), §2.4 (858–918), Def. 4.2.1, Thm
4.2.11, Prop. 4.3.1, Lemma 5.0.13, Thm 5.0.14, Def. 5.0.17; `Gao2023` §1.4.6, Def. 1.1.5, Remark 1.1.6, Thm
1.1.11, Def. 7.1.1, Prop. 7.1.11; `BMS2018` Remark 4.29, Prop. 4.34. All seventeen works of *References* are
in the manifest.

**Adversarial pass (values computed).**

| Statement | Instance | Computed | Result |
|---|---|---|---|
| *Conventions*, `𝔖{1}` has a simple pole | `φ(e) = cE^{−1}e`, `x ⊗ e` fixed | `φ(x) = (E/c)x`; over `ι₀`, `x = φ^{−1}(μ)·unit` since `μ = ξφ^{−1}(μ)`; so `A_inf ⊗_{ι₀} 𝔐 = φ^{−1}(μ)^{−1}(A_inf ⊗ T)`; over `ι₁`, `x = μ·unit`, lattice `μ^{−1}(…)`; `G` acts on `x` through `χ` | table of *Conventions* confirmed in all six entries; supplier *Check* of §R07.4.16 agrees |
| zero and pole orders | `𝔖{1}`: `φ(𝔐) = E^{−1}𝔐` | `E⁰𝔐 ⊆ E^{−1}𝔐`, `E¹φ(𝔐) = 𝔐`: orders `0, 1`; `𝔖{−1}`: `1, 0` | as stated |
| 1.2, the two bounds | `𝔐 = 𝔑 ⊗ 𝔖{b}`, `E^{a+b}𝔑 ⊆ φ(𝔑) ⊆ 𝔑` | `E^bφ(𝔐) = φ(𝔑) ⊆ 𝔑`; `E^a𝔐 = E^a𝔑 ⊆ E^{−b}φ(𝔑) = φ(𝔐)` | holds |
| 1.2, optimality | weight `−a` of `V` | jump `i = a + b` of `D_st(V(−b))`, so `𝒪/E^{a+b}` occurs and `E^{a+b−1}` does not kill | holds; `ℤ_p(1) ⊕ ℤ_p(−1)` gives `1, 1`; all weights `= 1` gives least `a = max(0, −1) = 0` |
| 1.2 *Checks*, Kummer lattice | `T_π` | `π` has all `p`-power roots in `K_∞`, class dies on `G_∞`; `𝔐 = 𝔖{1} ⊕ 𝔖` | holds |
| 1.3 (c) | `ℤ_p(−1)`, `h = 1`; `ℤ_p(1)` | `M₀ = φ^{−1}(μ)(A_inf ⊗ T)`: left inclusion an equality; `M₀(ℤ_p(1)) = φ^{−1}(μ)^{−1}(…) ⊄ A_inf ⊗ T` | holds, and needs weights `≤ 0` |
| 1.3, `𝔐₁ = (φ ⊗ 1)(𝔐₀)` | `c₁(w ⊗ m) = w·φ(c₀(1 ⊗ m))` | `ι₁`-linear and `φ`-equivariant; `M₁(ℤ_p(1)) = φ(φ^{−1}(μ)^{−1}) = μ^{−1}` | consistent |
| 2.1 (a) | proof steps | `W(C♭) ⊗ N → W(C♭) ⊗ T` onto between free modules of rank `d`, so bijective; `N ⊆ 𝒪_ℰ𝔐 ∩ A_inf𝔐 = 𝔐`; determinant a unit of `A_inf` in `𝔖`, so of `𝔖` | holds for `ι₀` and, applying `φ`, for `ι₁` |
| 2.1 *Checks* | `N = u^k𝔐`; `𝔐 + v𝔐`; `𝔖(1 + [π♭]^{1/p})`; `𝔖x`, `φ(x) = ax` | `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐` impossible; `1, u^{1/p}` independent so rank `2d`; `(1+u)/(1+u^{1/p}) ∉ k((u))` modulo `p`; `φ^f(x) = a^f x ≠ x` so `x ∉ W(k)` | each hypothesis is needed; all four Checks true |
| 2.2 (a) | `ℤ_p(1)`: `μ^{−1} ⊗ ε`, `(μφ^{−1}(μ))^{−1} ⊗ ε` | `Ξ = ξ^{−1}(T ⊗ B⁺_dR)`; `v(φⁿ(μ)) = 1` since `θ(φ^j(ξ)) = p`, `j ≥ 1`; `v(φ(μ)μ) = 2` | first in, second fails at `n = 1` |
| 2.2 (a), sufficiency | `y = φ^{−r}(μ)x`, coordinates `a_i` | condition at `n = r` gives `θ(φ^r(a_i)) = 0`, so `a_i ∈ φ^{−r}(ξ)A_inf`; `⋂_r φ^{−r}(μ)^{−1}A_inf = A_inf` | holds |
| 2.2 (c) | `ℤ_p(−1)`, `φ^{−1}(μ) ⊗ ε^∨` | `v(φ^{n−1}(μ)) = 1` for `n ≥ 1`; `φ^{−1}(μ)` a unit of `B⁺_dR` | condition at `n = 0` cannot be added |
| 3.1, `𝒟(D)` | `D = K₀e`, jump at `1` | `Fil¹ = 𝒟`, `Fil² = {se : s(π) = 0} = Fil¹S·e` | *Check* true |
| 3.1, essential image | `𝒟 = S_{K₀}`, `Fil^i = 𝒟` for all `i` | all axioms hold; `f_π(Fil^i) = K ≠ 0` for all `i` | not a `𝒟(D)`; the README's essential image is right |
| 3.2, `N` on `𝒟_𝔐` | `𝓜 = 𝒪e`, `s ⊗ fe = sφ(f) ⊗ e` | `N(φ(f)) = −pu^pφ(f′)` and `(p/φ(λ))φ(−uλf′) = −pu^pφ(f′)` | well defined |
| 3.2 (c) | `A = diag(1, c^{−1}E)`, `B = diag(E, c)` | `Fil¹ = Fil¹S_{K₀}e₁ ⊕ S_{K₀}e₂`; `α` spans `E·S_{K₀}e₁ ⊕ S_{K₀}e₂`; `g = Σ p^{⌊m/2⌋−m}E^{p^m−1}/(p^m−1)!` has unbounded denominators | criterion right; `α` is not a basis of `Fil^h` |
| 3.3 (a), sign | `f = u ∈ S` | `Σ γ_i(−L)N^i(u) = Σ L^i/i!·u = [ε(g)]u = g(u)` | sign and `N(u) = −u` agree |
| 3.3 (d) | `N² = 0` | `N(y − ℓN y) = N y − N y = 0`; `g(s(y)) = s(y) − L·s(N y)` | holds; `N = −e·N_abs` agrees with PadicHodgeTheory §0.5 |
| 4.2 *Checks* | `φ(w) = φ(𝔶)/φ(E)` | `((1+𝔶)^p − 1)/(pc) = c^{−1}Σ_{i<p}(C(p,i)/p)𝔶^i + c^{−1}E^pw^p/p` | identity true |
| 4.3 (d) | `g(u) = [ε]^{c(g)}u` | Taylor expansion gives the displayed sum; `([ε]^c − 1)/E = w·((1+μ)^c − 1)/μ` | in `A^{(2)}_st`, a unit by §0.62 |
| 4.4 *Checks* | `tⁿ/n!` | `t^{{n}} = tⁿ/(p^q q!)`; `v_p(n!) ≤ (n−1)/(p−1) < q + 1`, so `p^q q!/n!` integral, tending to `0` | `μ ∈ R̂`, `t ∉ R̂` |
| 5.1 *Checks*, axiom (3) | `K = ℚ_p(ζ_p)`, `T = 𝒪_{K₁}` | (1), (2) hold; action on `W(k) ⊗ T` nontrivial; finite ramified image, not semistable | true; for `p = 2`: `K₁ = ℚ₂(√−2)` |
| 5.3 (iii), sign | `N e₁ = e₀` | `τ(e₁ + ℓe₀) = e₁ − te₀ + (ℓ + t)e₀` | fixed; opposite sign gives `+2t` |
| 5.5, sufficiency | `(τ − 1)s(y)` | coefficients in `u·R_{K₀}` and in `K₀⟦t⟧`; `x·K₀⟦x, y⟧ ∩ K₀⟦y⟧ = 0` | both vanish, `N(y) = 0` |
| 6.1 (c) | `x = μa ∈ A_inf`, `a ∈ B⁺_cris` | `θ(φⁿ(x)) = θ(φⁿ(μ))θ(φⁿ(a)) = 0` for all `n ≥ 0`, so `x ∈ μA_inf` | holds |
| 6.1 *Checks*, third | `K = ℚ_p`, `π′ = p`, `π = p(1 + p)`, `p` odd | `H¹(Gal(F/ℚ_p), μ_p) = 0` (a generator acts on `μ_p` by a nontrivial scalar); if `(1+p)^{p^{m−1}} = p^j f^{p^m}` then `p | j` by valuations and descent gives `1 + p ∈ p^ℤF^{×p}` | `π_1 ∉ K′_∞`, `S_π ≠ S_{π′}` |
| 7.1, twist to effective | pole order `≤ b` at `𝔖` | Frobenius of `𝔐 ⊗ 𝔖{−b}` is `E^b·unit·φ_𝔐` | effective |

**Completeness.** Every theorem carries its hypotheses and a locator; each layer ends with its
dependencies; each `*Needs:*` line lists what the statement and route use (the forward reference from 5.1
to 5.2 is marked and creates no cycle: 5.2 does not need 5.1). Every Check I evaluated is true and
separates the stated object from a named wrong one. The text is timeless, with no process residue, no
machine path and no LaTeX delimiter; no executable procedure appears.

**Duplication audit.** Searched every roadmap on main and at the open heads, by object: `(φ, Ĝ)`-modules
(one passing mention in FiniteFlatGroupsAndIntegralPadicHodgeTheory, no target), Du–Liu's rings `A^{(2)}_st`,
log prismatic F-crystals, filtered `(φ, N)`-modules over `S_{K₀}`, Liu's compatibility for two uniformisers:
no other owner. What other roadmaps state is cited and not restated: full faithfulness of the étale
realisation (Part III §7.23), Kisin's contravariant lattice (§R07.4.13 (b)), the crystalline functor
(§R07.4.16), the crystalline independence of the uniformiser over `A_inf` (Part III §7.24 (4), which 6.2
refines), Laurent F-crystals on the saturated log site (Part IV §§8.73–8.74, with the reason 4.7 (d) is
proved separately). No open pull request changes this roadmap, drops an id it cites, or defines one it
cites.

Overlap check: read PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, CohomologyComparisons,
CrystallineRepresentationsAndKisinModules, SelmerBoundsForAnticyclotomicTwists,
SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower, RationalAnalyticPrismatization;
nothing shared (CrystallineRepresentationsAndKisinModules states in its §5.6 and §7.6 that it does not
identify its value-field module with the Breuil–Kisin module, and this README leaves that identification
to it).

Downstream use: 2.1 (a) (asked for by CrystallineRepresentationsAndKisinModules, plan consumers), 6 clauses:
`K, π, π♭, 𝔖, ι` → FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.16; `W(C♭)` with `G_∞` →
§R07.4.1 and PadicPeriodRings §1.5; `T` of finite `E`-height → 1.1; `𝔐_ι(T)` → 1.3; hypotheses (i)–(iii) →
stated in 2.1; equality of `A_inf`-spans → stated in 2.1.

Downstream use: 1.2 (the Summary's first headline), 6 clauses: semistable `V` over the `K` of *Conventions*
→ PadicPeriodRings §§4.1–4.3; Hodge–Tate weights with `HT(χ_cyc) = +1` → FiniteFlatGroups… *Conventions*;
`G_∞`-stable lattice → *Conventions*; `𝔐(T)` and its uniqueness → 1.1 with Part III §§7.23, 7.25; zero and
pole order → *Conventions*; attainment → §R07.4.6 (1).

Downstream use: 5.4 (the Summary's third headline), 5 clauses: `(φ, Ĝ)`-module → 5.1 with 4.2, 4.3 (d);
`Ĝ, H_K, τ` → *Conventions*; `T̂` → 5.1; semistable lattice → PadicPeriodRings §§4.1–4.3; quasi-inverse →
5.2 with 1.3. In Lean none of the three is statable at the pins (reasons checked above), so no trial
statement could be elaborated.

**Copyright, licences and scope.** Wording: twenty passages set beside eight sources (the definitions of
`O_max`, `A^{(2)}_max`, `A^{(2)}_st`, the site, the crystals, `(φ, Ĝ)`-modules, étale `φ`-modules with descent
data and the proof of Theorem 3.2.1 in `DuLiu2026`; `R_{K₀}`, Definition 2.2.3 and the argument of §3.1 in
`Liu2010`; the rings of §2.2, the category of §2.3 and Lemma 3.1.1 in `Liu2018`; `Â_st` and Proposition
3.2.1 in `Liu2008`; Theorem 4.4 and Remark 4.29 in `BMS2018`; Lemma 2.1.15 in `Kisin2006`; §1.4.6 in
`Gao2023`; Proposition 4.1.1.2 in `Breuil1998`). The longest shared runs are of about nine words and sit in
definitions that can be written in one way ("bounded log prisms … with integral log structure", "the
`p`-adic completion of the … subalgebra … generated by"); no sentence, list or proof plan follows a source
clause by clause. Arrangement: `DuLiu2026` has the largest share. Its sections are 2 (rings), 3
(`(φ, Ĝ)`-modules), 4 (prismatic F-crystals, descent), 5 (log site); the README puts sections 2, 4.2 and
the site of 5 into Layer 4, section 3 into Layer 5 after three layers that come from Kisin, Bhatt–Morrow–
Scholze and Liu, and the classification of 5 into Layer 7. No run of layers maps onto a run of its
sections; the order 4.1, 4.2, 4.3 is forced (`*Needs:*` of 4.2 is 4.1, of 4.3 is 4.1, 4.2). Reuse: no
table, figure or list is taken over; the Lean file has no declaration.

Source independence: 20 passages compared with 8 sources, none shared beyond forced definitions; largest
share DuLiu2026, about 62 of 176 locators; contents compared with DuLiu2026: independent.

Research link: Layers 5–7 are the classification theorems of Liu (2010), Du–Liu (2026) and the uniformiser
compatibility of Liu (2018); Layer 1 extends Kisin (2006) and Bhatt–Morrow–Scholze (2018) to all weights;
Layer 7 is the semistable analogue of Bhatt–Scholze (2023). Rests on the README's References and the texts
read.

## Not verifiable

- `Liu2007` (Lemmas 7.1.2, 7.1.3, 7.3.1): recorded as uncertified, no text. The three lemmas are confirmed
  only as `Liu2010` quotes them (Remark 2.2.2; §3.1, lines 388–396).
- `Breuil1997` (§6, Proposition 6.2.1.1): recorded as uncertified, no text. Its content is confirmed only
  as `Liu2018` (§2.3 and the proof of Lemma 3.1.1) and `Liu2008` (Theorem 2.2.1) quote it.
- `DuLiu2026`, `Liu2018`, `Gao2023`: read in the arXiv versions the README names; the agreement of their
  numbering with the journal versions was not checked.
- The proof-route step of 4.5 (b) on the direction of the evaluated descent datum was checked for
  consistency with `DuLiu2026` Theorem 4.2.11 (2) (the two differ by which factor goes through `γ`, as the
  README says), not recomputed on an example.
- Ownership against open pull requests was checked through the search over their READMEs at the heads; no
  package still on the board under another pull request was opened.

## Source issues

- **Error** in Liu2018 at Remark 2.2.2 (1), printed p. 5: the source says that for `π/π′ ∈ W(k)^×` one can
  arrange `[π] = [ν̄][π′]`, so the two images of `S` coincide; it should be restricted to `π/π′` a Teichmüller
  representative (for `π = p(1 + p)`, `π′ = p` the rings differ); affects nothing.
- **Error** in DuLiu2026 at the proof of Theorem 3.2.1, printed p. 20: the source says the vectors `α` form
  an `S[1/p]`-basis of `Fil^h 𝒟`; it should say that `x` lies in `Fil^h 𝒟` exactly when its `α`-coordinates
  lie in `E^{−h}Fil^h S[1/p]`; affects the proof.
- **Misprint** in DuLiu2026 at Proposition 2.3.1 (3), printed p. 15: the source says the intersection of
  `A^{(2)}_st` with `E^i A^{(2)}_st,max[1/p]` is `E·A^{(2)}_st`; it should be `E^i·A^{(2)}_st`; affects nothing.
- **Misprint** in DuLiu2026 at §2.4, before Remark 2.4.2, printed p. 17: the source says the image of `z` is
  `(u − v)/E` and `u − v = u(ε − 1)`; it should be `(v − u)/E` and `v − u = u(ε − 1)`, since
  `z = (y − x)/E`; affects nothing.
- **Error** in Liu2008 at Theorem 2.2.1, printed p. 6 (repeated in Liu2018, §2.3): the source says
  `D ↦ S ⊗ D` is an equivalence onto the category of filtered modules over `S[1/p]` as defined there; it
  should be onto those whose filtration is the inductive one (the constant filtration on `S[1/p]` is an
  object not in the image); affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e95041aa491d0a19873fdb33494cbfba73ef7196", "job": "REV-PKG-BreuilKisinModules", "model": "fable", "worker": "chris-x29"} -->
